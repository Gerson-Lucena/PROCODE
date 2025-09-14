sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'appprocodeprodutos.fornecedores',
            componentId: 'ProdutosObjectPage',
            contextPath: '/Fornecedores/produtos'
        },
        CustomPageDefinitions
    );
});