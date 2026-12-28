-- W05-D1-R1 ★   Week 5: 文字列・日付・NULL 処理・CASE 応用 / Day 1 定着: 文字列関数
--
-- 【はじめて出てくる構文】 先に読んでから問題へ
--   length(文字列) … 文字数を返す
--       length('電気ケトル')   → 5
--
-- 【問題】
-- 商品名の文字数を求め、文字数の多い順（同じなら product_id 順）に上位5件を取得せよ。
--
-- 【出力列】 product_id, name, name_length
-- 【並び順】 採点対象（ORDER BY が必要）
-- 【ヒント】 このファイルの一番下にあり（詰まったら見る）
--
-- 【試し方】 このファイルを開いたまま Cmd + Shift + B
--     → 下のターミナルに実行結果が出て、続けて ✅正解 / ❌不正解 が表示される
--     書きかけでも何度でも実行してよい（DB のコピーで動くので、元のデータは変わらない）
--     ターミナルから実行する場合: python3 tokkun.py --run W05-D1-R1

-- ▼ ここに SQL を書く

SELECT product_id, name, length(name) AS name_length
FROM products
ORDER BY name_length DESC, product_id
LIMIT 5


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
-- 文字数は length()。
