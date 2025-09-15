use e_commerce;

select * from clients;

-- Fname, Minit, Lname, CPF, Address, birth_date
insert into Clients (Fname, Minit, Lname, CPF, Address, birth_date) values
('Maria','W','Silva','12346789','rua silva de prata 29, Carangola - Cidade das flores', '1985-05-15'),
('Matheus','D','Pimentel','987654321','rua alameda 289, Centro - Cidade das flores', '1992-11-20'),
('Ricardo','F','Silva','45678913','avenida alemda vinha 1009, Centro - Cidade das flores', '1978-08-10'),
('Julia','S','França','789123456','rua lareirejas 861, Centro - Cidade das flores', '2001-02-25'),
('Roberta','G','Assis','98745631','avenidade koller 19, Centro - Cidade das flores', '1995-09-01'),
('Isabela','W','Cruz','654789123','rua alemda das flores 28, Centro - Cidade das flores', '1989-07-07');


-- Pname, classification_kids, category, rating, size
insert into product (Pname, classification_kids, category, avaliação, size) values
('Fone de ouvido', 'false', 'Eletrônico', '4', null),
('Barbie Elsa', 'true', 'Brinquedos', '3', null),
('Body Carters', 'true', 'Vestimenta', '5', null),
('Microfone Vedo - Youtuber', 'false', 'Eletrônico', '4', null),
('Sofá retrátil', 'false', 'Móveis', '3', '3x57x80'),
('Farinha de arroz', 'false', 'Alimentos', '2', null),
('Fire Stick Amazon', 'false', 'Eletrônico', '3', null);

select * from product;


-- idOrderClient, orderStatus, orderDescription, sendValue, paymentCash
insert into orders (idOrderClient, orderStatus, orderDescription, freight, paymentCash) values
(1, default, 'compra via aplicativo', null, 1),
(2, default, 'compra via aplicativo', 50, 0),
(3, 'Confirmado', null, null, 1),
(4, 'default', 'compra via web site', 150, 0);

select * from orders;

insert into product (Pname, classifications_kids, category, rating, size) values
('Fone de ouvido', false, 'Eletrônicos', '4', null),
('Barbie Elsa', true, 'Brinquedos', '3', null),
('Body Carters', true, 'Vestuários', '5', null),
('Microfone Vedo - Youtuber', false, 'Eletrônicos', '4', null),
('Sofá retrátil', false, 'Móveis', '3', '3x57x80'),
('Farinha de arroz', false, 'Alimentos', '2', null),
('Fire Stick Amazon', false, 'Eletrônicos', '3', null);



-- idPOproduct,  idpOrder, poQuantity, poStatus
insert into productOrder (idPOproduct,  idpOrder, poQuantity, poStatus) values
(1, 5, 2, null),
(2, 5, 1, null),
(3, 6, 1, null);

select * from productorder;

-- idClient, idOrder,  typepayment , limitAvailable, paymentStatus, paymentDate, amount, transactionCode, installments
INSERT INTO payments (idClient, idOrder,  typepayment , limitAvailable, paymentStatus, paymentDate, amount, transactionCode, installments) values
(1, 5, 'Cartão Débito', 1000.00, 'Aprovado', '2023-01-10 10:30:00', 100.00, 'TRANS-001-A1B2C3', 1),
(2, 6, 'Pix', 500.00, 'Aprovado', '2023-01-12 14:00:00', 50.00, 'TRANS-002-D4E5F6', 1),
(3, 7, 'Boleto', NULL, 'Pendente', '2023-01-15 09:45:00', 75.50, 'TRANS-003-G7H8I9', 1),
(4, 8, 'Cartão Crédito', 2000.00, 'Pendente', '2023-01-18 11:20:00', 150.00, 'TRANS-004-J0K1L2', 2);

select * from payments;


-- storageLocation, quantity
insert into productStorage (storageLocation, quantity) values
('Rio de Janeiro', 1000),
('Rio de Janeiro', 500),
('São Paulo', 10),
('São Paulo', 100),
('São Paulo', 10),
('Brasília', 60);


-- idLproduct, idLstorage, location
insert into storageLocation (idLproduct, idLstorage, location) values
(1, 2, 'RJ'),
(2, 6, 'GO');


-- SocialName, CNPJ, contact, address
insert into supplier (SocialName, CNPJ, contact, address) values
('Almeida e filhos', '123456789123456', '21985474', 'Rua das Flores, 123, Bairro Centro, Rio de Janeiro'),
('Eletrônicos Silva', '854519649143457', '21985484', 'Avenida Paulista, 1000, São Paulo'),
('Eletrônicos Valma', '934567893934695', '21975474', 'Rua Tiradentes, 50, Bairro Jardim, Belo Horizonte');


-- idPsSupplier, idPsProduct, quantity
insert into productSupplier (idPsSupplier, idPsProduct, quantity) values
(1, 1, 500),
(1, 2, 400),
(2, 4, 633),
(3, 3, 5),
(2, 5, 10);


-- SocialName, tradeName, CNPJ, CPF, contact, address
insert into seller (SocialName, tradeName, CNPJ, CPF, contact, address) values
('Tech eletronics', null, '123456789456321', null,  '219946287', 'Avenida Brasil, 500, Rio de Janeiro'),
('Botique Durgas', null, null, '123456783',  '219567895', 'Rua do Ouvidor, 80, Rio de Janeiro'),
('Kids World', null, '456789123654485', null,  '1198657484', 'Rua Augusta, 2000, São Paulo');


-- idPseller, idProduct, prodQuantity
insert into productSeller (idPseller, idProduct, prodQuantity) values
(1, 6, 80),
(2, 7, 10);

-- idOrder, location, tracking_code, Status_delivery
insert into delivery (idOrder, location, tracking_code, Status_delivery) values
(5, 'rua silva de prata 29, Carangola', 'BR123456789BR', 'Entregue'),
(6, 'rua alameda 289, Centro', 'BR987654321BR', default),
(7, 'avenida alemda vinha 1009, Centro', 'BR45678913BR', default),
(8, 'rua lareirejas 861, Centro', 'BR789123456BR', 'Entregue');

select * from clients c, orders o where c.idClient = o.idOrderClient;

-- Quantos pedidos foram feitos por cada cliente?
select c.idClient, c.Fname, count(o.idOrder) as Total_pedidos
from clients c
left join orders o on c.idClient = o.idOrderClient
group by c.idClient, c.Fname
order by Total_pedidos desc;