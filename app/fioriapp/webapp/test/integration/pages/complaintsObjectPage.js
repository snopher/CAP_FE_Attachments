sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'ui.complaint.app.fioriapp',
            componentId: 'complaintsObjectPage',
            contextPath: '/complaints'
        },
        CustomPageDefinitions
    );
});