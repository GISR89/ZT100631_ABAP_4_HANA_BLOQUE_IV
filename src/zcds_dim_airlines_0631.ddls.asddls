@AbapCatalog.sqlViewName: 'ZCDS_DIM_AIR_631'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS - Analytics - Dimension'
@Metadata.ignorePropagatedAnnotations: true
@Analytics.dataCategory: #DIMENSION
define view zcds_dim_airlines_0631
  as select from scarr
{
      @ObjectModel.text.element: [ 'AirlineName' ]
  key carrid   as Airline,
      @Semantics.text: true
      carrname as Airlinename,
      @Semantics.currencyCode: true
      currcode as Curruency
}
