@AbapCatalog.sqlViewName: 'ZSCARR_CON_0631'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS - BOPF Airlines - Consumption view'
@Metadata.ignorePropagatedAnnotations: true

@ObjectModel: {
transactionalProcessingDelegated: true,
compositionRoot: true,
createEnabled: true,
updateEnabled: true,
deleteEnabled: true,
semanticKey: [ 'Bopfkey' ]
}
@OData.publish: true
define view zcds_scarr_cons_0631
  as select from zcds_scarr_0631
{
  key Bopfkey,
      Carrid,
      Carrname,
      Currcode,
      Url
}
