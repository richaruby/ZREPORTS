@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'GST DOC TYPES AND CONDITIONS'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity ZC_GST_DOC_COND
  as select from ZI_GST_DCO_COND 
{

      @EndUserText.label: 'Sr No'
  key Srno,
      @EndUserText.label: 'Accounting Document Type'
      txt2,
      @EndUserText.label: 'Accounting Document Conditions'
      Ktosl,
      @EndUserText.label: 'Financial Account Type'
      koart,
      @EndUserText.label: 'Report Column Name'
      col


}
