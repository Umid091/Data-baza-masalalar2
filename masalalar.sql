---- 1-masamla.1996-yilning iyul oyida zakaz qilingan mahsulotlar va qaysi kompaniya tomonidan yetkazib
--    berilganligi haqida ma`lumot (Order Details, Orders, Products, Supplier)

 select to_char(order_date,'YYYY-MM-DD'), p.product_name, s.company_name from orders o
 inner join order_details od on od.order_id=o.order_id
 inner join products p on p.product_id=od.product_id
 inner join categories c on c.category_id=p.category_id
 inner join suppliers s on s.supplier_id=p.supplier_id
 where to_char(order_date,'YYYY-MM')='1996-07'



-- 2- masala.Bitta shaharda yashovchi ham haridori ham ishchisi mavjud shaharlar ro`yxatini topuvchi so`rov
--    yozing (Employees va Customers)

 select distinct e.city  from employees e
 inner join orders o on o.employee_id=e.employee_id
 inner join customers ct on ct.customer_id=o.customer_id
 where e.city=ct.city


-- 3-masala.Qaysi yilda eng ko`p zakaz qilingan mahsulot va sakaz qilgan kompaniya haqida ma’lumot.
select p.product_name ,c.company_name , sum(od.quantity) as jami_sotilgan_miqdor FROM products p
inner join order_details od on p.product_id = od.product_id
inner join orders o on od.order_id = o.order_id
inner join customers c on o.customer_id = c.customer_id
group by  p.product_name, c.company_name
order by  jami_sotilgan_miqdor desc
limit 1;


-- 4- masala.Eng ko`p zakaz qilgan va eng minimal narxdagi mahsulot va zakaz qilgan kompaniya haqida
--ma`lumot
 select  p.product_id , p.product_name ,s.company_name , sum(od.quantity) as total_quantity,
 min(od.unit_price) as min_unit_price
 from order_details od
 inner join products p on od.product_id = p.product_id
 inner join suppliers s on p.supplier_id = s.supplier_id
 group by  p.product_id, p.product_name, s.company_name


-- - 5-masala.Eng ko`p zakaz qilingan mahsulot turi bo`yicha hisobot shakllantiring
 select c.category_name,p.product_name, sum(od.quantity) as jami_zakaz_son from order_details od
 inner join products p on od.product_id =p.product_id
 inner join categories c on p.category_id = c.category_id
 group by c.category_name,product_name



-- 6-masala.Amerikada yashovchi eng faol hodimlar haqida ma`lumot shakllantiring
--Qaysi davlatdagi hodimlar eng faol ishlashi haqidagi hisobot shakllantiri
 select e.last_name, count(order_id) from employees e
 inner join orders o on o.employee_id=e.employee_id
 where e.country='USA'
 group by e.last_name



-- 7-masala.Qaysi davlatdagi hodimlar eng faol ishlashi haqidagi hisobot shakllantiring
 select e.country, count(o.order_id) as zakalar_soni from employees e
 inner join orders o on o.employee_id=e.employee_id
 group by e.country
 order by zakalar_soni desc
 limit 1;


-- 8- masala.1997-yilda eng ko`p summada buyurtma qilgan haridorlar haqida m`lumot.
 select to_char(order_date,'YYYY'), c.company_name, sum(p.unit_price) as  umumiy_sum from customers c
 inner join orders o on o.customer_id=c.customer_id
 inner join order_details od on od.order_id=o.order_id
 inner join products p on p.product_id=od.product_id
 where to_char(order_date,'YYYY')='1997'
 group by to_char(order_date,'YYYY'), c.company_name
 order by umumiy_sum desc
 limit 1;


--9-masala.Eng kam buyurtma qilingan mahsulotlar
 select p.product_name, count(o.order_id) as buyurtmalar_soni from products p
 inner join order_details od on od.product_id = p.product_id
 inner join orders o on o.order_id = od.order_id
 group by p.product_name
 having count(o.order_id) = (
     select min(product_count)
     from (
         select count(o2.order_id) as product_count
         from products p2
         inner join order_details od2 on od2.product_id = p2.product_id
         inner join orders o2 on o2.order_id = od2.order_id
         group by p2.product_id
     )
 );


-- 10-masala.1-kategoriyadagi eng qimmat sotilgan 10ta mahsulot kim tomonidan zakaz qilinganligi va qaysi
--kompaniya tomonidan yetkazib berilganligi haqida ma`lumot
 select p.product_name ,od.unit_price ,c.company_name ,s.company_name from products p
 inner join order_details od on p.product_id = od.product_id
 inner join orders o on od.order_id = o.order_id
 inner join customers c on o.customer_id = c.customer_id
 inner join shippers s on o.ship_via = s.shipper_id
 where p.category_id = 1
 order by  od.unit_price desc
 limit 10;




