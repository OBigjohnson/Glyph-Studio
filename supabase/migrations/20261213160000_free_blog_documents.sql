-- Allow genuinely free blog PDF downloads: both prices 0 = free,
-- both prices positive = paid. Mixed zero/positive stays invalid.
alter table public.blog_posts
  drop constraint if exists blog_posts_document_prices_check;

alter table public.blog_posts
  add constraint blog_posts_document_prices_check check (
    (document_storage_path is null
      and document_title is null
      and document_ngn_price is null
      and document_usd_price is null)
    or (document_storage_path is not null
      and document_title is not null
      and length(trim(document_title)) between 1 and 180
      and document_ngn_price is not null
      and document_usd_price is not null
      and (
        (document_ngn_price = 0 and document_usd_price = 0)
        or (document_ngn_price > 0 and document_usd_price > 0)
      ))
  );
