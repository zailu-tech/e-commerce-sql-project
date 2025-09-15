-- Quantos clientes?
select count(*) as Total_clientes From clients ;


-- Relação de cliente pagamento
select c.idClient, concat(c.fname, ' ',c.Lname) as Cliente, p.typepayment as Tipo_Pagamento, p.paymentStatus as Status_pagamento
from clients c
join payments p on c.idClient = p.idClient;


-- Relação cliente pedido
select c.idClient, concat(c.fname, ' ',c.Lname) as Cliente, o.idOrder as Pedido, o.orderStatus as Status_pedido
from clients c
join orders o on c.idClient = o.idOrderClient;



-- Quantos pedidos foram feitos por cada cliente?
select c.idClient, c.Fname, count(o.idOrder) as total_compras
from clients c
right join orders o on c.idClient = o.idOrderClient
group by c.idClient, c.Fname
order by total_compras desc;


-- Algum vendedor é também fornecedor?
select  a.CNPJ as Vendedor,  b.CNPJ as Fornecedor
from Seller a
join Supplier b
on a.CNPJ = b.CNPJ;



-- Relação de produtos fornecedores e estoques;
select p.idProduct, p.Pname as Produto , s.socialName as Fornecedor, ps.quantity as Quantidade, sl.location as Localização
from product p 
join productsupplier ps on p.idProduct = ps.idPsProduct
join supplier s on ps.idPsSupplier = s.idSupplier
join productstorage l on p.idProduct = l.idProductStorage
join storagelocation sl on sl.idLProduct = p.idProduct;



-- Relação de nomes dos fornecedores e nomes dos produtos
select s.idsupplier, s.socialName as Nome_fornecedor , p.Pname as Produto
from supplier s 
join productsupplier ps on s.idSupplier = ps.idPsSupplier
join product as p on ps.idPsProduct = p.idProduct;


-- Status de entrega , código de rastreamento para cada pedido
select o.idOrder as Pedido, d.tracking_code as Código_pedido, d.location as localização, d.Status_delivery as Situação
from orders o 
join delivery d on  o.idOrder = d.idOrder;

-- Estoque e localização de armazenamento
select p.Pname as produto, ls.location as localização, ps.quantity as Quantidade
from product p 
join storagelocation ls on p.idProduct = ls.idLproduct
join productstorage ps on ls.idLstorage = ps.idProductStorage;

select * from storagelocation;
select * from productstorage;

