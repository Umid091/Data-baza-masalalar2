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




-- 11-masala:Ko`p zakaz qilingan ammo narxi arzon mahsulotlar ro`yxatini shakllantiring

 select 	p.product_name, p.unit_price, count(od.product_id) from products p
 inner join order_details od on od.product_id=p.product_id
 group by p.product_name, p.unit_price
 having   p.unit_price=(select 	 min(p.unit_price) from products p
 inner join order_details od on od.product_id=p.product_id
 group by p.product_name, p.unit_price
 order by min(p.unit_price) limit 1)
 order by count(od.product_id) desc


-- 12-masala:Canadada yashovchi va zakazlar soni kam bo`lgan kompaniyalar soni chiqarilsin
 select s.company_name ,count(od.order_id) from suppliers s
 inner join products p on p.supplier_id=s.supplier_id
 inner join order_details od on od.product_id=p.product_id
 where s.country='Canada'
 group by s.company_name
 order by count(od.order_id)
 limit 1




-- 13-masala:Har bir kategoriya bo`yicha eng qimmat maxsulotni chop etuvchi so`rov yozing (products va
-- categories)

 select  category_name, p.unit_price from products p
 inner join categories c on c.category_id=p.category_id
 group by category_name, p.unit_price
 order by p.unit_price desc
 limit 1


-- 14-masala:Eng ko`p buyurtma qilgan 10ta haridorni chop etuvchi so`rov yozing (Customers va Orders)

 select c.company_name, count(o.order_id) from customers c
 inner join orders o on o.customer_id=c.customer_id
 group by c.company_name
 order by count(o.order_id) desc limit 10




-- 15-masala:Eng kam sotilgan 10ta maxsulotni topuvchi so`rov yozing (Products va Order Details)

 select p.product_name ,count(od.product_id) from products p
 inner join order_details od on od.product_id=p.product_id
 group by p.product_name
 having count(od.product_id)=any(select  count(od.product_id) from products p
 inner join order_details od on od.product_id=p.product_id
 group by p.product_name
 order by count(od.product_id) limit 10)
 order by count(od.product_id)



-- 16-masala:1996-yilda buyurtma qilingan maxsulotlarning umumiy summasini topuvchi so`rov yozing
-- (Orders va Order Details)

 select to_char(order_date,'YYYY'), sum(od.unit_price) from orders o
 inner join order_details od on od.order_id=o.order_id
 where to_char(order_date,'YYYY')='1996'
 group by to_char(order_date,'YYYY')


