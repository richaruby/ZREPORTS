@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Gst Tax Data Interface View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_GSTTAX_DATA_NEW
  as select from    I_JournalEntry                as JOURNALENTRY
    inner join      ZI_OperationalAcctgDocTaxItem as OperationalAcctgDocTaxItem on  OperationalAcctgDocTaxItem.CompanyCode        = JOURNALENTRY.CompanyCode
                                                                                and OperationalAcctgDocTaxItem.AccountingDocument = JOURNALENTRY.AccountingDocument
                                                                                and OperationalAcctgDocTaxItem.FiscalYear         = JOURNALENTRY.FiscalYear

    left outer join ZI_AccountingDocumentJournal  as AccountingDocumentJournal  on  AccountingDocumentJournal.CompanyCode           = OperationalAcctgDocTaxItem.CompanyCode
                                                                                and AccountingDocumentJournal.AccountingDocument    = OperationalAcctgDocTaxItem.AccountingDocument
                                                                                and AccountingDocumentJournal.FiscalYear            = OperationalAcctgDocTaxItem.FiscalYear
                                                                                and AccountingDocumentJournal.Ledger                = '0L'
                                                                                and AccountingDocumentJournal.ReferenceDocumentItem = OperationalAcctgDocTaxItem.line_item
{

  key JOURNALENTRY.CompanyCode,
  key JOURNALENTRY.FiscalYear,
  key JOURNALENTRY.AccountingDocument,
  key OperationalAcctgDocTaxItem.TaxItem,
      JOURNALENTRY.Branch,
      JOURNALENTRY.AccountingDocumentCreationDate,
      JOURNALENTRY.AccountingDocumentType,
      JOURNALENTRY.PostingDate,

      JOURNALENTRY.AccountingDocumentHeaderText,
      JOURNALENTRY.DocumentReferenceID,

      OperationalAcctgDocTaxItem.TaxCode,

      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      OperationalAcctgDocTaxItem.TaxBaseAmountInCoCodeCrcy,
      OperationalAcctgDocTaxItem.CompanyCodeCurrency,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      OperationalAcctgDocTaxItem.TaxAmountInCoCodeCrcy,
      OperationalAcctgDocTaxItem.TransactionTypeDetermination,

      AccountingDocumentJournal.Material,
      AccountingDocumentJournal.ReferenceDocumentItem,
      AccountingDocumentJournal.Supplier,
      AccountingDocumentJournal.AccountingDocCreatedByUser,
      AccountingDocumentJournal.CreationDate,
      AccountingDocumentJournal.Plant,
      AccountingDocumentJournal.AccountingDocumentType as AccountingDocumentType_a,
      AccountingDocumentJournal.ProfitCenter,
      AccountingDocumentJournal.PurchasingDocument,
      AccountingDocumentJournal.PurchasingDocumentItem,
      AccountingDocumentJournal.ReferenceDocument



}
