@Metadata.ignorePropagatedAnnotations: true
@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Gst Tax Data Cons. View'
@Metadata.allowExtensions: true

@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity ZC_GSTTAX_DATA_NEW
  as select from ZI_GSTTAX_DATA_NEW

{

  key CompanyCode,
  key FiscalYear,
  key AccountingDocument,
  key TaxItem,
      Branch,
      AccountingDocumentCreationDate,
      AccountingDocumentType,
      PostingDate,
      AccountingDocumentHeaderText,
      DocumentReferenceID,
      TaxCode,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      TaxBaseAmountInCoCodeCrcy,
      CompanyCodeCurrency,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      TaxAmountInCoCodeCrcy,
      TransactionTypeDetermination,
      Material,
      ReferenceDocumentItem,
      Supplier,
      AccountingDocCreatedByUser,
      CreationDate,
      Plant,
      AccountingDocumentType_a,
      ProfitCenter,
      PurchasingDocument,
      PurchasingDocumentItem,
      ReferenceDocument

}
