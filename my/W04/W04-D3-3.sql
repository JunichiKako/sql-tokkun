-- W04-D3-3 ★★★   Week 4: サブクエリと集合演算 / Day 3: 派生テーブル（FROM 句のサブクエリ）
--
-- 【問題】
-- 月ごと（'YYYY-MM'）に、completed の注文の売上合計と、その月で最も金額の大きかった1注文の金額を求めよ。月の昇順。
--
-- 【出力列】 ym, sales, max_order_total
-- 【並び順】 採点対象（ORDER BY が必要）
-- 【ヒント】 このファイルの一番下にあり（詰まったら見る）
--
-- 【試し方】 このファイルを開いたまま Cmd + Shift + B
--     → 下のターミナルに実行結果が出て、続けて ✅正解 / ❌不正解 が表示される
--     書きかけでも何度でも実行してよい（DB のコピーで動くので、元のデータは変わらない）
--     ターミナルから実行する場合: python3 tokkun.py --run W04-D3-3

-- ▼ ここに SQL を書く

/*
内側：注文ごとに金額を合計する（1注文 = 1行）
外側：月ごとにまとめて、SUM で売上合計、MAX で最大の1注文
*/

SELECT t.ym, 
       SUM(t.order_total) AS sales,
       MAX(t.order_total) AS max_order_total
FROM (
  SELECT o.order_id,strftime('%Y-%m',o.ordered_at) AS ym,SUM(oi.quantity * oi.unit_price) AS order_total
  FROM orders o
  JOIN order_items oi ON oi.order_id = o.order_id
  WHERE o.status = 'completed'
  GROUP BY o.order_id
) AS t
GROUP BY t.ym
ORDER BY t.ym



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
-- まず注文単位で合計を出し、それを月単位で集計する（2段階集計）。
