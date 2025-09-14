using appProCodeProdutosSrv as service from '../../srv/service';
using from '../annotations';

annotate service.Clientes with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : cpf,
        },
        {
            $Type : 'UI.DataField',
            Value : nome,
            Label : 'nome',
        },
        {
            $Type : 'UI.DataField',
            Value : email,
        },
        {
            $Type : 'UI.DataField',
            Value : pontosFidelidade,
        },
    ]
);

