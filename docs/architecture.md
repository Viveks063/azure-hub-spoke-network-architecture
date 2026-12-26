# Architecture
Hub 10.100.0.0/16, NVA 10.100.0.4; Dev 10.120.0.0/16; Prod 10.110.0.0/16. Four directional peerings; no direct spoke peering. Symmetric UDRs via NVA. Private DNS api.prod.enterprise.internal resolves to 10.110.0.4. DNS and HTTP verified; both effective UDRs active.
