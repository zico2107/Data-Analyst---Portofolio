-- Soal 2: Volume penjualan per kategori, 2020-2024
-- Final Project SQL MySkill - Kelompok B1
-- Kontribusi query: Muhammad Al Farel
-- Sumber: laporan "Analisis Performa Tokopaedi 2024", slide 7.
-- Query disalin dari laporan; format penulisan dirapikan.
-- Filter is_net = 1 mengikuti definisi transaksi selesai pada materi tugas.
-- Hasil mencakup kategori yang memiliki data pada kelima tahun.

WITH category_detail AS (
    SELECT
        EXTRACT(YEAR FROM order_date) AS tahun,
        pd.category,
        SUM(od.quantity) AS qty_terjual
    FROM order_detail od
    JOIN product_detail pd
        ON od.sku_id = pd.sku_id
    WHERE od.is_net = 1
    GROUP BY 1, 2
    ORDER BY 1
)
SELECT
    a.category,
    a.qty_terjual AS terjual_2020,
    b.qty_terjual AS terjual_2021,
    c.qty_terjual AS terjual_2022,
    d.qty_terjual AS terjual_2023,
    e.qty_terjual AS terjual_2024
FROM category_detail a
JOIN category_detail b
    ON a.category = b.category
JOIN category_detail c
    ON a.category = c.category
JOIN category_detail d
    ON a.category = d.category
JOIN category_detail e
    ON a.category = e.category
WHERE a.tahun = '2020'
    AND b.tahun = '2021'
    AND c.tahun = '2022'
    AND d.tahun = '2023'
    AND e.tahun = '2024'
GROUP BY 1, 2, 3, 4, 5, 6
ORDER BY 1;
