-- W05-D1-3 ★★   Week 5: 文字列・日付・NULL 処理・CASE 応用 / Day 1: 文字列関数
--
-- 【はじめて出てくる構文】 先に読んでから問題へ
--   || … 文字列をつなげる
--       '電気ケトル' || '（' || 'キッチン家電' || '）'   → '電気ケトル（キッチン家電）'
--   MySQL では || が使えないので CONCAT(a, b, ...) を使う。
--
-- 【問題】
-- 全商品について「商品名（カテゴリ名）」という形式のラベルを作れ。括弧は全角の（ ）を使うこと。例: 電気ケトル（キッチン家電）
--
-- 【出力列】 product_id, label
--
-- 【試し方】 このファイルを開いたまま Cmd + Shift + B
--     → 下のターミナルに実行結果が出て、続けて ✅正解 / ❌不正解 が表示される
--     書きかけでも何度でも実行してよい（DB のコピーで動くので、元のデータは変わらない）
--     ターミナルから実行する場合: python3 tokkun.py --run W05-D1-3

-- ▼ ここに SQL を書く

/*

*/

SELECT p.product_id, p.name || '（' || c.name || '）' AS label
FROM products p
JOIN categories c ON c.category_id = p.category_id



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
