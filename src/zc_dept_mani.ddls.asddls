@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection for ZC_DEPT_MANI'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_DEPT_MANI as 
projection on ZI_DEPT_MANI
{
    key Dept,
    DeptName,
    Role,
 
 
    _Employees : redirected to composition child ZC_EMP_MANI   
 }
