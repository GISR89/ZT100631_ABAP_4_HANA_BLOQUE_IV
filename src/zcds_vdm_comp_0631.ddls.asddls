@AbapCatalog.sqlViewName: 'ZCDS_VDM_COM_631'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS - VDM - Composite View'
@Metadata.ignorePropagatedAnnotations: true
@VDM.viewType: #COMPOSITE
@Analytics.dataCategory: #CUBE
define view zcds_vdm_comp_0631 
     as select from zcds_vdm_basic_0631
{
    key Carrid,
    key Connid,
    Countryfr,
    Cityfrom,
    Airpfrom,
    Countryto,
    Cityto,
    Airpto,
    @DefaultAggregation: #SUM
    @Semantics.quantity.unitOfMeasure: 'Distid'   
    Distance,
    @Semantics.unitOfMeasure: true
    Distid
}
