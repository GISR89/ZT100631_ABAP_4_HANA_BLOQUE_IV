@AbapCatalog.sqlViewName: 'ZSCARR_0631'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS - BOPF Airlines'
@Metadata.ignorePropagatedAnnotations: true

@ObjectModel: {
 transactionalProcessingEnabled: true,
 usageType.dataClass: #TRANSACTIONAL,
 modelCategory: #BUSINESS_OBJECT,
 compositionRoot: true,
 createEnabled: true,
 updateEnabled: true,
 deleteEnabled: true,
 writeActivePersistence: 'zscarr_t100631',
 semanticKey: [ 'Bopfkey' ]
 }
define view zcds_scarr_0631
  as select from zscarr_t100631
{
      @ObjectModel.readOnly: true
  key bopfkey  as Bopfkey,
      carrid   as Carrid,
      carrname as Carrname,
      currcode as Currcode,
      url      as Url
}
