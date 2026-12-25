-- W05-D1-1 ★★   Week 5: 文字列・日付・NULL 処理・CASE 応用 / Day 1: 文字列関数
--
-- 【はじめて出てくる構文】 先に読んでから問題へ
--   文字列関数
--       lower('ABC')               → 'abc'（小文字にする。大文字は upper）
--       instr('sato@example.com', '@')   → 5（'@' が何文字目にあるか。なければ 0）
--       substr('sato@example.com', 6)    → 'example.com'（6文字目から最後まで）
--       substr('sato@example.com', 1, 4) → 'sato'（1文字目から4文字分）
--   instr で区切り文字の位置を探し、substr でその前後を切り出す、という組み合わせでよく使う。
--
-- 【問題】
-- メールアドレスのドメイン（@ より後ろ）ごとに顧客数を求めよ。大文字・小文字の違いは無視し、ドメインは小文字で出すこと。メール未登録の顧客は除く。
--
-- 【出力列】 domain, cnt
-- 【ヒント】 このファイルの一番下にあり（詰まったら見る）
--
-- 【試し方】 このファイルを開いたまま Cmd + Shift + B
--     → 下のターミナルに実行結果が出て、続けて ✅正解 / ❌不正解 が表示される
--     書きかけでも何度でも実行してよい（DB のコピーで動くので、元のデータは変わらない）
--     ターミナルから実行する場合: python3 tokkun.py --run W05-D1-1

-- ▼ ここに SQL を書く

/*
customers 
*/

SELECT lower(substr(email,instr(email,'@') + 1)) AS domain, COUNT(customer_id) AS cnt
FROM customers
WHERE email IS NOT NULL
GROUP BY domain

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
-- SQLite は instr() と substr()。PostgreSQL なら split_part(email, '@', 2)。
