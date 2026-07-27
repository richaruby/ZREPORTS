@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'View of I_AccountingDocumentJournal'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_AccountingDocumentJournal
  as select from I_AccountingDocumentJournal ( P_Language : 'E' )
{

  key CompanyCode,
  key AccountingDocument,
  key FiscalYear,
  key Ledger,
      Material,
      Supplier,
      AccountingDocCreatedByUser,
      CreationDate,
      Plant,
      AccountingDocumentType,
      ProfitCenter,
      PurchasingDocument,
      PurchasingDocumentItem,
      ReferenceDocument,
      cast( ReferenceDocumentItem as abap.char( 6 ) ) as ReferenceDocumentItem

}
