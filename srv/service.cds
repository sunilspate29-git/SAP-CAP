using { RiskManagement as my } from '../db/schema.cds';

using { BusinessPartnerA2X as bp } from './external/BusinessPartnerA2X.cds';

@path : '/service/RiskManagementService'
service RiskManagementService
{
    annotate Risks with @restrict :
    [
        { grant : [ '*' ], to : [ 'RiskManager' ] },
        { grant : [ 'READ' ], to : [ 'RiskViewer' ] }
    ];

    entity Risks as
        projection on my.Risks;

    entity Mitigations as
        projection on my.Mitigations;

    entity BusinessPartners as
        projection on bp.A_BusinessPartner
        {
            BusinessPartner,
            Customer,
            Supplier,
            BusinessPartnerCategory,
            BusinessPartnerFullName,
            BusinessPartnerIsBlocked
        };
}

annotate RiskManagementService with @requires :
[
    'authenticated-user',
    'RiskViewer',
    'RiskManager'
];
