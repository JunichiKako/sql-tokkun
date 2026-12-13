-- W04-D3-1 ★★   Week 4: サブクエリと集合演算 / Day 3: 派生テーブル（FROM 句のサブクエリ）
--
-- 【はじめて出てくる構文】 先に読んでから問題へ
--   FROM 句のサブクエリ（派生テーブル）… 集計結果をもう一度集計する
--       SELECT AVG(total)
--       FROM (
--         SELECT customer_id, SUM(...) AS total FROM ... GROUP BY customer_id
--       ) AS t
--   内側で「顧客ごとの合計」を作り、外側でその平均を出す、のように2段階で集計できる。
--   派生テーブルには必ず AS で名前を付ける。
--
-- 【問題】
-- completed の注文がある顧客について「顧客ごとの購入総額」を出し、その平均（顧客1人あたりの平均購入総額、整数に四捨五入）を求めよ。
--
-- 【出力列】 avg_total
--
-- 【試し方】 このファイルを開いたまま Cmd + Shift + B
--     → 下のターミナルに実行結果が出て、続けて ✅正解 / ❌不正解 が表示される
--     書きかけでも何度でも実行してよい（DB のコピーで動くので、元のデータは変わらない）
--     ターミナルから実行する場合: python3 tokkun.py --run W04-D3-1

-- ▼ ここに SQL を書く

SELECT ROUND(AVG(t.total)) AS avg_total
FROM (
SELECT o.customer_id,SUM(oi.quantity * oi.unit_price) AS total
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.status = 'completed'
GROUP BY o.customer_id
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
