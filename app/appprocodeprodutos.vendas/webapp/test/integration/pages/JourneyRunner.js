sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"appprocodeprodutos/vendas/test/integration/pages/VendasList",
	"appprocodeprodutos/vendas/test/integration/pages/VendasObjectPage"
], function (JourneyRunner, VendasList, VendasObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('appprocodeprodutos/vendas') + '/index.html',
        pages: {
			onTheVendasList: VendasList,
			onTheVendasObjectPage: VendasObjectPage
        },
        async: true
    });

    return runner;
});

