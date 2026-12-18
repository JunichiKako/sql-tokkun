-- W04-D4-3 ★★   Week 4: サブクエリと集合演算 / Day 4: 集合演算（UNION / INTERSECT / EXCEPT）
--
-- 【はじめて出てくる構文】 先に読んでから問題へ
--   EXCEPT … 1つ目の SELECT の結果から、2つ目の結果に含まれる行を取り除く（差集合）
--       SELECT customer_id FROM ... 上半期の購入者
--       EXCEPT
--       SELECT customer_id FROM ... 下半期の購入者
--   上下を入れ替えると結果が変わる。Oracle では MINUS という名前。
--
-- 【問題】
-- 2025年の上半期（1〜6月）には completed の注文があるのに、下半期（7〜12月）には1件もない顧客の ID を求めよ。
--
-- 【出力列】 customer_id
--
-- 【試し方】 このファイルを開いたまま Cmd + Shift + B
--     → 下のターミナルに実行結果が出て、続けて ✅正解 / ❌不正解 が表示される
--     書きかけでも何度でも実行してよい（DB のコピーで動くので、元のデータは変わらない）
--     ターミナルから実行する場合: python3 tokkun.py --run W04-D4-3

-- ▼ ここに SQL を書く

SELECT customer_id
FROM orders
WHERE status = 'completed'
      AND ordered_at < '2025-07-01'
      AND ordered_at >= '2025-01-01'
EXCEPT
SELECT customer_id
FROM orders
WHERE status = 'completed'
      AND ordered_at < '2026-01-01'
      AND ordered_at >= '2025-07-01'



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
