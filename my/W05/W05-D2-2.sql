-- W05-D2-2 ★★   Week 5: 文字列・日付・NULL 処理・CASE 応用 / Day 2: 日付関数
--
-- 【はじめて出てくる構文】 先に読んでから問題へ
--   strftime('%Y%m%d', 日付) … 日付を 'YYYYMMDD' の8桁の文字列にする
--       strftime('%Y%m%d', '1995-06-23')   → '19950623'
--   満年齢は「(基準日の YYYYMMDD − 生年月日の YYYYMMDD) ÷ 10000 の切り捨て」で求められる。
--       (20260101 - 19950623) / 10000   → 30
--   整数同士の割り算は切り捨てになるので、ここではそれを利用している。
--
-- 【問題】
-- 生年月日が登録されている顧客について、2026年1月1日時点の満年齢を求めよ。
--
-- 【出力列】 customer_id, name, age
-- 【ヒント】 このファイルの一番下にあり（詰まったら見る）
--
-- 【試し方】 このファイルを開いたまま Cmd + Shift + B
--     → 下のターミナルに実行結果が出て、続けて ✅正解 / ❌不正解 が表示される
--     書きかけでも何度でも実行してよい（DB のコピーで動くので、元のデータは変わらない）
--     ターミナルから実行する場合: python3 tokkun.py --run W05-D2-2

-- ▼ ここに SQL を書く

SELECT customer_id, name, (20260101 - CAST(strftime('%Y%m%d', birth_date) AS INTEGER)) / 10000 AS age
FROM customers
WHERE birth_date IS NOT NULL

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
-- (基準日を YYYYMMDD の整数にしたもの − 生年月日を YYYYMMDD の整数にしたもの) ÷ 10000 の切り捨てが満年齢になる。
