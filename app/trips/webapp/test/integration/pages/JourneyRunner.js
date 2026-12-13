sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"trips/test/integration/pages/TripsList.gen",
	"trips/test/integration/pages/TripsObjectPage.gen",
	"trips/test/integration/pages/ExpensesObjectPage.gen"
], function (JourneyRunner, TripsListGenerated, TripsObjectPageGenerated, ExpensesObjectPageGenerated) {
    'use strict';

    const runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('trips') + '/test/flpSandbox.html#trips-tile',
        pages: {
			onTheTripsListGenerated: TripsListGenerated,
			onTheTripsObjectPageGenerated: TripsObjectPageGenerated,
			onTheExpensesObjectPageGenerated: ExpensesObjectPageGenerated
        },
        async: true
    });

    return runner;
});

