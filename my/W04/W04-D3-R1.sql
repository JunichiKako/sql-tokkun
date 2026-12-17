-- W04-D3-R1 ★★   Week 4: サブクエリと集合演算 / Day 3 定着: 派生テーブル（FROM 句のサブクエリ）
--
-- 【問題】
-- 2025年の completed の注文について「注文1件ごとの金額」を出し、その平均（平均注文金額、整数に四捨五入）を求めよ。
--
-- 【出力列】 avg_order_amount
--
-- 【試し方】 このファイルを開いたまま Cmd + Shift + B
--     → 下のターミナルに実行結果が出て、続けて ✅正解 / ❌不正解 が表示される
--     書きかけでも何度でも実行してよい（DB のコピーで動くので、元のデータは変わらない）
--     ターミナルから実行する場合: python3 tokkun.py --run W04-D3-R1

-- ▼ ここに SQL を書く

/*
内側は2025年ないで絞って、statusもcompleted
注文の１件ごとはidでGROUP BYする

外側はそれをAVGでだしROUNDする
*/

SELECT ROUND(AVG(t.order_amount))
FROM(
  SELECT o.order_id, SUM(oi.quantity * oi.unit_price) AS order_amount
  FROM orders o
  JOIN order_items oi ON oi.order_id = o.order_id
  WHERE status = 'completed'
        AND o.ordered_at < '2026-01-01'
        AND o.ordered_at >= '2025-01-01'
  GROUP BY o.order_id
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
