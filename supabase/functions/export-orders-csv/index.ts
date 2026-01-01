import "jsr:@supabase/functions-js/edge-runtime.d.ts";
import { createClient } from "npm:@supabase/supabase-js@2";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Methods": "GET, POST, OPTIONS",
  "Access-Control-Allow-Headers": "Content-Type, Authorization, X-Client-Info, Apikey",
};

Deno.serve(async (req: Request) => {
  try {
    if (req.method === "OPTIONS") {
      return new Response(null, {
        status: 200,
        headers: corsHeaders,
      });
    }

    const supabaseUrl = Deno.env.get("SUPABASE_URL")!;
    const supabaseServiceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;
    const supabase = createClient(supabaseUrl, supabaseServiceKey);

    const url = new URL(req.url);
    const status = url.searchParams.get("status") || "processing";
    const startDate = url.searchParams.get("start_date");
    const endDate = url.searchParams.get("end_date");
    const orderNumber = url.searchParams.get("order_number");
    const orderId = url.searchParams.get("order_id");

    let query = supabase
      .from("orders")
      .select("order_number, customer_name, customer_email, shipping_address, shipping_city, shipping_postal_code, shipping_country, created_at, status")
      .order("created_at", { ascending: false });

    if (orderId) {
      query = query.ilike("id", `${orderId}%`);
    } else if (orderNumber) {
      query = query.ilike("order_number", `%${orderNumber}%`);
    } else {
      if (status !== "all") {
        if (status.includes(",")) {
          const statuses = status.split(",").map(s => s.trim());
          query = query.in("status", statuses);
        } else {
          query = query.eq("status", status);
        }
      }

      if (startDate) {
        query = query.gte("created_at", startDate);
      }

      if (endDate) {
        const endDateTime = new Date(endDate);
        endDateTime.setHours(23, 59, 59, 999);
        query = query.lte("created_at", endDateTime.toISOString());
      }
    }

    const { data: orders, error } = await query;

    if (error) {
      return new Response(
        JSON.stringify({ error: error.message }),
        {
          status: 500,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        }
      );
    }

    const escapeCSV = (value: string | null | undefined): string => {
      if (value === null || value === undefined) return "";
      const str = String(value);
      if (str.includes(",") || str.includes('"') || str.includes("\n")) {
        return `"${str.replace(/"/g, '""')}"`;
      }
      return str;
    };

    const headers = ["order_reference", "customer_name", "customer_email", "customer_address", "customer_city", "customer_postal_code", "customer_country"];
    const csvRows = [headers.join(",")];

    for (const order of orders || []) {
      const row = [
        escapeCSV(order.order_number),
        escapeCSV(order.customer_name),
        escapeCSV(order.customer_email),
        escapeCSV(order.shipping_address),
        escapeCSV(order.shipping_city),
        escapeCSV(order.shipping_postal_code),
        escapeCSV(order.shipping_country),
      ];
      csvRows.push(row.join(","));
    }

    const csv = csvRows.join("\n");
    const today = new Date().toISOString().split("T")[0];
    const filename = orderId ? `order_${orderId}_${today}.csv` : orderNumber ? `order_${orderNumber}_${today}.csv` : `orders_${status}_${today}.csv`;

    return new Response(csv, {
      headers: {
        ...corsHeaders,
        "Content-Type": "text/csv; charset=utf-8",
        "Content-Disposition": `attachment; filename="${filename}"`,
      },
    });
  } catch (err) {
    return new Response(
      JSON.stringify({ error: err instanceof Error ? err.message : "Unknown error" }),
      {
        status: 500,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      }
    );
  }
});