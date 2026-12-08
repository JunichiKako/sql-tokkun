-- W04-D2-1 ★★   Week 4: サブクエリと集合演算 / Day 2: EXISTS と相関サブクエリ
--
-- 【はじめて出てくる構文】 先に読んでから問題へ
--   EXISTS / NOT EXISTS … サブクエリの結果が1行でもあるか（ないか）を調べる
--       WHERE NOT EXISTS (
--         SELECT 1 FROM orders o
--         WHERE o.customer_id = c.customer_id
--       )
--   ・サブクエリの中で外側のテーブル（c）の列を使える。外側の1行ごとにサブクエリが評価される（相関サブクエリ）
--   ・SELECT 1 の 1 に意味はない。EXISTS は「行があるかどうか」だけを見るので、何を SELECT してもよい
--   ・NOT IN と違い、NULL の影響を受けない
--
-- 【問題】
-- 2024年12月31日までに登録した顧客のうち、2025年に completed の注文が1件もない顧客を取得せよ。
--
-- 【出力列】 customer_id, name
-- 【ヒント】 このファイルの一番下にあり（詰まったら見る）
--
-- 【試し方】 このファイルを開いたまま Cmd + Shift + B
--     → 下のターミナルに実行結果が出て、続けて ✅正解 / ❌不正解 が表示される
--     書きかけでも何度でも実行してよい（DB のコピーで動くので、元のデータは変わらない）
--     ターミナルから実行する場合: python3 tokkun.py --run W04-D2-1

-- ▼ ここに SQL を書く

SELECT customer_id, name
FROM customers c
WHERE registered_at < '2025-01-01'
  AND NOT EXISTS (
    SELECT 1 FROM orders o
    WHERE o.customer_id = c.customer_id
    AND o.status = 'completed'
    AND o.ordered_at > '2025-01-01'
    AND o.ordered_at < '2026-01-01'
  )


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
-- NOT EXISTS。
