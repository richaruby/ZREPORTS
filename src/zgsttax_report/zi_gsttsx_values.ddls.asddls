@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'TAX Values'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_GSTTSX_VALUES
  as select from ZC_GSTTAX_DATA_COPY
{
  AccountingDocument,
  CompanyCode,
  FiscalYear,
  CompanyCodeCurrency,
  @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
  sum( VendorAmount )          as VendorAmount,
  @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
  sum( IGSTTaxAmt )            as IGSTTaxAmt,
  @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
  sum( SGSTTaxAmt )            as SGSTTaxAmt,
  @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
  sum( CGSTTaxAmt )            as CGSTTaxAmt,
  @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
  sum( FreightAmt )            as FreightAmt,
  @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
  sum( Inventory_PurchaseAmt ) as Inventory_PurchaseAmt,
  @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
  sum( RoundoffAmt )           as RoundoffAmt,
  @Semantics.amount.currencyCode: 'CompanyCodeCurrency'  
  sum( CustomAmt ) as CustomAmt

}
group by
  AccountingDocument,
  CompanyCode,
  FiscalYear,
  CompanyCodeCurrency
//  VendorAmount
