using { appProCodeProdutosSrv } from '../srv/service.cds';

annotate appProCodeProdutosSrv.Produtos with @UI.HeaderInfo: { TypeName: 'Produto', TypeNamePlural: 'Produtos', Title: { Value: nome } };
annotate appProCodeProdutosSrv.Produtos with {
  ID @UI.Hidden @Common.Text: { $value: nome, ![@UI.TextArrangement]: #TextOnly }
};
annotate appProCodeProdutosSrv.Produtos with @UI.Identification: [{ Value: nome }];
annotate appProCodeProdutosSrv.Produtos with {
  fornecedor @Common.ValueList: {
    CollectionPath: 'Fornecedores',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: fornecedor_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'nome'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'cnpj'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'endereco'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'telefone'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'createdAt'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'createdBy'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'modifiedAt'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'modifiedBy'
      },
    ],
  }
};
annotate appProCodeProdutosSrv.Produtos with {
  descricao @title: 'Descrição';
  preco @title: 'Preço';
  quantidadeEstoque @title: 'Quantidade em Estoque';
  dataValidade @title: 'Data de Validade';
  createdAt @title: 'Created At';
  createdBy @title: 'Created By';
  modifiedAt @title: 'Modified At';
  modifiedBy @title: 'Modified By'
};

annotate appProCodeProdutosSrv.Produtos with {
  preco @Measures.ISOCurrency: Currency_code
};

annotate appProCodeProdutosSrv.Produtos with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: descricao },
 { $Type: 'UI.DataField', Value: preco },
 { $Type: 'UI.DataField', Value: quantidadeEstoque },
 { $Type: 'UI.DataField', Value: dataValidade },
    { $Type: 'UI.DataField', Label: 'Fornecedor', Value: fornecedor_ID }
];

annotate appProCodeProdutosSrv.Produtos with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: descricao },
 { $Type: 'UI.DataField', Value: preco },
 { $Type: 'UI.DataField', Value: quantidadeEstoque },
 { $Type: 'UI.DataField', Value: dataValidade },
 { $Type: 'UI.DataField', Value: createdAt },
 { $Type: 'UI.DataField', Value: createdBy },
 { $Type: 'UI.DataField', Value: modifiedAt },
 { $Type: 'UI.DataField', Value: modifiedBy },
    { $Type: 'UI.DataField', Label: 'Fornecedor', Value: fornecedor_ID }
  ]
};

annotate appProCodeProdutosSrv.Produtos with {
  fornecedor @Common.Text: { $value: fornecedor.nome, ![@UI.TextArrangement]: #TextOnly }
};

annotate appProCodeProdutosSrv.Produtos with {
  fornecedor @Common.Label: 'Fornecedor'
};

annotate appProCodeProdutosSrv.Produtos with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate appProCodeProdutosSrv.Produtos with @UI.SelectionFields: [
  fornecedor_ID
];

annotate appProCodeProdutosSrv.Fornecedores with @UI.HeaderInfo: { TypeName: 'Fornecedor', TypeNamePlural: 'Fornecedores', Title: { Value: nome } };
annotate appProCodeProdutosSrv.Fornecedores with {
  ID @UI.Hidden @Common.Text: { $value: nome, ![@UI.TextArrangement]: #TextOnly }
};
annotate appProCodeProdutosSrv.Fornecedores with @UI.Identification: [{ Value: nome }];
annotate appProCodeProdutosSrv.Fornecedores with @UI.DataPoint #cnpj: {
  Value: cnpj,
  Title: 'CNPJ',
};
annotate appProCodeProdutosSrv.Fornecedores with {
  cnpj @title: 'CNPJ';
  endereco @title: 'Endereço';
  telefone @title: 'Telefone';
  createdAt @title: 'Created At';
  createdBy @title: 'Created By';
  modifiedAt @title: 'Modified At';
  modifiedBy @title: 'Modified By'
};

annotate appProCodeProdutosSrv.Fornecedores with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: cnpj },
 { $Type: 'UI.DataField', Value: endereco },
 { $Type: 'UI.DataField', Value: telefone }
];

annotate appProCodeProdutosSrv.Fornecedores with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: cnpj },
 { $Type: 'UI.DataField', Value: endereco },
 { $Type: 'UI.DataField', Value: telefone },
 { $Type: 'UI.DataField', Value: createdAt },
 { $Type: 'UI.DataField', Value: createdBy },
 { $Type: 'UI.DataField', Value: modifiedAt },
 { $Type: 'UI.DataField', Value: modifiedBy }
  ]
};

annotate appProCodeProdutosSrv.Fornecedores with {
  produtos @Common.Label: 'Produtos'
};

annotate appProCodeProdutosSrv.Fornecedores with @UI.HeaderFacets: [
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#cnpj' }
];

annotate appProCodeProdutosSrv.Fornecedores with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate appProCodeProdutosSrv.Fornecedores with @UI.SelectionFields: [
  nome
];

