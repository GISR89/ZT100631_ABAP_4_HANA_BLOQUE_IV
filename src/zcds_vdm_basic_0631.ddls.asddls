@AbapCatalog.sqlViewName: 'ZCDS_VDM_0631'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS - VDM - Basic View'
@Metadata.ignorePropagatedAnnotations: true
@VDM.viewType: #BASIC
define view zcds_vdm_basic_0631
  as select from spfli
{
  key carrid    as Carrid,
  key connid    as Connid,
      countryfr as Countryfr,
      cityfrom  as Cityfrom,
      airpfrom  as Airpfrom,
      countryto as Countryto,
      cityto    as Cityto,
      airpto    as Airpto,
      @Semantics.quantity.unitOfMeasure: 'Distid'
      distance  as Distance,
      @Semantics.unitOfMeasure: true
      distid    as Distid

}
