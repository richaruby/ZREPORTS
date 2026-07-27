@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'view of I_OperationalAcctgDocTaxItem'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_OperationalAcctgDocTaxItem
  as select from I_OperationalAcctgDocTaxItem
{
  key CompanyCode,
  key AccountingDocument,
  key FiscalYear,
  key cast( TaxItem as abap.char( 6 ) ) as TaxItem,
      concat( '000' , TaxItem  )        as line_item,
      TaxCode,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      TaxBaseAmountInCoCodeCrcy,
      CompanyCodeCurrency,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      TaxAmountInCoCodeCrcy,
      TransactionTypeDetermination


}
