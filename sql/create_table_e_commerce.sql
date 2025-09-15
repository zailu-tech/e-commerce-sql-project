-- CREATE database  e_commerce;

use e_commerce;
create table clients (
	idClient int auto_increment primary key,
	Fname varchar(10),
	Minit char(3),
	Lname varchar(20),
	CPF char(11) NOT NULL,
	Address varchar(30),
	Birth_date date NOT NULL,
	constraint unique_cpf_client unique (CPF)
);

alter table clients auto_increment = 1;


create table Product (
	idProduct int auto_increment primary key,
	Pname varchar(255) NOT NULL,
	classifications_kids bool default false,
	Category ENUM('Eletrônicos', 'Vestuários', 'Brinquedos', 'Alimentos', 'Móveis') NOT NULL,
    Product_Description varchar(255),
	Rating float default 0,
	Size varchar(10)

);


alter table product auto_increment = 1;


create table payments (
   idPayment int auto_increment primary key,
   idClient int not null,
   idOrder int,
   typepayment enum('Boleto', 'Cartão Débito', 'Cartão crédito', 'Pix'),
   limitAvailable float,
   paymentStatus enum('Aprovado', 'Pendente', 'Recusado', 'Estornado') default 'Pendente',
   paymentDate datetime not null,
   amount decimal(10,2) not null,
   transactionCode varchar(50),
   installments int default 1,
   UNIQUE key unique_client_order (idClient, idOrder),
   constraint fk_payments_client foreign key (idClient) references clients (idClient),
   constraint fk_payments_orders foreign key (idOrder) references orders (idOrder)

);


ALTER TABLE payments AUTO_INCREMENT = 1;

-- Criar tabela pedido

create table orders(
    idOrder int auto_increment primary key,
    idOrderClient int,
    OrderStatus enum('Cancelado', 'Confirmado', 'Em processamento') not null,
    OrderDescription varchar(255),
    Freight float default 10,
    paymentCash bool default false,
    constraint fk_orders_client foreign key (idOrderClient) references clients (idClient)
      on update cascade
);

alter table orders auto_increment = 1;


create table productStorage(
    idProductStorage int auto_increment primary key,
	storageLocation varchar(255) not null,
    quantity int not null
);

alter table productStorage auto_increment = 1;



create table Supplier(
    idSupplier int auto_increment primary key,
	socialName varchar(255) not null,
    CNPJ char(15),
    address varchar(255) not null,
    contact char(11) not null,
    constraint unique_supplier unique (CNPJ)
);
alter table  Supplier auto_increment = 1;



create table seller(
    idSeller int auto_increment primary key,
	socialName varchar(255) not null,
    tradeName varchar(255),
    CNPJ char(15),
    CPF char(11),
    contact char(11) not null,
    address varchar(255) not null,
    constraint unique_cnpj_seller unique (CNPJ),
    constraint unique_cpf_seller unique (CPF)
);

alter table  seller auto_increment = 1;




create table delivery (
idDelivery int auto_increment primary key,
idOrder int not null,
location varchar(255) not null,
tracking_code varchar(50) unique  not null,
Status_delivery ENUM('Em deslocamento', 'Entregue', 'Não entregue') default 'Em deslocamento',
constraint fk_delivery_order foreign key (idOrder) references orders(idOrder)

);

ALTER TABLE delivery AUTO_INCREMENT = 1;


create table productSeller(
    idPseller int,
    idProduct int,
    prodQuantity int default 1,
    primary key (idPseller, idProduct),
    constraint fk_product_seller foreign key (idPseller) references seller (idSeller),
	constraint fk_product_product foreign key (idProduct) references product (idProduct)

);


create table productOrder(
    idPOproduct int,
    idpOrder int,
    poQuantity int default 1,
    poStatus ENUM("Disponível", "Sem estoque") default 'Disponível',
    primary key (idPOproduct,  idpOrder),
    constraint fk_productOrder_seller foreign key (idPOproduct) references product (idProduct),
	constraint fk_productOrder_product foreign key ( idpOrder) references orders (idOrder)

);


create table storageLocation(
    idLproduct int,
    idLstorage int,
    location varchar(255) not null,
    primary key (idLproduct, idLstorage ),
    constraint fk_storage_location_product foreign key ( idLproduct) references product (idProduct),
	constraint fk_storage_location_storage foreign key ( idLstorage ) references productStorage (idProductStorage)

);




create table productSupplier(
	idPsSupplier int,
    idPsProduct int,
    quantity int not null,
    primary key (idPsSupplier,   idPsProduct),
    constraint fk_product_supplier_supplier_suplier foreign key ( idPsSupplier ) references supplier (  idSupplier),
	constraint fk_product_suplier_product foreign key (   idPsProduct ) references  product (  idProduct)

);












