@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Productos - Virtual Elements'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@OData.publish: true
define view entity zc_products_t100631
  as select from snwd_pd
{
  key node_key                 as NodeKey,
      product_id               as ProductId,
      type_code                as TypeCode,
      category                 as Category,
      supplier_guid            as SupplierGuid,
      tax_tarif_code           as TaxTarifCode,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      price                    as Price,
      @ObjectModel: {
      readOnly: true,
      virtualElement: true,
      virtualElementCalculatedBy: 'ABAP:ZCL_DISCOUNT_EXIT_0631'
      }
      @EndUserText.label: 'Price With Discount'
      cast('' as abap.char(4)) as Discount,
      currency_code            as CurrencyCode

}
