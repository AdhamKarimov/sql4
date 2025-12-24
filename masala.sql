select p.product_name ,p.unit_price ,count(od.order_id) from products p
inner join order_details od on p.product_id=od.product_id
where p.unit_price<(select avg(unit_price)from products)
group by p.product_name ,p.unit_price
order by count(od.order_id) desc


select s.company_name , count(o.order_id) from suppliers s
inner join products p on s.supplier_id =p.supplier_id
inner join order_details od on p.product_id=od.product_id
inner join orders o on o.order_id=od.order_id
where s.city='London'
group by s.company_name
having count(o.order_id)=(select count(o.order_id) from suppliers s
inner join products p on s.supplier_id =p.supplier_id
inner join order_details od on p.product_id=od.product_id
inner join orders o on o.order_id=od.order_id
where s.city='London'
group by s.company_name limit 1)
order by count(o.order_id)

select c.category_id, p.product_name, p.unit_price from products p
inner join categories c on p.category_id=c.category_id
where p.unit_price=(select max(p2.unit_price) from products p2
where p.category_id=p2.category_id)
order by c.category_id

select c.company_name , count(o.order_id) from orders o
inner join customers c on c.customer_id=o.customer_id
group by c.company_name
order by count(o.order_id) desc
limit 10;

select p.product_name, sum(od.quantity) from products p
inner join order_details od on od.product_id=p.product_id
group by p.product_name
order by sum(od.quantity)
limit 10;

select to_char(o.order_date,'YYYY') , sum(od.quantity * od.unit_price) from orders o
inner join  order_details od on od.order_id=o.order_id
where to_char(o.order_date,'YYYY')='1996'
group by to_char(o.order_date,'YYYY')

