-- W05-D2-3 ★★★   Week 5: 文字列・日付・NULL 処理・CASE 応用 / Day 2: 日付関数
--
-- 【はじめて出てくる構文】 先に読んでから問題へ
--   julianday(日時) … 日時を「ある基準日からの経過日数」（小数付き）に変換する
--       julianday('2025-03-15') - julianday('2025-03-10')   → 5.0
--   2つの julianday の差で、何日離れているかが分かる。時刻も含むので 0.5（12時間）のような値も出る。
--   PostgreSQL なら a - b、MySQL なら DATEDIFF(a, b) を使う。
--
-- 【問題】
-- 注文したことがある顧客について、会員登録から初回注文（ステータスは問わない）までの日数を求め、その平均（小数第1位まで）を出せ。日数は時刻も含めた実数（julianday の差）で計算すること。
--
-- 【出力列】 avg_days
--
-- 【試し方】 このファイルを開いたまま Cmd + Shift + B
--     → 下のターミナルに実行結果が出て、続けて ✅正解 / ❌不正解 が表示される
--     書きかけでも何度でも実行してよい（DB のコピーで動くので、元のデータは変わらない）
--     ターミナルから実行する場合: python3 tokkun.py --run W05-D2-3

-- ▼ ここに SQL を書く

SELECT ROUND(AVG(julianday(f.first_order_at) - julianday(c.registered_at)), 1) AS avg_days
FROM customers c
JOIN(
  SELECT customer_id, MIN(ordered_at) AS first_order_at
  FROM orders
  GROUP BY customer_id
) AS f ON f.customer_id = c.customer_id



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
