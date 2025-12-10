sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"demo/productsorders/test/integration/pages/ordersList",
	"demo/productsorders/test/integration/pages/ordersObjectPage"
], function (JourneyRunner, ordersList, ordersObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('demo/productsorders') + '/test/flp.html#app-preview',
        pages: {
			onTheordersList: ordersList,
			onTheordersObjectPage: ordersObjectPage
        },
        async: true
    });

    return runner;
});

