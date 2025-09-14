using appProCodeProdutosSrv as service from '../../srv/service';
using from '../annotations';

annotate service.Produtos with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : nome,
            Label : 'nome',
        },
        {
            $Type : 'UI.DataField',
            Value : descricao,
        },
        {
            $Type : 'UI.DataField',
            Value : preco,
        },
        {
            $Type : 'UI.DataField',
            Value : quantidadeEstoque,
        },
        {
            $Type : 'UI.DataField',
            Value : dataValidade,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Fornecedor',
            Value : fornecedor_ID,
        },
    ]
);

