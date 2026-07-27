@AbapCatalog.sqlViewName: 'ZTEST_JOIN_CHEC'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #CHECK
@Metadata.allowExtensions: true
@EndUserText.label: 'GST Purchase Journal Entry Overview'
@Metadata.ignorePropagatedAnnotations: true

@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED }
define view ZTEST_JOIN_CHECK
  as select from    I_JournalEntryItem as JI
    left outer join ZC_GST_DOC_COND    as COND on  JI.TransactionTypeDetermination = COND.Ktosl
                                               and JI.FinancialAccountType         = COND.koart
{
  JI.TransactionTypeDetermination,
  JI.FinancialAccountType,
  COND.Ktosl,
  COND.koart,
  COND.col,
  JI.AmountInCompanyCodeCurrency
}