annotate appProCodeProdutosSrv.Clientes with @UI.HeaderInfo: { TypeName: 'Cliente', TypeNamePlural: 'Clientes', Title: { Value: nome } };
annotate appProCodeProdutosSrv.Clientes with {
  ID @UI.Hidden @Common.Text: { $value: nome, ![@UI.TextArrangement]: #TextOnly }
};
annotate appProCodeProdutosSrv.Clientes with @UI.Identification: [{ Value: nome }];
annotate appProCodeProdutosSrv.Clientes with @UI.DataPoint #cpf: {
  Value: cpf,
  Title: 'CPF',
};
annotate appProCodeProdutosSrv.Clientes with {
  cpf @title: 'CPF';
  email @title: 'Email';
  pontosFidelidade @title: 'Pontos de Fidelidade';
  createdAt @title: 'Created At';
  createdBy @title: 'Created By';
  modifiedAt @title: 'Modified At';
  modifiedBy @title: 'Modified By'
};

annotate appProCodeProdutosSrv.Clientes with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: cpf },
 { $Type: 'UI.DataField', Value: email },
 { $Type: 'UI.DataField', Value: pontosFidelidade }
];

annotate appProCodeProdutosSrv.Clientes with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: cpf },
 { $Type: 'UI.DataField', Value: email },
 { $Type: 'UI.DataField', Value: pontosFidelidade },
 { $Type: 'UI.DataField', Value: createdAt },
 { $Type: 'UI.DataField', Value: createdBy },
 { $Type: 'UI.DataField', Value: modifiedAt },
 { $Type: 'UI.DataField', Value: modifiedBy }
  ]
};

annotate appProCodeProdutosSrv.Clientes with {
  vendas @Common.Label: 'Vendas'
};

annotate appProCodeProdutosSrv.Clientes with @UI.HeaderFacets: [
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#cpf' }
];

annotate appProCodeProdutosSrv.Clientes with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate appProCodeProdutosSrv.Clientes with @UI.SelectionFields: [
  nome
];

annotate appProCodeProdutosSrv.Vendas with @UI.HeaderInfo: { TypeName: 'Venda', TypeNamePlural: 'Vendas' };
annotate appProCodeProdutosSrv.Vendas with {
  cliente @Common.ValueList: {
    CollectionPath: 'Clientes',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: cliente_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'nome'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'cpf'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'email'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'pontosFidelidade'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'createdAt'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'createdBy'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'modifiedAt'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'modifiedBy'
      },
    ],
  }
};
annotate appProCodeProdutosSrv.Vendas with {
  produto @Common.ValueList: {
    CollectionPath: 'Produtos',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: produto_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'nome'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'descricao'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'preco'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'quantidadeEstoque'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'dataValidade'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'createdAt'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'createdBy'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'modifiedAt'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'modifiedBy'
      },
    ],
  }
};
annotate appProCodeProdutosSrv.Vendas with @UI.DataPoint #dataVenda: {
  Value: dataVenda,
  Title: 'Data da Venda',
};
annotate appProCodeProdutosSrv.Vendas with @UI.DataPoint #quantidade: {
  Value: quantidade,
  Title: 'Quantidade',
};
annotate appProCodeProdutosSrv.Vendas with {
  dataVenda @title: 'Data da Venda';
  quantidade @title: 'Quantidade';
  valorTotal @title: 'Valor Total';
  createdAt @title: 'Created At';
  createdBy @title: 'Created By';
  modifiedAt @title: 'Modified At';
  modifiedBy @title: 'Modified By'
};

annotate appProCodeProdutosSrv.Vendas with {
  valorTotal @Measures.ISOCurrency: Currency_code
};

annotate appProCodeProdutosSrv.Vendas with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: dataVenda },
 { $Type: 'UI.DataField', Value: quantidade },
 { $Type: 'UI.DataField', Value: valorTotal },
    { $Type: 'UI.DataField', Label: 'Cliente', Value: cliente_ID },
    { $Type: 'UI.DataField', Label: 'Produto', Value: produto_ID }
];

annotate appProCodeProdutosSrv.Vendas with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: dataVenda },
 { $Type: 'UI.DataField', Value: quantidade },
 { $Type: 'UI.DataField', Value: valorTotal },
 { $Type: 'UI.DataField', Value: createdAt },
 { $Type: 'UI.DataField', Value: createdBy },
 { $Type: 'UI.DataField', Value: modifiedAt },
 { $Type: 'UI.DataField', Value: modifiedBy },
    { $Type: 'UI.DataField', Label: 'Cliente', Value: cliente_ID },
    { $Type: 'UI.DataField', Label: 'Produto', Value: produto_ID }
  ]
};

annotate appProCodeProdutosSrv.Vendas with {
  cliente @Common.Text: { $value: cliente.nome, ![@UI.TextArrangement]: #TextOnly };
  produto @Common.Text: { $value: produto.nome, ![@UI.TextArrangement]: #TextOnly }
};

annotate appProCodeProdutosSrv.Vendas with {
  cliente @Common.Label: 'Cliente';
  produto @Common.Label: 'Produto'
};

annotate appProCodeProdutosSrv.Vendas with @UI.HeaderFacets: [
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#dataVenda' },
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#quantidade' }
];

annotate appProCodeProdutosSrv.Vendas with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate appProCodeProdutosSrv.Vendas with @UI.SelectionFields: [
  cliente_ID,
  produto_ID
];

