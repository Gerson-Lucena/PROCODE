sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"appprocodeprodutos/produtos/test/integration/pages/ProdutosList",
	"appprocodeprodutos/produtos/test/integration/pages/ProdutosObjectPage"
], function (JourneyRunner, ProdutosList, ProdutosObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('appprocodeprodutos/produtos') + '/index.html',
        pages: {
			onTheProdutosList: ProdutosList,
			onTheProdutosObjectPage: ProdutosObjectPage
        },
        async: true
    });

    return runner;
});

