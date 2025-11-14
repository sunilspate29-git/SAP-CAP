using { BusinessPartnerA2X as bp } from '../srv/external/BusinessPartnerA2X.cds'; 
namespace RiskManagement;

entity Risks {
    key ID          : UUID;
    title           : String(100);
    prio            : String(5);
    descr           : String(100);
    impact          : Integer;
    criticality     : Integer;

    // Backlink to Mitigations (one Risk -> many Mitigations)
    miti            : Association to many Mitigations on miti.risks = $self;

supplier        : Association to bp.A_BusinessPartner;
}

entity Mitigations {
    key ID          : UUID;
    createdAt       : String(100);
    createdBy       : String(100);
    description     : String(100);
    owner           : String(100);
    timeline        : String(100);

    // Association from Mitigation -> Risk (named "risks")
    // This is the forward link; each mitigation references one Risk.
    risks           : Association to Risks;
}
