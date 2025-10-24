create or replace table `rakamin-kf-analytics-475910.kimia_farma.tabel_analisa` as select
--kolom dari kf_final_transaction
f.date,
f.branch_id,
f.customer_name,
f.product_id,
f.price as actual_price,
f.discount_percentage,
f.rating as rating_transaksi,
--kolom dari kf_kantor_cabang
k.branch_name,
k.kota,
k.provinsi,
k.rating as rating_cabang,
--kolom dari kf_product
p.product_name,
--hitung presentase gross laba
case 
  when f.price <= 50000 then 0.10
  when f.price > 50000 and f.price <= 100000 then 0.15
  when f.price > 100000 and f.price <= 300000 then 0.20
  when f.price > 300000 and f.price <= 500000 then 0.25
  when f.price > 500000 then 0.30
  else 0 
end as presentase_gross_laba,
--hitung nett sales
round(f.price*(1-f.discount_percentage), 2) as nett_sales,
--hitung nett_profit
round((f.price*(1-f.discount_percentage)) *
case
  when f.price <= 50000 then 0.10
  when f.price > 50000 and f.price <= 100000 then 0.15
  when f.price > 100000 and f.price <= 300000 then 0.20
  when f.price > 300000 and f.price <= 500000 then 0.25
  when f.price > 500000 then 0.30
  else 0 
end, 2) as nett_profit
from `rakamin-kf-analytics-475910.kimia_farma.kf_final_transaction` as f 
left join `rakamin-kf-analytics-475910.kimia_farma.kf_product` as p 
  on f.product_id = p.product_id
left join `rakamin-kf-analytics-475910.kimia_farma.kf_kantor_cabang` as k
  on f.branch_id = k.branch_id

