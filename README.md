


# 📦 E-commerce – Banco de Dados

Este projeto apresenta a **modelagem e implementação** de um banco de dados para um sistema de **e-commerce**, desenvolvido no **MySQL Workbench** e implementado em **MySQL**.  

O objetivo é estruturar as entidades, atributos e relacionamentos necessários para gerenciar clientes, vendedores, fornecedores, produtos, pedidos, pagamentos, entregas e estoques.

---

## 📊 O que contém no projeto
- **Diagrama DER** do banco de dados (pasta `docs/`)
- **Scripts SQL** (pasta `sql/`):
  - `01_create_table_e_ecommerce.sql`: criação das tabelas
  - `02_inserindo_dados.sql`: inserções de dados de exemplo
  - `03_consultas.sql`: consultas SQL de exemplo

---

## 🗂️ Estrutura do Modelo

### **1. Entidades Principais**
- **Cliente**
  - Representa os clientes cadastrados no sistema.  
  - Atributos: nome, sobrenome, CPF, endereço e data de nascimento.  
  - Cada cliente pode realizar **múltiplos pedidos**.

- **Vendedor**
  - Registra os vendedores terceiros que comercializam produtos.  
  - Atributos: razão social, nome fantasia, CPF/CNPJ, endereço e contato.  
  - Relaciona-se aos produtos vendidos no marketplace.

- **Fornecedor**
  - Identificação de fornecedores parceiros do sistema.  
  - Atributos: razão social, CNPJ, endereço e contato.  
  - Pode fornecer **múltiplos produtos** e relaciona-se ao estoque.

- **Produto**
  - Cadastro de produtos disponíveis para venda.  
  - Atributos: categoria (ENUM), descrição e valor.  
  - Pode estar associado a vendedores, fornecedores e pedidos.

- **Estoque**
  - Registra locais de armazenamento e a quantidade disponível.  
  - Permite controle de inventário dos produtos fornecidos.

- **Pedido**
  - Representa uma compra realizada pelo cliente.  
  - Atributos: status (ENUM), descrição, frete e vínculo com o cliente.  
  - Relaciona-se a produtos, pagamentos e entrega.

- **Pagamento**
  - Controla informações financeiras de um pedido.  
  - Atributos: tipo (ENUM), valor, parcelas, status (ENUM), data e código de transação.  
  - Cada pedido pode ter **múltiplos pagamentos**.

- **Entrega**
  - Dados de envio de um pedido.  
  - Atributos: código de rastreio e status (ENUM).  
  - Cada pedido possui exatamente **uma entrega**.

---

### **2. Entidades de Associação**
- **Produto_vendedor**  
  Relaciona **Produto ↔ Vendedor**, registrando a quantidade vendida.

- **Produto_fornecedor**  
  Relaciona **Produto ↔ Fornecedor**, indicando a origem de cada produto.

- **Produto/Pedido**  
  Relaciona **Produto ↔ Pedido**, permitindo pedidos com vários produtos.  
  Inclui atributos de quantidade e status.

- **Produto_em_Estoque**  
  Relaciona **Produto ↔ Estoque**, registrando onde o produto está armazenado e sua localização.

---

### **3. Regras de Negócio**
- Um **cliente** pode realizar vários pedidos, mas cada pedido pertence a apenas um cliente.  
- Um **produto** pode ser oferecido tanto por **fornecedores** quanto por **vendedores terceiros**.  
- Um **pedido** pode conter vários produtos, e um produto pode estar em diversos pedidos (**N:N**).  
- Cada **pedido** possui **apenas uma entrega** associada.  
- Um **produto** pode estar em diferentes estoques, e um estoque pode conter vários produtos (**N:N**).  
- Pagamentos são sempre vinculados ao pedido, podendo ser parcelados e em diferentes formas.  

---

## 🚀 Como usar
1. Clone este repositório:
   ```bash
   git clone https://git@github.com:zailu-tech/e-commerce-sql-project.git
