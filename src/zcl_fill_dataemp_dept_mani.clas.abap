CLASS zcl_fill_dataemp_dept_mani DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_oo_adt_classrun.


  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_fill_dataemp_dept_mani IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.

  DATA : IT_EMP TYPE TABLE  OF zemp_mani,
         IT_DEPT TYPE TABLE OF zdept_mani.

*DELETE FROM zemp_mani.
*DELETE FROM zdept_mani.
*COMMIT WORK.

   IT_DEPT = VALUE #(
    ( dept = 'D001' dept_name = 'Human Resources' role = 'HR Manager' )
    ( dept = 'D002' dept_name = 'Finance'  role = 'Finance Manager' )
    ( dept = 'D003' dept_name = 'IT'  role = 'IT Manager' )
    ).

    INSERT  ZDEPT_MANI FROM TABLE @IT_DEPT.



  IT_Emp =  VALUE #(
    ( emp_id = 'E001' dept_id = 'D001' empfirst_name = 'John Doe' emplast_name = 'Smith' )
    ( emp_id = 'E002' dept_id = 'D002' empfirst_name = 'Jane Doe' emplast_name = 'Johnson' )
    ( emp_id = 'E003' dept_id = 'D001' empfirst_name = 'Michael' emplast_name = 'Brown' )
    ( emp_id = 'E004' dept_id = 'D003' empfirst_name = 'Emily' emplast_name = 'Davis' )
    ( emp_id = 'E005' dept_id = 'D002' empfirst_name = 'William' emplast_name = 'Miller' )
    ( emp_id = 'E006' dept_id = 'D001' empfirst_name = 'Olivia' emplast_name = 'Wilson' )
  ).
  INSERT zemp_mani FROM TABLE @it_emp.

  OUT->WRITE( |SUCCESSFULLY VALUE INSERTED | ).



  ENDMETHOD.

ENDCLASS.
