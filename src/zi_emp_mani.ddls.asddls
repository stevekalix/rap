@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'View Entity for ZI_EMP_MANI'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_EMP_MANI as 
select from zemp_mani
 association to parent ZI_DEPT_MANI as _Department
    on $projection.DeptId = _Department.Dept
    
    
    
{
    key emp_id as EmpId,
    key dept_id as DeptId,
    empfirst_name as EmpfirstName,
    emplast_name as EmplastName,
    
    _Department
}
