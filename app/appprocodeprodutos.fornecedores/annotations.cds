using appProCodeProdutosSrv as service from '../../srv/service';
using from '../annotations';

annotate service.Fornecedores with @(
    UI.FieldGroup #Main : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : cnpj,
            },
            {
                $Type : 'UI.DataField',
                Value : nome,
                Label : 'nome',
            },
            {
                $Type : 'UI.DataField',
                Value : endereco,
            },
            {
                $Type : 'UI.DataField',
                Value : telefone,
            },
            {
                $Type : 'UI.DataField',
                Value : createdAt,
            },
            {
                $Type : 'UI.DataField',
                Value : createdBy,
            },
            {
                $Type : 'UI.DataField',
                Value : modifiedAt,
            },
            {
                $Type : 'UI.DataField',
                Value : modifiedBy,
            },
        ],
    },
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : cnpj,
        },
        {
            $Type : 'UI.DataField',
            Value : nome,
            Label : 'nome',
        },
        {
            $Type : 'UI.DataField',
            Value : endereco,
        },
        {
            $Type : 'UI.DataField',
            Value : telefone,
        },
    ],
);

