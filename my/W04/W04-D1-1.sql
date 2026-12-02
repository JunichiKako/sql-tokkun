-- W04-D1-1 ★   Week 4: サブクエリと集合演算 / Day 1: スカラサブクエリと IN
--
-- 【はじめて出てくる構文】 先に読んでから問題へ
--   サブクエリ（スカラサブクエリ）… SELECT の中に別の SELECT を括弧で入れる
--       WHERE price > (SELECT AVG(price) FROM products)
--   括弧の中が先に実行され、1つの値（ここでは平均価格）に置き換わってから外側が実行される。
--   1行1列の結果を返すサブクエリは、普通の値と同じように比較や計算に使える。
--
-- 【問題】
-- 全商品の平均価格より高い商品を取得せよ。
--
-- 【出力列】 product_id, name, price
--
-- 【試し方】 このファイルを開いたまま Cmd + Shift + B
--     → 下のターミナルに実行結果が出て、続けて ✅正解 / ❌不正解 が表示される
--     書きかけでも何度でも実行してよい（DB のコピーで動くので、元のデータは変わらない）
--     ターミナルから実行する場合: python3 tokkun.py --run W04-D1-1

-- ▼ ここに SQL を書く
SELECT product_id,name,price
FROM products
WHERE price > (SELECT AVG(price) FROM products)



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
