using { AppProCodeProdutos as my } from '../db/schema.cds';

@path: '/service/appProCodeProdutos'
@requires: 'authenticated-user'
service appProCodeProdutosSrv {
  @odata.draft.enabled
  entity Produtos as projection on my.Produtos;
  @odata.draft.enabled
  entity Fornecedores as projection on my.Fornecedores;
  @odata.draft.enabled
  entity Clientes as projection on my.Clientes;
  @odata.draft.enabled
  entity Vendas as projection on my.Vendas;
}