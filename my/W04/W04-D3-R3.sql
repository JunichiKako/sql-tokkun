-- W04-D3-R3 ★★★   Week 4: サブクエリと集合演算 / Day 3 定着: 派生テーブル（FROM 句のサブクエリ）
--
-- 【問題】
-- 支払方法ごとに、completed の注文の件数、売上合計、その支払方法で最も金額の大きかった1注文の金額を求めよ。売上合計の多い順。
--
-- 【出力列】 payment_method, orders, sales, max_order_total
-- 【並び順】 採点対象（ORDER BY が必要）
-- 【ヒント】 このファイルの一番下にあり（詰まったら見る）
--
-- 【試し方】 このファイルを開いたまま Cmd + Shift + B
--     → 下のターミナルに実行結果が出て、続けて ✅正解 / ❌不正解 が表示される
--     書きかけでも何度でも実行してよい（DB のコピーで動くので、元のデータは変わらない）
--     ターミナルから実行する場合: python3 tokkun.py --run W04-D3-R3

-- ▼ ここに SQL を書く

/*

内側でordersからcompletedとcountで注文の件数、売り上げ合計はoiと繋いで計算


外側ではその中でMAXで一番大きい注文の金額を取り出す
ORDER BYで大きいもの順にする
支払い方法でまとめる
*/

SELECT t.payment_method,
       COUNT(t.order_id) AS orders,
       SUM(t.total) AS sales,
       MAX(t.total) AS max_order_total
FROM(
  SELECT o.order_id, o.payment_method, SUM(oi.quantity * oi.unit_price) AS total
  FROM orders o
  JOIN order_items oi ON oi.order_id = o.order_id
  WHERE o.status = 'completed'
  GROUP BY o.order_id
) AS t
GROUP BY t.payment_method
ORDER BY sales DESC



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
-- まず注文単位で合計を出し、それを支払方法単位で集計する（2段階集計）。
