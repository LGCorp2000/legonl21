import { useEffect, useState } from 'react';
import { supabase } from '../lib/supabase';
import { Star, ThumbsUp, Filter, ChevronDown, Plus, X, Check, Loader2, Shield, Lock, CreditCard, Truck, Award, Flag, CheckCircle, AlertTriangle, SlidersHorizontal } from 'lucide-react';
import { Helmet } from 'react-helmet-async';
import { useLanguage } from '../contexts/LanguageContext';
import { useAuth } from '../contexts/AuthContext';

interface Review {
  id: string;
  order_number: string;
  rating: number;
  title: string;
  content: string;
  helpful_count: number;
  created_at: string;
  language?: string;
  store_response?: string;
  store_response_at?: string;
  product: {
    name: string;
    id: string;
  };
}

function getGuestId(): string {
  let guestId = localStorage.getItem('guest_id');
  if (!guestId) {
    guestId = `guest_${Date.now()}_${Math.random().toString(36).substr(2, 9)}`;
    localStorage.setItem('guest_id', guestId);
  }
  return guestId;
}

interface OrderItem {
  product_id: string;
  product: {
    id: string;
    name: string;
  };
}

interface RatingStats {
  averageRating: number;
  totalReviews: number;
  distribution: { [key: number]: number };
}

const REVIEWS_PER_PAGE = 10;

