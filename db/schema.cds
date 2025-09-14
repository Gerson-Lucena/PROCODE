namespace AppProCodeProdutos;
using { cuid, managed, Currency } from '@sap/cds/common';

@assert.unique: { nome: [nome] }
entity Produtos : cuid, managed {
  nome: String(100) @mandatory;
  descricao: String(500);
  preco: Decimal(10,2);
  Currency: Currency;
  quantidadeEstoque: Integer;
  dataValidade: Date;
  fornecedor: Association to Fornecedores;
}

@assert.unique: { nome: [nome] }
entity Fornecedores : cuid, managed {
  nome: String(100) @mandatory;
  cnpj: String(14);
  endereco: String(200);
  telefone: String(15);
  produtos: Association to many Produtos on produtos.fornecedor = $self;
}

@assert.unique: { nome: [nome] }
entity Clientes : cuid, managed {
  nome: String(100) @mandatory;
  cpf: String(11);
  email: String(100);
  pontosFidelidade: Integer;
  vendas: Association to many Vendas on vendas.cliente = $self;
}

entity Vendas : cuid, managed {
  dataVenda: DateTime;
  quantidade: Integer;
  valorTotal: Decimal(10,2);
  Currency: Currency;
  cliente: Association to Clientes;
  produto: Association to Produtos;
}

