sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"ui/complaint/app/fioriapp/test/integration/pages/complaintsList",
	"ui/complaint/app/fioriapp/test/integration/pages/complaintsObjectPage",
	"ui/complaint/app/fioriapp/test/integration/pages/complaints_attachmentsObjectPage"
], function (JourneyRunner, complaintsList, complaintsObjectPage, complaints_attachmentsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('ui/complaint/app/fioriapp') + '/test/flp.html#app-preview',
        pages: {
			onThecomplaintsList: complaintsList,
			onThecomplaintsObjectPage: complaintsObjectPage,
			onThecomplaints_attachmentsObjectPage: complaints_attachmentsObjectPage
        },
        async: true
    });

    return runner;
});

