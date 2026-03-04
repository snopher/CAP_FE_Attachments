sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'ui.complaint.app.fioriapp',
            componentId: 'complaints_attachmentsObjectPage',
            contextPath: '/complaints/attachments'
        },
        CustomPageDefinitions
    );
});