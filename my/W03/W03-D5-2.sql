-- W03-D5-2 ★★★   Week 3: JOIN / Day 5: 総合演習
--
-- 【はじめて出てくる構文】 先に読んでから問題へ
--   FROM 句のサブクエリ … SELECT の結果を、1つのテーブルのように扱う
--       SELECT COUNT(*)
--       FROM (SELECT DISTINCT customer_id FROM orders) AS t
--   括弧の中の SELECT を先に実行し、その結果に AS t と名前を付けて、外側の SELECT の材料にする。
--   詳しくは Week 4 で扱う。
--
-- 【問題】
-- completed の注文で購入された「顧客 × 商品」の組み合わせのうち、その顧客がその商品のレビューをまだ書いていない組み合わせは何組あるか。
--
-- 【出力列】 cnt
-- 【ヒント】 このファイルの一番下にあり（詰まったら見る）
--
-- 【試し方】 このファイルを開いたまま Cmd + Shift + B
--     → 下のターミナルに実行結果が出て、続けて ✅正解 / ❌不正解 が表示される
--     書きかけでも何度でも実行してよい（DB のコピーで動くので、元のデータは変わらない）
--     ターミナルから実行する場合: python3 tokkun.py --run W03-D5-2

-- ▼ ここに SQL を書く

SELECT COUNT(*) AS cnt
FROM (
  SELECT DISTINCT o.customer_id, oi.product_id
  FROM orders o
  JOIN order_items oi ON oi.order_id = o.order_id
  LEFT JOIN reviews r
         ON r.customer_id = o.customer_id
        AND r.product_id  = oi.product_id
  WHERE o.status = 'completed'
    AND r.review_id IS NULL
) AS t

-- ─── テーブル早見表 ───
-- 読み方: テーブル名(列名, 列名, ...)。このDBにある全テーブルと全列を並べてある
--
-- departments(department_id, name, location)
-- employees(employee_id, name, department_id, manager_id, job_title, salary, hired_on)
-- customers(customer_id, name, email, gender, birth_date, prefecture, registered_at, referrer_id)
-- categories(category_id, name, parent_id)
-- products(product_id, name, category_id, price, cost, released_on, is_discontinued)
-- orders(order_id, customer_id, ordered_at, status, payment_method, coupon_code, shipping_fee)
-- order_items(order_item_id, order_id, product_id, quantity, unit_price)
-- reviews(review_id, product_id, customer_id, rating, comment, created_at)
-- access_logs(log_id, customer_id, path, device, accessed_at)
--
-- 列の意味や実際のデータを見たいときは TABLES.md を開く:
--     Cmd + P →「TABLES」と入力して Enter → Cmd + K のあと V（プレビューを横に並べて表示）












-- ─── ヒント ───
-- 同じ顧客が同じ商品を複数回買っていても1組と数える。DISTINCT した結果をサブクエリにして数える。