export function Reviews() {
  const { t, language } = useLanguage();
  const { user } = useAuth();
  const [reviews, setReviews] = useState<Review[]>([]);
  const [filteredReviews, setFilteredReviews] = useState<Review[]>([]);
  const [stats, setStats] = useState<RatingStats>({
    averageRating: 0,
    totalReviews: 0,
    distribution: {},
  });
  const [loading, setLoading] = useState(true);
  const [filterRating, setFilterRating] = useState<number | null>(null);
  const [sortBy, setSortBy] = useState<'recent' | 'helpful' | 'rating'>('recent');
  const [showFilters, setShowFilters] = useState(false);
  const [showMobileFilters, setShowMobileFilters] = useState(false);
  const [currentPage, setCurrentPage] = useState(1);
  const [likedReviews, setLikedReviews] = useState<Set<string>>(new Set());

  const [showAddReview, setShowAddReview] = useState(false);
  const [orderNumber, setOrderNumber] = useState('');
  const [verifyingOrder, setVerifyingOrder] = useState(false);
  const [orderVerified, setOrderVerified] = useState(false);
  const [orderError, setOrderError] = useState('');
  const [orderItems, setOrderItems] = useState<OrderItem[]>([]);
  const [selectedProduct, setSelectedProduct] = useState<string>('');
  const [reviewRating, setReviewRating] = useState(5);
  const [reviewTitle, setReviewTitle] = useState('');
  const [reviewContent, setReviewContent] = useState('');
  const [reviewerName] = useState('Verified Buyer');
  const [submitting, setSubmitting] = useState(false);
  const [submitted, setSubmitted] = useState(false);

  const [showReportModal, setShowReportModal] = useState(false);
  const [reportingReviewId, setReportingReviewId] = useState<string | null>(null);
  const [reportReason, setReportReason] = useState('');
  const [reportDetails, setReportDetails] = useState('');
  const [reportEmail, setReportEmail] = useState('');
  const [reportSubmitting, setReportSubmitting] = useState(false);
  const [reportSubmitted, setReportSubmitted] = useState(false);

  useEffect(() => {
    loadReviews();
  }, [user]);

  useEffect(() => {
    applyFiltersAndSort();
    setCurrentPage(1);
  }, [reviews, filterRating, sortBy]);

  const loadReviews = async () => {
    const { data: reviewsData } = await supabase
      .from('product_reviews')
      .select(`
        id,
        order_number,
        rating,
        title,
        content,
        helpful_count,
        created_at,
        language,
        store_response,
        store_response_at,
        product:products(id, name)
      `)
      .order('created_at', { ascending: false });

    if (reviewsData) {
      setReviews(reviewsData as any);
      calculateStats(reviewsData);

      const userId = user?.id;
      const guestId = !userId ? getGuestId() : null;

      let likesQuery = supabase.from('review_likes').select('review_id');

      if (userId) {
        likesQuery = likesQuery.eq('user_id', userId);
      } else {
        likesQuery = likesQuery.eq('guest_id', guestId);
      }

      const { data: likesData } = await likesQuery;

      if (likesData) {
        setLikedReviews(new Set(likesData.map(like => like.review_id)));
      }
    }

    setLoading(false);
  };

  const calculateStats = (reviewsData: any[]) => {
    const totalReviews = reviewsData.length;
    const sumRatings = reviewsData.reduce((sum, r) => sum + r.rating, 0);
    const averageRating = totalReviews > 0 ? sumRatings / totalReviews : 0;

    const distribution: { [key: number]: number } = { 5: 0, 4: 0, 3: 0, 2: 0, 1: 0 };
    reviewsData.forEach((r) => {
      distribution[r.rating] = (distribution[r.rating] || 0) + 1;
    });

    setStats({ averageRating, totalReviews, distribution });
  };

  const applyFiltersAndSort = () => {
    let filtered = [...reviews];

    if (filterRating !== null) {
      filtered = filtered.filter((r) => r.rating === filterRating);
    }

    filtered.sort((a, b) => {
      switch (sortBy) {
        case 'helpful':
          return b.helpful_count - a.helpful_count;
        case 'rating':
          const aLangPriority = a.language === 'nl' ? 0 : (a.language === 'fr' ? 1 : 2);
          const bLangPriority = b.language === 'nl' ? 0 : (b.language === 'fr' ? 1 : 2);
          if (aLangPriority !== bLangPriority) {
            return aLangPriority - bLangPriority;
          }
          if (b.rating !== a.rating) {
            return b.rating - a.rating;
          }
          return new Date(b.created_at).getTime() - new Date(a.created_at).getTime();
        case 'recent':
        default:
          return new Date(b.created_at).getTime() - new Date(a.created_at).getTime();
      }
    });

    setFilteredReviews(filtered);
  };

  const handleHelpful = async (reviewId: string) => {
    const userId = user?.id;
    const guestId = !userId ? getGuestId() : null;

    const { data, error } = await supabase.rpc('toggle_review_like', {
      p_review_id: reviewId,
      p_user_id: userId || null,
      p_guest_id: guestId,
    });

    if (!error && data) {
      setLikedReviews(prev => {
        const newSet = new Set(prev);
        if (data.action === 'liked') {
          newSet.add(reviewId);
        } else {
          newSet.delete(reviewId);
        }
        return newSet;
      });

      setReviews(prev =>
        prev.map(review =>
          review.id === reviewId
            ? { ...review, helpful_count: data.count }
            : review
        )
      );
    }
  };

  const verifyOrder = async () => {
    if (!orderNumber.trim()) return;

    setVerifyingOrder(true);
    setOrderError('');
    setOrderVerified(false);
    setOrderItems([]);

    const { data: order, error } = await supabase
      .from('orders')
      .select('id, order_number, status')
      .eq('order_number', orderNumber.trim().toUpperCase())
      .maybeSingle();

    if (error || !order) {
      setOrderError(t('reviewsPage.orderNotFound'));
      setVerifyingOrder(false);
      return;
    }

    const { data: items } = await supabase
      .from('order_items')
      .select('product_id, product:products(id, name)')
      .eq('order_id', order.id);

    if (items && items.length > 0) {
      setOrderItems(items as any);
      setOrderVerified(true);
      setSelectedProduct((items[0] as any).product?.id || '');
    } else {
      setOrderError(t('reviewsPage.orderNotFound'));
    }

    setVerifyingOrder(false);
  };

  const submitReview = async () => {
    if (!selectedProduct || !reviewTitle.trim() || !reviewContent.trim()) return;

    setSubmitting(true);

    const { error } = await supabase
      .from('product_reviews')
      .insert({
        product_id: selectedProduct,
        order_number: orderNumber.trim().toUpperCase(),
        rating: reviewRating,
        title: reviewTitle.trim(),
        content: reviewContent.trim(),
        reviewer_name: reviewerName.trim(),
        status: 'pending',
        language: language,
        helpful_count: 0,
      });

    setSubmitting(false);

    if (!error) {
      setSubmitted(true);
    }
  };

  const resetReviewForm = () => {
    setShowAddReview(false);
    setOrderNumber('');
    setOrderVerified(false);
    setOrderError('');
    setOrderItems([]);
    setSelectedProduct('');
    setReviewRating(5);
    setReviewTitle('');
    setReviewContent('');
    setSubmitted(false);
  };

  const renderStars = (rating: number, size: 'sm' | 'md' | 'lg' = 'md') => {
    const sizeClasses = {
      sm: 'w-3.5 h-3.5',
      md: 'w-5 h-5',
      lg: 'w-7 h-7',
    };

    return (
      <div className="flex items-center gap-0.5">
        {[1, 2, 3, 4, 5].map((star) => (
          <Star
            key={star}
            className={`${sizeClasses[size]} ${
              star <= rating ? 'fill-yellow-400 text-yellow-400' : 'text-gray-300'
            }`}
          />
        ))}
      </div>
    );
  };

  const getPercentage = (count: number) => {
    return stats.totalReviews > 0 ? (count / stats.totalReviews) * 100 : 0;
  };

  const getSatisfactionPercentage = () => {
    const satisfied = (stats.distribution[5] || 0) + (stats.distribution[4] || 0);
    return stats.totalReviews > 0 ? Math.round((satisfied / stats.totalReviews) * 100) : 0;
  };

  const getTrustGrade = () => {
    const avg = stats.averageRating;
    if (avg >= 4.5) return { label: t('reviewsPage.excellent'), color: 'bg-emerald-500', textColor: 'text-emerald-700', bgLight: 'bg-emerald-50' };
    if (avg >= 4.0) return { label: t('reviewsPage.great'), color: 'bg-green-500', textColor: 'text-green-700', bgLight: 'bg-green-50' };
    if (avg >= 3.5) return { label: t('reviewsPage.good'), color: 'bg-lime-500', textColor: 'text-lime-700', bgLight: 'bg-lime-50' };
    if (avg >= 3.0) return { label: t('reviewsPage.average'), color: 'bg-yellow-500', textColor: 'text-yellow-700', bgLight: 'bg-yellow-50' };
    return { label: t('reviewsPage.poor'), color: 'bg-red-500', textColor: 'text-red-700', bgLight: 'bg-red-50' };
  };

  const openReportModal = (reviewId: string) => {
    setReportingReviewId(reviewId);
    setShowReportModal(true);
    setReportReason('');
    setReportDetails('');
    setReportEmail('');
    setReportSubmitted(false);
  };

  const submitReport = async () => {
    if (!reportingReviewId || !reportReason) return;
    setReportSubmitting(true);

    await supabase.from('review_reports').insert({
      review_id: reportingReviewId,
      reason: reportReason,
      details: reportDetails.trim() || null,
      reporter_email: reportEmail.trim() || null,
    });

    setReportSubmitting(false);
    setReportSubmitted(true);
  };

  const closeReportModal = () => {
    setShowReportModal(false);
    setReportingReviewId(null);
    setReportReason('');
    setReportDetails('');
    setReportEmail('');
    setReportSubmitted(false);
  };

  const totalPages = Math.ceil(filteredReviews.length / REVIEWS_PER_PAGE);
  const startIndex = (currentPage - 1) * REVIEWS_PER_PAGE;
  const endIndex = startIndex + REVIEWS_PER_PAGE;
  const currentReviews = filteredReviews.slice(startIndex, endIndex);

  const goToPage = (page: number) => {
    setCurrentPage(page);
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  if (loading) {
    return (
      <div className="min-h-screen bg-gray-50 flex items-center justify-center">
        <div className="text-center">
          <div className="animate-spin rounded-full h-10 w-10 border-b-2 border-red-600 mx-auto"></div>
          <p className="mt-3 text-gray-600 font-medium text-sm">{t('reviewsPage.loadingReviews')}</p>
        </div>
      </div>
    );
  }

  return (
    <>
      <Helmet>
        <title>{t('reviewsPage.title')} | NextBricks</title>
        <meta name="description" content={`${t('reviewsPage.basedOn')} ${stats.totalReviews} ${t('reviewsPage.reviewsCount')}. ${t('reviewsPage.averageRating')}: ${stats.averageRating.toFixed(1)}/5.`} />
      </Helmet>

      <div className="min-h-screen bg-gradient-to-b from-gray-50 to-white pb-24 md:pb-12">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6 md:py-12">
          <div className="text-center mb-6 md:mb-8">
            <h1 className="text-2xl md:text-5xl font-black text-gray-900 mb-2 md:mb-4">{t('reviewsPage.title')}</h1>
            <p className="text-sm md:text-xl text-gray-600 max-w-2xl mx-auto mb-4 md:mb-6 px-4">
              {t('reviewsPage.subtitle')}
            </p>
            <button
              onClick={() => setShowAddReview(true)}
              className="inline-flex items-center gap-2 px-5 py-2.5 md:px-6 md:py-3 bg-red-600 text-white font-bold rounded-xl hover:bg-red-700 transition-all shadow-lg hover:shadow-xl text-sm md:text-base"
            >
              <Plus className="w-4 h-4 md:w-5 md:h-5" />
              {t('reviewsPage.addReview')}
            </button>
          </div>

          <div className="bg-white rounded-xl md:rounded-2xl shadow-lg md:luxury-shadow p-4 md:p-8 mb-6 md:mb-8">
            <div className="flex flex-col md:grid md:grid-cols-3 gap-4 md:gap-8">
              <div className="flex items-center gap-4 md:flex-col md:items-center md:text-center">
                <div className="flex-shrink-0">
                  <div className={`inline-flex items-center gap-1.5 px-3 py-1.5 rounded-full ${getTrustGrade().bgLight} mb-0 md:mb-3`}>
                    <Award className={`w-4 h-4 ${getTrustGrade().textColor}`} />
                    <span className={`font-bold text-sm ${getTrustGrade().textColor}`}>{getTrustGrade().label}</span>
                  </div>
                </div>
                <div className="flex items-center gap-2 md:flex-col md:gap-1">
                  <span className="text-3xl md:text-5xl font-black text-gray-900">{stats.averageRating.toFixed(1)}</span>
                  <div className="flex flex-col md:items-center">
                    <div className="flex">
                      {[1, 2, 3, 4, 5].map((star) => (
                        <Star
                          key={star}
                          className={`w-4 h-4 md:w-5 md:h-5 ${star <= Math.round(stats.averageRating) ? 'fill-emerald-500 text-emerald-500' : 'text-gray-300'}`}
                        />
                      ))}
                    </div>
                    <span className="text-xs text-gray-500 mt-0.5">{stats.totalReviews.toLocaleString()} {t('reviewsPage.reviewsCount')}</span>
                  </div>
                </div>
              </div>

              <div className="flex items-center justify-center gap-4 py-4 md:py-0 border-y md:border-y-0 md:border-x border-gray-100">
                <div className="relative w-20 h-20 md:w-32 md:h-32">
                  <svg className="w-20 h-20 md:w-32 md:h-32 transform -rotate-90" viewBox="0 0 120 120">
                    <circle cx="60" cy="60" r="50" stroke="#e5e7eb" strokeWidth="10" fill="none" />
                    <circle
                      cx="60"
                      cy="60"
                      r="50"
                      stroke="url(#satisfactionGradient)"
                      strokeWidth="10"
                      fill="none"
                      strokeLinecap="round"
                      strokeDasharray={`${getSatisfactionPercentage() * 3.14} 314`}
                    />
                    <defs>
                      <linearGradient id="satisfactionGradient" x1="0%" y1="0%" x2="100%" y2="0%">
                        <stop offset="0%" stopColor="#10b981" />
                        <stop offset="100%" stopColor="#059669" />
                      </linearGradient>
                    </defs>
                  </svg>
                  <div className="absolute inset-0 flex items-center justify-center">
                    <span className="text-xl md:text-3xl font-black text-gray-900">{getSatisfactionPercentage()}%</span>
                  </div>
                </div>
                <div className="md:hidden">
                  <p className="text-sm font-semibold text-gray-700">{t('reviewsPage.customerSatisfaction')}</p>
                  <p className="text-xs text-gray-500">{t('reviewsPage.highStarReviews')}</p>
                </div>
                <div className="hidden md:block text-center">
                  <p className="text-sm font-semibold text-gray-700">{t('reviewsPage.customerSatisfaction')}</p>
                  <p className="text-xs text-gray-500">{t('reviewsPage.highStarReviews')}</p>
                </div>
              </div>

              <div className="hidden md:flex flex-col items-center justify-center">
                <p className="text-sm font-semibold text-gray-700 mb-4">{t('reviewsPage.verifiedSecure')}</p>
                <div className="grid grid-cols-2 gap-3">
                  <div className="flex flex-col items-center p-3 bg-gray-50 rounded-xl">
                    <div className="w-10 h-10 bg-emerald-100 rounded-full flex items-center justify-center mb-2">
                      <Shield className="w-5 h-5 text-emerald-600" />
                    </div>
                    <span className="text-xs font-medium text-gray-700 text-center">{t('reviewsPage.sslSecured')}</span>
                  </div>
                  <div className="flex flex-col items-center p-3 bg-gray-50 rounded-xl">
                    <div className="w-10 h-10 bg-blue-100 rounded-full flex items-center justify-center mb-2">
                      <Lock className="w-5 h-5 text-blue-600" />
                    </div>
                    <span className="text-xs font-medium text-gray-700 text-center">{t('reviewsPage.safeCheckout')}</span>
                  </div>
                  <div className="flex flex-col items-center p-3 bg-gray-50 rounded-xl">
                    <div className="w-10 h-10 bg-amber-100 rounded-full flex items-center justify-center mb-2">
                      <CreditCard className="w-5 h-5 text-amber-600" />
                    </div>
                    <span className="text-xs font-medium text-gray-700 text-center">{t('reviewsPage.securePay')}</span>
                  </div>
                  <div className="flex flex-col items-center p-3 bg-gray-50 rounded-xl">
                    <div className="w-10 h-10 bg-red-100 rounded-full flex items-center justify-center mb-2">
                      <Truck className="w-5 h-5 text-red-600" />
                    </div>
                    <span className="text-xs font-medium text-gray-700 text-center">{t('reviewsPage.fastDelivery')}</span>
                  </div>
                </div>
              </div>

              <div className="md:hidden grid grid-cols-4 gap-2">
                <div className="flex flex-col items-center p-2 bg-gray-50 rounded-lg">
                  <div className="w-8 h-8 bg-emerald-100 rounded-full flex items-center justify-center mb-1">
                    <Shield className="w-4 h-4 text-emerald-600" />
                  </div>
                  <span className="text-[10px] font-medium text-gray-600 text-center leading-tight">{t('reviewsPage.sslSecured')}</span>
                </div>
                <div className="flex flex-col items-center p-2 bg-gray-50 rounded-lg">
                  <div className="w-8 h-8 bg-blue-100 rounded-full flex items-center justify-center mb-1">
                    <Lock className="w-4 h-4 text-blue-600" />
                  </div>
                  <span className="text-[10px] font-medium text-gray-600 text-center leading-tight">{t('reviewsPage.safeCheckout')}</span>
                </div>
                <div className="flex flex-col items-center p-2 bg-gray-50 rounded-lg">
                  <div className="w-8 h-8 bg-amber-100 rounded-full flex items-center justify-center mb-1">
                    <CreditCard className="w-4 h-4 text-amber-600" />
                  </div>
                  <span className="text-[10px] font-medium text-gray-600 text-center leading-tight">{t('reviewsPage.securePay')}</span>
                </div>
                <div className="flex flex-col items-center p-2 bg-gray-50 rounded-lg">
                  <div className="w-8 h-8 bg-red-100 rounded-full flex items-center justify-center mb-1">
                    <Truck className="w-4 h-4 text-red-600" />
                  </div>
                  <span className="text-[10px] font-medium text-gray-600 text-center leading-tight">{t('reviewsPage.fastDelivery')}</span>
                </div>
              </div>
            </div>

            <div className="mt-4 pt-4 border-t border-gray-100">
              <div className="flex items-center justify-center gap-2 text-xs md:text-sm text-gray-600">
                <CheckCircle className="w-3.5 h-3.5 md:w-4 md:h-4 text-emerald-500" />
                <span>{t('reviewsPage.verifiedReviewsNotice')}</span>
              </div>
            </div>
          </div>

          {showAddReview && (
            <div className="fixed inset-0 bg-black/50 z-50 flex items-end md:items-center justify-center">
              <div className="bg-white md:rounded-2xl shadow-2xl w-full md:max-w-lg md:max-h-[90vh] max-h-[95vh] overflow-hidden rounded-t-2xl">
                <div className="p-4 md:p-6 border-b border-gray-100 flex items-center justify-between sticky top-0 bg-white z-10">
                  <h2 className="text-lg md:text-xl font-bold text-gray-900">
                    {submitted ? t('reviewsPage.thankYou') : t('reviewsPage.addReview')}
                  </h2>
                  <button
                    onClick={resetReviewForm}
                    className="p-2 hover:bg-gray-100 rounded-lg transition-colors -mr-2"
                  >
                    <X className="w-5 h-5 text-gray-500" />
                  </button>
                </div>

                <div className="p-4 md:p-6 overflow-y-auto max-h-[calc(95vh-80px)] md:max-h-[calc(90vh-80px)]">
                  {submitted ? (
                    <div className="text-center py-6 md:py-8">
                      <div className="w-14 h-14 md:w-16 md:h-16 bg-green-100 rounded-full flex items-center justify-center mx-auto mb-4">
                        <Check className="w-7 h-7 md:w-8 md:h-8 text-green-600" />
                      </div>
                      <h3 className="text-base md:text-lg font-bold text-gray-900 mb-2">{t('reviewsPage.reviewSubmitted')}</h3>
                      <p className="text-sm text-gray-600">{t('reviewsPage.reviewPending')}</p>
                      <button
                        onClick={resetReviewForm}
                        className="mt-5 px-6 py-2.5 bg-gray-900 text-white font-semibold rounded-lg hover:bg-gray-800 transition-colors"
                      >
                        {t('reviewsPage.close')}
                      </button>
                    </div>
                  ) : !orderVerified ? (
                    <div className="space-y-4">
                      <p className="text-sm text-gray-600">{t('reviewsPage.enterOrderNumber')}</p>
                      <div>
                        <label className="block text-sm font-semibold text-gray-700 mb-2">
                          {t('reviewsPage.orderNumber')}
                        </label>
                        <input
                          type="text"
                          value={orderNumber}
                          onChange={(e) => setOrderNumber(e.target.value.toUpperCase())}
                          placeholder="ORD-XXXX-XXXX"
                          className="w-full px-4 py-3 border-2 border-gray-200 rounded-xl focus:border-red-500 focus:ring-0 font-mono text-base"
                        />
                      </div>
                      {orderError && (
                        <p className="text-red-600 text-sm">{orderError}</p>
                      )}
                      <button
                        onClick={verifyOrder}
                        disabled={!orderNumber.trim() || verifyingOrder}
                        className="w-full py-3.5 bg-red-600 text-white font-bold rounded-xl hover:bg-red-700 transition-colors disabled:opacity-50 disabled:cursor-not-allowed flex items-center justify-center gap-2"
                      >
                        {verifyingOrder ? (
                          <>
                            <Loader2 className="w-5 h-5 animate-spin" />
                            {t('reviewsPage.verifying')}
                          </>
                        ) : (
                          t('reviewsPage.verifyOrder')
                        )}
                      </button>
                    </div>
                  ) : (
                    <div className="space-y-4">
                      <div className="p-3 bg-green-50 border border-green-200 rounded-lg flex items-center gap-2">
                        <Check className="w-5 h-5 text-green-600 flex-shrink-0" />
                        <span className="text-green-800 font-medium text-sm">{t('reviewsPage.orderVerified')}: {orderNumber}</span>
                      </div>

                      <div>
                        <label className="block text-sm font-semibold text-gray-700 mb-2">
                          {t('reviewsPage.rating')}
                        </label>
                        <div className="flex items-center gap-1">
                          {[1, 2, 3, 4, 5].map((star) => (
                            <button
                              key={star}
                              onClick={() => setReviewRating(star)}
                              className="p-1 active:scale-95 transition-transform"
                            >
                              <Star
                                className={`w-9 h-9 md:w-8 md:h-8 ${
                                  star <= reviewRating
                                    ? 'fill-yellow-400 text-yellow-400'
                                    : 'text-gray-300'
                                }`}
                              />
                            </button>
                          ))}
                        </div>
                      </div>

                      <div>
                        <label className="block text-sm font-semibold text-gray-700 mb-2">
                          {t('reviewsPage.reviewTitle')}
                        </label>
                        <input
                          type="text"
                          value={reviewTitle}
                          onChange={(e) => setReviewTitle(e.target.value)}
                          placeholder={t('reviewsPage.titlePlaceholder')}
                          className="w-full px-4 py-3 border-2 border-gray-200 rounded-xl focus:border-red-500 focus:ring-0 text-base"
                        />
                      </div>

                      <div>
                        <label className="block text-sm font-semibold text-gray-700 mb-2">
                          {t('reviewsPage.yourReview')}
                        </label>
                        <textarea
                          value={reviewContent}
                          onChange={(e) => setReviewContent(e.target.value)}
                          placeholder={t('reviewsPage.reviewPlaceholder')}
                          rows={4}
                          className="w-full px-4 py-3 border-2 border-gray-200 rounded-xl focus:border-red-500 focus:ring-0 resize-none text-base"
                        />
                      </div>

                      <button
                        onClick={submitReview}
                        disabled={!selectedProduct || !reviewTitle.trim() || !reviewContent.trim() || submitting}
                        className="w-full py-3.5 bg-red-600 text-white font-bold rounded-xl hover:bg-red-700 transition-colors disabled:opacity-50 disabled:cursor-not-allowed flex items-center justify-center gap-2"
                      >
                        {submitting ? (
                          <>
                            <Loader2 className="w-5 h-5 animate-spin" />
                            {t('reviewsPage.submitting')}
                          </>
                        ) : (
                          t('reviewsPage.submitReview')
                        )}
                      </button>
                    </div>
                  )}
                </div>
              </div>
            </div>
          )}

          <div className="md:hidden mb-4">
            <div className="flex items-center gap-2">
              <button
                onClick={() => setShowMobileFilters(true)}
                className="flex-1 flex items-center justify-center gap-2 px-4 py-3 bg-white rounded-xl shadow-sm border border-gray-200 text-sm font-semibold text-gray-700"
              >
                <SlidersHorizontal className="w-4 h-4" />
                {t('reviewsPage.sortBy')}
                {filterRating && <span className="px-1.5 py-0.5 bg-red-100 text-red-600 rounded text-xs">{filterRating} star</span>}
              </button>
            </div>
          </div>

          {showMobileFilters && (
            <div className="fixed inset-0 bg-black/50 z-50 md:hidden">
              <div className="absolute bottom-0 left-0 right-0 bg-white rounded-t-2xl max-h-[80vh] overflow-y-auto animate-slide-up">
                <div className="sticky top-0 bg-white border-b border-gray-100 p-4 flex items-center justify-between">
                  <h3 className="font-bold text-lg text-gray-900">{t('reviewsPage.sortBy')}</h3>
                  <button
                    onClick={() => setShowMobileFilters(false)}
                    className="p-2 hover:bg-gray-100 rounded-full -mr-2"
                  >
                    <X className="w-5 h-5 text-gray-500" />
                  </button>
                </div>

                <div className="p-4 space-y-6">
                  <div>
                    <p className="text-sm font-semibold text-gray-500 uppercase mb-3">Sort</p>
                    <div className="space-y-2">
                      {[
                        { value: 'recent', label: t('reviewsPage.mostRecent') },
                        { value: 'helpful', label: t('reviewsPage.mostHelpful') },
                        { value: 'rating', label: t('reviewsPage.highestRating') },
                      ].map((option) => (
                        <button
                          key={option.value}
                          onClick={() => {
                            setSortBy(option.value as any);
                          }}
                          className={`w-full text-left px-4 py-3 rounded-xl transition-all flex items-center justify-between ${
                            sortBy === option.value
                              ? 'bg-red-600 text-white font-semibold'
                              : 'bg-gray-50 text-gray-700 active:bg-gray-100'
                          }`}
                        >
                          {option.label}
                          {sortBy === option.value && <Check className="w-5 h-5" />}
                        </button>
                      ))}
                    </div>
                  </div>

                  <div>
                    <p className="text-sm font-semibold text-gray-500 uppercase mb-3">Filter by rating</p>
                    <div className="space-y-2">
                      {[5, 4, 3, 2, 1].map((rating) => {
                        const count = stats.distribution[rating] || 0;
                        const percentage = getPercentage(count);

                        return (
                          <button
                            key={rating}
                            onClick={() => {
                              setFilterRating(filterRating === rating ? null : rating);
                            }}
                            className={`w-full flex items-center gap-3 p-3 rounded-xl transition-all ${
                              filterRating === rating ? 'bg-red-50 border-2 border-red-600' : 'bg-gray-50 active:bg-gray-100 border-2 border-transparent'
                            }`}
                          >
                            <div className="flex items-center gap-1 min-w-[3rem]">
                              <span className="text-sm font-semibold text-gray-700">{rating}</span>
                              <Star className="w-4 h-4 fill-yellow-400 text-yellow-400" />
                            </div>
                            <div className="flex-1">
                              <div className="h-2.5 bg-gray-200 rounded-full overflow-hidden">
                                <div
                                  className="h-full bg-gradient-to-r from-yellow-400 to-yellow-500 transition-all"
                                  style={{ width: `${percentage}%` }}
                                />
                              </div>
                            </div>
                            <span className="text-sm font-medium text-gray-600 min-w-[2.5rem] text-right">
                              {count}
                            </span>
                          </button>
                        );
                      })}
                    </div>
                  </div>

                  {filterRating && (
                    <button
                      onClick={() => setFilterRating(null)}
                      className="w-full py-3 text-red-600 font-semibold text-sm"
                    >
                      {t('reviewsPage.clearFilter')}
                    </button>
                  )}

                  <button
                    onClick={() => setShowMobileFilters(false)}
                    className="w-full py-3.5 bg-gray-900 text-white font-bold rounded-xl"
                  >
                    Show {filteredReviews.length} reviews
                  </button>
                </div>
              </div>
            </div>
          )}

          <div className="grid grid-cols-1 lg:grid-cols-3 gap-6 md:gap-8">
            <div className="hidden lg:block lg:col-span-1">
              <div className="bg-white rounded-2xl luxury-shadow p-8 sticky top-24">
                <div className="text-center mb-6">
                  <div className="text-6xl font-black text-gray-900 mb-2">
                    {stats.averageRating.toFixed(1)}
                  </div>
                  <div className="flex justify-center mb-2">{renderStars(Math.round(stats.averageRating), 'lg')}</div>
                  <p className="text-gray-600 font-medium">
                    {t('reviewsPage.basedOn')} {stats.totalReviews.toLocaleString()} {t('reviewsPage.reviewsCount')}
                  </p>
                </div>

                <div className="space-y-3 mb-6">
                  {[5, 4, 3, 2, 1].map((rating) => {
                    const count = stats.distribution[rating] || 0;
                    const percentage = getPercentage(count);

                    return (
                      <button
                        key={rating}
                        onClick={() => setFilterRating(filterRating === rating ? null : rating)}
                        className={`w-full flex items-center gap-3 p-2 rounded-lg transition-luxury ${
                          filterRating === rating ? 'bg-red-50 border-2 border-red-600' : 'hover:bg-gray-50'
                        }`}
                      >
                        <div className="flex items-center gap-1">
                          <span className="text-sm font-semibold text-gray-700">{rating}</span>
                          <Star className="w-4 h-4 fill-yellow-400 text-yellow-400" />
                        </div>
                        <div className="flex-1">
                          <div className="h-2 bg-gray-200 rounded-full overflow-hidden">
                            <div
                              className="h-full bg-gradient-to-r from-yellow-400 to-yellow-500 transition-all"
                              style={{ width: `${percentage}%` }}
                            />
                          </div>
                        </div>
                        <span className="text-sm font-medium text-gray-600 min-w-[3rem] text-right">
                          {count}
                        </span>
                      </button>
                    );
                  })}
                </div>

                <div className="border-t pt-6">
                  <button
                    onClick={() => setShowFilters(!showFilters)}
                    className="w-full flex items-center justify-between px-4 py-3 bg-gray-50 rounded-xl hover:bg-gray-100 transition-luxury"
                  >
                    <div className="flex items-center gap-2">
                      <Filter className="w-5 h-5 text-gray-700" />
                      <span className="font-semibold text-gray-900">{t('reviewsPage.sortBy')}</span>
                    </div>
                    <ChevronDown
                      className={`w-5 h-5 text-gray-600 transition-transform ${
                        showFilters ? 'rotate-180' : ''
                      }`}
                    />
                  </button>

                  {showFilters && (
                    <div className="mt-3 space-y-2 animate-fade-in">
                      {[
                        { value: 'recent', label: t('reviewsPage.mostRecent') },
                        { value: 'helpful', label: t('reviewsPage.mostHelpful') },
                        { value: 'rating', label: t('reviewsPage.highestRating') },
                      ].map((option) => (
                        <button
                          key={option.value}
                          onClick={() => setSortBy(option.value as any)}
                          className={`w-full text-left px-4 py-2 rounded-lg transition-luxury ${
                            sortBy === option.value
                              ? 'bg-red-600 text-white font-semibold'
                              : 'bg-gray-50 text-gray-700 hover:bg-gray-100'
                          }`}
                        >
                          {option.label}
                        </button>
                      ))}
                    </div>
                  )}
                </div>

                {filterRating && (
                  <button
                    onClick={() => setFilterRating(null)}
                    className="w-full mt-4 text-sm text-red-600 hover:text-red-700 font-semibold"
                  >
                    {t('reviewsPage.clearFilter')}
                  </button>
                )}
              </div>
            </div>

            <div className="lg:col-span-2">
              {filteredReviews.length === 0 ? (
                <div className="bg-white rounded-xl md:rounded-2xl shadow-md md:luxury-shadow p-8 md:p-12 text-center">
                  <p className="text-gray-600">{t('reviewsPage.noReviewsFound')}</p>
                </div>
              ) : (
                <>
                  <div className="mb-4 text-xs md:text-sm text-gray-600">
                    {t('reviewsPage.showing')} {startIndex + 1}-{Math.min(endIndex, filteredReviews.length)} {t('reviewsPage.of')} {filteredReviews.length} {t('reviewsPage.reviewsCount')}
                  </div>

                  <div className="space-y-4 md:space-y-6 mb-6 md:mb-8">
                    {currentReviews.map((review) => (
                      <div
                        key={review.id}
                        className="bg-white rounded-xl md:rounded-2xl shadow-md md:luxury-shadow p-4 md:p-6 active:scale-[0.99] md:hover:luxury-shadow-lg transition-all"
                      >
                        <div className="flex items-start justify-between mb-3 md:mb-4">
                          <div className="flex-1 min-w-0">
                            <div className="flex items-center gap-2 mb-1.5 md:mb-2">
                              {renderStars(review.rating, 'sm')}
                            </div>
                            <h3 className="text-base md:text-lg font-bold text-gray-900 mb-1 line-clamp-2">{review.title}</h3>
                            <p className="text-xs md:text-sm text-gray-500">
                              <span className="font-mono">{review.order_number}</span>
                              <span className="mx-1.5">-</span>
                              {new Date(review.created_at).toLocaleDateString('en-GB', {
                                day: 'numeric',
                                month: 'short',
                                year: 'numeric',
                              })}
                            </p>
                          </div>
                        </div>

                        <p className="text-sm md:text-base text-gray-700 leading-relaxed mb-3 md:mb-4 whitespace-pre-line">{review.content}</p>

                        {review.store_response && (
                          <div className="mb-3 md:mb-4 p-3 bg-blue-50 border-l-4 border-blue-600 rounded-r-lg">
                            <div className="flex items-center gap-2 mb-1.5">
                              <span className="text-xs md:text-sm font-bold text-blue-900">NextBricks Team</span>
                              <span className="text-[10px] md:text-xs text-blue-600">
                                {new Date(review.store_response_at!).toLocaleDateString('en-GB', {
                                  day: 'numeric',
                                  month: 'short',
                                })}
                              </span>
                            </div>
                            <p className="text-xs md:text-sm text-blue-900 leading-relaxed whitespace-pre-line">{review.store_response}</p>
                          </div>
                        )}

                        {review.product && (
                          <div className="mb-3 pb-3 border-b border-gray-100">
                            <p className="text-xs md:text-sm text-gray-500 truncate">
                              {t('reviewsPage.product')}: <span className="font-semibold text-gray-700">{review.product.name}</span>
                            </p>
                          </div>
                        )}

                        <div className="flex items-center justify-between">
                          <button
                            onClick={() => handleHelpful(review.id)}
                            className={`flex items-center gap-1.5 text-xs md:text-sm transition-colors group py-1 ${
                              likedReviews.has(review.id)
                                ? 'text-red-600 font-semibold'
                                : 'text-gray-600 active:text-red-600 md:hover:text-red-600'
                            }`}
                          >
                            <ThumbsUp className={`w-4 h-4 group-active:scale-110 md:group-hover:scale-110 transition-transform ${
                              likedReviews.has(review.id) ? 'fill-current' : ''
                            }`} />
                            <span>
                              {t('reviewsPage.helpful')} ({review.helpful_count})
                            </span>
                          </button>
                          <button
                            onClick={() => openReportModal(review.id)}
                            className="flex items-center gap-1 text-[10px] md:text-xs text-gray-400 active:text-red-500 md:hover:text-red-500 transition-colors py-1"
                          >
                            <Flag className="w-3 h-3" />
                            <span>Report</span>
                          </button>
                        </div>
                      </div>
                    ))}
                  </div>

                  {totalPages > 1 && (
                    <div className="flex items-center justify-center gap-1 md:gap-2">
                      <button
                        onClick={() => goToPage(currentPage - 1)}
                        disabled={currentPage === 1}
                        className="px-3 py-2 md:px-4 md:py-2 rounded-lg font-semibold text-sm bg-white shadow-md md:luxury-shadow active:scale-95 md:hover:shadow-lg transition-all disabled:opacity-50 disabled:cursor-not-allowed"
                      >
                        {t('reviewsPage.previous')}
                      </button>

                      <div className="flex items-center gap-1">
                        {Array.from({ length: totalPages }, (_, i) => i + 1).map((page) => {
                          const showPage =
                            page === 1 ||
                            page === totalPages ||
                            (page >= currentPage - 1 && page <= currentPage + 1);

                          if (!showPage) {
                            if (page === currentPage - 2 || page === currentPage + 2) {
                              return (
                                <span key={page} className="px-1 text-gray-400 text-sm">
                                  ...
                                </span>
                              );
                            }
                            return null;
                          }

                          return (
                            <button
                              key={page}
                              onClick={() => goToPage(page)}
                              className={`min-w-[2.25rem] h-9 md:min-w-[2.5rem] md:h-10 rounded-lg font-semibold text-sm transition-all active:scale-95 ${
                                currentPage === page
                                  ? 'bg-red-600 text-white shadow-md'
                                  : 'bg-white text-gray-700 shadow-md md:hover:shadow-lg'
                              }`}
                            >
                              {page}
                            </button>
                          );
                        })}
                      </div>

                      <button
                        onClick={() => goToPage(currentPage + 1)}
                        disabled={currentPage === totalPages}
                        className="px-3 py-2 md:px-4 md:py-2 rounded-lg font-semibold text-sm bg-white shadow-md md:luxury-shadow active:scale-95 md:hover:shadow-lg transition-all disabled:opacity-50 disabled:cursor-not-allowed"
                      >
                        {t('reviewsPage.next')}
                      </button>
                    </div>
                  )}
                </>
              )}
            </div>
          </div>
        </div>
      </div>

      {showReportModal && (
        <div className="fixed inset-0 bg-black/50 z-50 flex items-end md:items-center justify-center">
          <div className="bg-white md:rounded-2xl shadow-2xl w-full md:max-w-md rounded-t-2xl max-h-[90vh] overflow-hidden">
            <div className="p-4 md:p-6 border-b border-gray-100 flex items-center justify-between sticky top-0 bg-white">
              <div className="flex items-center gap-3">
                <div className="w-9 h-9 md:w-10 md:h-10 bg-red-100 rounded-full flex items-center justify-center">
                  <Flag className="w-4 h-4 md:w-5 md:h-5 text-red-600" />
                </div>
                <h2 className="text-lg md:text-xl font-bold text-gray-900">
                  {reportSubmitted ? 'Report Submitted' : 'Report Review'}
                </h2>
              </div>
              <button
                onClick={closeReportModal}
                className="p-2 hover:bg-gray-100 rounded-lg transition-colors -mr-2"
              >
                <X className="w-5 h-5 text-gray-500" />
              </button>
            </div>

            <div className="p-4 md:p-6 overflow-y-auto max-h-[calc(90vh-80px)]">
              {reportSubmitted ? (
                <div className="text-center py-4">
                  <div className="w-14 h-14 md:w-16 md:h-16 bg-emerald-100 rounded-full flex items-center justify-center mx-auto mb-4">
                    <Check className="w-7 h-7 md:w-8 md:h-8 text-emerald-600" />
                  </div>
                  <h3 className="text-base md:text-lg font-bold text-gray-900 mb-2">Thank you for your report</h3>
                  <p className="text-sm text-gray-600 mb-6">Our team will review this report and take appropriate action if necessary.</p>
                  <button
                    onClick={closeReportModal}
                    className="px-6 py-2.5 bg-gray-900 text-white font-semibold rounded-lg hover:bg-gray-800 transition-colors"
                  >
                    Close
                  </button>
                </div>
              ) : (
                <div className="space-y-4">
                  <div className="p-3 bg-amber-50 border border-amber-200 rounded-lg flex items-start gap-2">
                    <AlertTriangle className="w-5 h-5 text-amber-600 shrink-0 mt-0.5" />
                    <p className="text-xs md:text-sm text-amber-800">
                      Please only report reviews that violate our guidelines. False reports may be ignored.
                    </p>
                  </div>

                  <div>
                    <label className="block text-sm font-semibold text-gray-700 mb-2">
                      Reason for report *
                    </label>
                    <select
                      value={reportReason}
                      onChange={(e) => setReportReason(e.target.value)}
                      className="w-full px-4 py-3 border-2 border-gray-200 rounded-xl focus:border-red-500 focus:ring-0 text-base bg-white"
                    >
                      <option value="">Select a reason...</option>
                      <option value="fake">Suspected fake review</option>
                      <option value="inappropriate">Inappropriate content</option>
                      <option value="spam">Spam or advertisement</option>
                      <option value="wrong_product">Wrong product review</option>
                      <option value="personal_info">Contains personal information</option>
                      <option value="other">Other</option>
                    </select>
                  </div>

                  <div>
                    <label className="block text-sm font-semibold text-gray-700 mb-2">
                      Additional details (optional)
                    </label>
                    <textarea
                      value={reportDetails}
                      onChange={(e) => setReportDetails(e.target.value)}
                      placeholder="Please provide any additional context..."
                      rows={3}
                      className="w-full px-4 py-3 border-2 border-gray-200 rounded-xl focus:border-red-500 focus:ring-0 resize-none text-base"
                    />
                  </div>

                  <div>
                    <label className="block text-sm font-semibold text-gray-700 mb-2">
                      Your email (optional)
                    </label>
                    <input
                      type="email"
                      value={reportEmail}
                      onChange={(e) => setReportEmail(e.target.value)}
                      placeholder="For follow-up if needed"
                      className="w-full px-4 py-3 border-2 border-gray-200 rounded-xl focus:border-red-500 focus:ring-0 text-base"
                    />
                  </div>

                  <button
                    onClick={submitReport}
                    disabled={!reportReason || reportSubmitting}
                    className="w-full py-3.5 bg-red-600 text-white font-bold rounded-xl hover:bg-red-700 transition-colors disabled:opacity-50 disabled:cursor-not-allowed flex items-center justify-center gap-2"
                  >
                    {reportSubmitting ? (
                      <>
                        <Loader2 className="w-5 h-5 animate-spin" />
                        Submitting...
                      </>
                    ) : (
                      'Submit Report'
                    )}
                  </button>
                </div>
              )}
            </div>
          </div>
        </div>
      )}
    </>
  );
}
