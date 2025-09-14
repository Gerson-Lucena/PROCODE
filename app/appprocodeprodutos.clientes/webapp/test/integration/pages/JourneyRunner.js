sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"appprocodeprodutos/clientes/test/integration/pages/ClientesList",
	"appprocodeprodutos/clientes/test/integration/pages/ClientesObjectPage",
	"appprocodeprodutos/clientes/test/integration/pages/VendasObjectPage"
], function (JourneyRunner, ClientesList, ClientesObjectPage, VendasObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('appprocodeprodutos/clientes') + '/index.html',
        pages: {
			onTheClientesList: ClientesList,
			onTheClientesObjectPage: ClientesObjectPage,
			onTheVendasObjectPage: VendasObjectPage
        },
        async: true
    });

    return runner;
});

