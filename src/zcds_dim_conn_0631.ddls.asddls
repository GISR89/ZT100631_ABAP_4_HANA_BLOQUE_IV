@AbapCatalog.sqlViewName: 'ZCDS_DIM_CON_631'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS - Analytics - Dimension'
@Metadata.ignorePropagatedAnnotations: true
@Analytics.dataCategory: #DIMENSION
@ObjectModel.representativeKey: 'FlightConnection'
define view zcds_dim_conn_0631
  as select from spfli
  association [0..1] to zcds_dim_airlines_0631 as _Airline on $projection.Airline = _Airline.Airline
{
      @ObjectModel.foreignKey.association: '_Airline'
  key carrid                                 as Airline,
      @ObjectModel.text.element: [ 'Destination' ]
  key connid                                 as FlightConnection,
      concat(cityfrom, concat( ' - ', cityto)) as Destination,
      _Airline

}
