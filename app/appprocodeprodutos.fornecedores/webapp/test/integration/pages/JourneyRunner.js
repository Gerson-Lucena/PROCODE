sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"appprocodeprodutos/fornecedores/test/integration/pages/FornecedoresList",
	"appprocodeprodutos/fornecedores/test/integration/pages/FornecedoresObjectPage",
	"appprocodeprodutos/fornecedores/test/integration/pages/ProdutosObjectPage"
], function (JourneyRunner, FornecedoresList, FornecedoresObjectPage, ProdutosObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('appprocodeprodutos/fornecedores') + '/index.html',
        pages: {
			onTheFornecedoresList: FornecedoresList,
			onTheFornecedoresObjectPage: FornecedoresObjectPage,
			onTheProdutosObjectPage: ProdutosObjectPage
        },
        async: true
    });

    return runner;
});

