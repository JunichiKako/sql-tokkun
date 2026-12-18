-- W04-D3-R2 ★★★   Week 4: サブクエリと集合演算 / Day 3 定着: 派生テーブル（FROM 句のサブクエリ）
--
-- 【問題】
-- 全顧客について、completed の注文回数（なければ 0）と、書いたレビューの件数（なければ 0）を取得せよ。
--
-- 【出力列】 customer_id, name, order_cnt, review_cnt
-- 【ヒント】 このファイルの一番下にあり（詰まったら見る）
--
-- 【試し方】 このファイルを開いたまま Cmd + Shift + B
--     → 下のターミナルに実行結果が出て、続けて ✅正解 / ❌不正解 が表示される
--     書きかけでも何度でも実行してよい（DB のコピーで動くので、元のデータは変わらない）
--     ターミナルから実行する場合: python3 tokkun.py --run W04-D3-R2

-- ▼ ここに SQL を書く

/*
customersテーブルからordersと繋いでcompletedとorder_idgがなければ0と判断
あとはreviewsに繋ぎ件数も内側で出す

*/

SELECT c.customer_id, c.name,
       COALESCE(o.order_cnt, 0) AS order_cnt,
       COALESCE(r.review_cnt, 0) AS review_cnt
FROM customers c
LEFT JOIN (
  SELECT customer_id, COUNT(*) AS order_cnt
  FROM orders
  WHERE status = 'completed'
  GROUP BY customer_id
) AS o ON o.customer_id = c.customer_id
LEFT JOIN (
  SELECT customer_id, COUNT(*) AS review_cnt
  FROM reviews
  GROUP BY customer_id
) AS r ON r.customer_id = c.customer_id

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
-- orders と reviews を両方そのまま customers に JOIN すると、注文数 × レビュー数 の行ができて件数が水増しされる。
