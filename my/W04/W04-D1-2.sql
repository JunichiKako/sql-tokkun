-- W04-D1-2 ★★   Week 4: サブクエリと集合演算 / Day 1: スカラサブクエリと IN
--
-- 【はじめて出てくる構文】 先に読んでから問題へ
--   IN (サブクエリ) / NOT IN (サブクエリ) … サブクエリの結果の一覧に含まれるかを調べる
--       WHERE product_id IN (SELECT product_id FROM reviews)
--   IN ('a', 'b') の値の一覧の代わりに、SELECT の結果を使える。
--   注意: NOT IN のサブクエリの結果に NULL が1つでも混ざると、結果が0件になる（Week 11 で詳しく）。
--
-- 【問題】
-- レビューが1件も付いていない商品を、サブクエリを使って取得せよ。
--
-- 【出力列】 product_id, name
--
-- 【試し方】 このファイルを開いたまま Cmd + Shift + B
--     → 下のターミナルに実行結果が出て、続けて ✅正解 / ❌不正解 が表示される
--     書きかけでも何度でも実行してよい（DB のコピーで動くので、元のデータは変わらない）
--     ターミナルから実行する場合: python3 tokkun.py --run W04-D1-2

-- ▼ ここに SQL を書く

SELECT product_id, name
FROM products
WHERE product_id NOT IN  (SELECT product_id FROM reviews)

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
