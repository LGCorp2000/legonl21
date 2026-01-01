import { useEffect, useState, useRef } from 'react';
import { useSearchParams, useNavigate } from 'react-router-dom';
import { supabase } from '../lib/supabase';
import { Product } from '../types';
import { ProductCard } from '../components/ProductCard';
import { Search as SearchIcon, X } from 'lucide-react';
import { useAuth } from '../contexts/AuthContext';
import { useLanguage } from '../contexts/LanguageContext';
import { expandSearchQuery } from '../lib/fuzzySearch';
import { EmptyState } from '../components/EmptyState';
import { ProductGridSkeleton } from '../components/SkeletonLoader';
import { analytics } from '../lib/analytics';

export function Search() {
  const [searchParams] = useSearchParams();
  const navigate = useNavigate();
  const query = searchParams.get('q') || '';
  const { user } = useAuth();
  const { language, t } = useLanguage();
  const [products, setProducts] = useState<Product[]>([]);
  const [loading, setLoading] = useState(false);
  const [didYouMean, setDidYouMean] = useState<string | null>(null);
  const [searchInput, setSearchInput] = useState(query);
  const inputRef = useRef<HTMLInputElement>(null);
  const debounceRef = useRef<number>();
  const cacheRef = useRef<Map<string, Product[]>>(new Map());

  useEffect(() => {
    if (query) {
      setSearchInput(query);
      searchProducts(query);
    } else {
      setProducts([]);
      inputRef.current?.focus();
    }
  }, [query]);

  useEffect(() => {
    if (debounceRef.current) {
      clearTimeout(debounceRef.current);
    }

    if (searchInput.trim().length > 1 && searchInput !== query) {
      setLoading(true);
      debounceRef.current = window.setTimeout(() => {
        searchProducts(searchInput);
      }, 150);
    }

    return () => {
      if (debounceRef.current) {
        clearTimeout(debounceRef.current);
      }
    };
  }, [searchInput]);

  const handleSearchSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    if (searchInput.trim()) {
      navigate(`/search?q=${encodeURIComponent(searchInput.trim())}`);
    }
  };

  const clearSearch = () => {
    setSearchInput('');
    setProducts([]);
    inputRef.current?.focus();
  };

  const levenshteinDistance = (str1: string, str2: string): number => {
    const matrix: number[][] = [];

    for (let i = 0; i <= str2.length; i++) {
      matrix[i] = [i];
    }

    for (let j = 0; j <= str1.length; j++) {
      matrix[0][j] = j;
    }

    for (let i = 1; i <= str2.length; i++) {
      for (let j = 1; j <= str1.length; j++) {
        if (str2.charAt(i - 1) === str1.charAt(j - 1)) {
          matrix[i][j] = matrix[i - 1][j - 1];
        } else {
          matrix[i][j] = Math.min(
            matrix[i - 1][j - 1] + 1,
            matrix[i][j - 1] + 1,
            matrix[i - 1][j] + 1
          );
        }
      }
    }

    return matrix[str2.length][str1.length];
  };

  const findSimilarQuery = async (searchQuery: string) => {
    const { data: allProducts } = await supabase
      .from('products')
      .select('name, sku')
      .limit(200);

    if (!allProducts) return null;

    const normalizedQuery = searchQuery.toLowerCase();
    let bestMatch: string | null = null;
    let bestDistance = Infinity;

    for (const product of allProducts) {
      const productName = product.name.toLowerCase();
      const words = productName.split(' ');

      for (const word of words) {
        if (word.length >= 4) {
          const wordDistance = levenshteinDistance(normalizedQuery, word);
          if (wordDistance < bestDistance && wordDistance <= 2 && wordDistance > 0) {
            bestDistance = wordDistance;
            bestMatch = word;
          }
        }
      }
    }

    return bestMatch;
  };

  const searchProducts = async (searchTerm: string) => {
    const cacheKey = searchTerm.toLowerCase().trim();

    if (cacheRef.current.has(cacheKey)) {
      setProducts(cacheRef.current.get(cacheKey) || []);
      setLoading(false);
      return;
    }

    setLoading(true);

    const expandedQueries = expandSearchQuery(searchTerm);

    const orConditions = expandedQueries.map(q => {
      if (language === 'nl') {
        return `name.ilike.%${q}%,description.ilike.%${q}%,name_nl.ilike.%${q}%,description_nl.ilike.%${q}%,sku.ilike.%${q}%`;
      }
      return `name.ilike.%${q}%,description.ilike.%${q}%,sku.ilike.%${q}%`;
    }).join(',');

    const { data } = await supabase
      .from('products')
      .select('*')
      .or(orConditions)
      .order('name');

    const results = data || [];

    cacheRef.current.set(cacheKey, results);
    if (cacheRef.current.size > 50) {
      const firstKey = cacheRef.current.keys().next().value;
      if (firstKey) cacheRef.current.delete(firstKey);
    }

    setProducts(results);

    analytics.trackSearch(searchTerm, results.length, user?.id);

    if (results.length === 0) {
      const suggestion = await findSimilarQuery(searchTerm);
      setDidYouMean(suggestion);
    } else {
      setDidYouMean(null);
    }

    setLoading(false);
  };

  return (
    <div className="min-h-screen bg-gray-50 py-8">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="mb-8">
          <h1 className="text-4xl font-bold text-gray-900 mb-2">{t('search.title') || 'Search LEGO Sets'}</h1>
          <p className="text-gray-600">{t('search.subtitle') || 'Find your favorite LEGO sets by name, theme, or set number'}</p>
        </div>

        <form onSubmit={handleSearchSubmit} className="mb-8">
          <div className="relative max-w-2xl">
            <input
              ref={inputRef}
              type="text"
              value={searchInput}
              onChange={(e) => setSearchInput(e.target.value)}
              placeholder={t('placeholders.searchLego') || 'Search for LEGO sets...'}
              className="w-full pl-14 pr-12 py-4 text-lg border-2 border-gray-200 rounded-2xl focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent transition-all bg-white shadow-sm"
              autoFocus
            />
            <SearchIcon className="w-6 h-6 text-gray-400 absolute left-5 top-1/2 transform -translate-y-1/2" />
            {searchInput && (
              <button
                type="button"
                onClick={clearSearch}
                className="absolute right-14 top-1/2 transform -translate-y-1/2 p-1.5 hover:bg-gray-100 rounded-full transition-colors"
              >
                <X className="w-5 h-5 text-gray-400" />
              </button>
            )}
            <button
              type="submit"
              className="absolute right-3 top-1/2 transform -translate-y-1/2 bg-red-600 hover:bg-red-700 text-white p-2.5 rounded-xl transition-colors"
            >
              <SearchIcon className="w-5 h-5" />
            </button>
          </div>
        </form>

        {(searchInput.trim().length > 1 || query) && (
          <div className="mb-6">
            <p className="text-gray-600">
              {loading ? t('search.searching') || 'Searching...' : `${products.length} ${products.length === 1 ? t('search.result') || 'result' : t('search.results') || 'results'} ${t('search.for') || 'for'} "${searchInput || query}"`}
            </p>
            {didYouMean && !loading && (
              <div className="mt-4 p-4 bg-blue-50 rounded-lg">
                <p className="text-blue-900">
                  {t('search.didYouMean') || 'Did you mean'}:{' '}
                  <button
                    onClick={() => navigate(`/search?q=${encodeURIComponent(didYouMean)}`)}
                    className="font-semibold text-blue-600 hover:text-blue-700 underline"
                  >
                    {didYouMean}
                  </button>
                  ?
                </p>
              </div>
            )}
          </div>
        )}

        {loading ? (
          <ProductGridSkeleton count={8} />
        ) : products.length > 0 ? (
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">
            {products.map((product) => (
              <ProductCard
                key={product.id}
                product={product}
                onClick={() => analytics.trackSearchClick(product.id)}
              />
            ))}
          </div>
        ) : searchInput.trim().length > 1 ? (
          <EmptyState
            type="search"
            message={`We couldn't find any products matching "${searchInput}". Try different keywords or browse our collections.`}
          />
        ) : (
          <div className="text-center py-16">
            <SearchIcon className="w-16 h-16 text-gray-300 mx-auto mb-4" />
            <p className="text-gray-500 text-lg">{t('search.startTyping') || 'Start typing to search for LEGO sets'}</p>
          </div>
        )}
      </div>
    </div>
  );
}
