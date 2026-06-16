@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view for ZI_EMP_MANI'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_EMP_MANI as projection on ZI_EMP_MANI
{
    key EmpId,
    key DeptId,
    EmpfirstName,
    EmplastName,
    /* Associations */
    
     _Department : redirected to parent ZC_DEPT_MANI
}
