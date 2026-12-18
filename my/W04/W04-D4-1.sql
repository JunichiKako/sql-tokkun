-- W04-D4-1 ★★   Week 4: サブクエリと集合演算 / Day 4: 集合演算（UNION / INTERSECT / EXCEPT）
--
-- 【はじめて出てくる構文】 先に読んでから問題へ
--   UNION ALL … 2つの SELECT の結果を縦につなげる
--       SELECT 'registered', registered_at FROM customers WHERE ...
--       UNION ALL
--       SELECT 'ordered', ordered_at FROM orders WHERE ...
--   ・2つの SELECT の列の数と並びをそろえる
--   ・UNION（ALL なし）は重複行を1つにまとめる。重複を消す必要がなければ速い UNION ALL を使う
--   ・ORDER BY は最後に1回だけ書き、全体を並べ替える
--
-- 【問題】
-- 顧客ID 1 の行動履歴を1つの時系列にまとめよ。会員登録を 'registered'、注文を 'ordered' というイベント種別で表し、日時の昇順に並べること。
--
-- 【出力列】 event_type, event_at
-- 【並び順】 採点対象（ORDER BY が必要）
--
-- 【試し方】 このファイルを開いたまま Cmd + Shift + B
--     → 下のターミナルに実行結果が出て、続けて ✅正解 / ❌不正解 が表示される
--     書きかけでも何度でも実行してよい（DB のコピーで動くので、元のデータは変わらない）
--     ターミナルから実行する場合: python3 tokkun.py --run W04-D4-1

-- ▼ ここに SQL を書く

SELECT 'registered' AS event_type, registered_at AS event_at
FROM customers 
WHERE customer_id = 1
UNION ALL 
SELECT 'ordered',ordered_at 
FROM orders
WHERE customer_id = 1
ORDER BY event_at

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
