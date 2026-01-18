!> \file run_tests.f90
!> \brief Validation suite for the sorting module.
PROGRAM run_tests
  USE sorting_module
  IMPLICIT NONE

  INTEGER :: tests_run = 0
  INTEGER :: tests_passed = 0
  INTEGER :: tests_failed = 0

  PRINT *, "****************************************************************"
  PRINT *, "             ITERATIVE QUICKSORT: VERIFICATION LOG"
  PRINT *, "****************************************************************"

  CALL exec_case_random_int(tests_run, tests_passed, tests_failed)
  CALL exec_case_sorted_real(tests_run, tests_passed, tests_failed)
  CALL exec_case_reverse_int(tests_run, tests_passed, tests_failed)
  CALL exec_case_duplicates(tests_run, tests_passed, tests_failed)
  CALL exec_case_single(tests_run, tests_passed, tests_failed)
  CALL exec_case_empty(tests_run, tests_passed, tests_failed)

  CALL print_final_summary(tests_run, tests_passed, tests_failed)

CONTAINS

  SUBROUTINE exec_case_random_int(total, pass, fail)
    INTEGER, INTENT(INOUT) :: total, pass, fail
    INTEGER, ALLOCATABLE :: data(:), stack(:)
    INTEGER, PARAMETER :: N = 10
    
    total = total + 1
    ALLOCATE(data(N), stack(2*N))
    CALL generate_random_data(data)
    
    CALL print_case_header("1. Random Integer Array")
    PRINT *, "   [In] :", data
    CALL quicksort(data, stack)
    PRINT *, "   [Out]:", data
    
    CALL assert_sorted_int(data, pass, fail)
    DEALLOCATE(data, stack)
  END SUBROUTINE exec_case_random_int

  SUBROUTINE exec_case_sorted_real(total, pass, fail)
    INTEGER, INTENT(INOUT) :: total, pass, fail
    REAL, ALLOCATABLE :: data(:)
    INTEGER, ALLOCATABLE :: stack(:)
    
    total = total + 1
    ALLOCATE(data(5), stack(10))
    data = [1.1, 2.2, 3.3, 4.4, 5.5]
    
    CALL print_case_header("2. Pre-sorted Real Array")
    PRINT *, "   [In] :", data
    CALL quicksort(data, stack)
    PRINT *, "   [Out]:", data
    
    CALL assert_sorted_real(data, pass, fail)
    DEALLOCATE(data, stack)
  END SUBROUTINE exec_case_sorted_real

  SUBROUTINE exec_case_reverse_int(total, pass, fail)
    INTEGER, INTENT(INOUT) :: total, pass, fail
    INTEGER, ALLOCATABLE :: data(:), stack(:)
    
    total = total + 1
    ALLOCATE(data(5), stack(10))
    data = [50, 40, 30, 20, 10]
    
    CALL print_case_header("3. Reverse Sorted Integers")
    PRINT *, "   [In] :", data
    CALL quicksort(data, stack)
    PRINT *, "   [Out]:", data
    
    CALL assert_sorted_int(data, pass, fail)
    DEALLOCATE(data, stack)
  END SUBROUTINE exec_case_reverse_int

  SUBROUTINE exec_case_duplicates(total, pass, fail)
    INTEGER, INTENT(INOUT) :: total, pass, fail
    INTEGER, ALLOCATABLE :: data(:), stack(:)
    
    total = total + 1
    ALLOCATE(data(8), stack(16))
    data = [4, 2, 4, 2, 9, 1, 9, 1]
    
    CALL print_case_header("4. Array with Duplicates")
    PRINT *, "   [In] :", data
    CALL quicksort(data, stack)
    PRINT *, "   [Out]:", data
    
    CALL assert_sorted_int(data, pass, fail)
    DEALLOCATE(data, stack)
  END SUBROUTINE exec_case_duplicates

  SUBROUTINE exec_case_single(total, pass, fail)
    INTEGER, INTENT(INOUT) :: total, pass, fail
    INTEGER, ALLOCATABLE :: data(:), stack(:)
    
    total = total + 1
    ALLOCATE(data(1), stack(2))
    data = [999]
    
    CALL print_case_header("5. Single Element")
    PRINT *, "   [In] :", data
    CALL quicksort(data, stack)
    PRINT *, "   [Out]:", data
    
    CALL assert_sorted_int(data, pass, fail)
    DEALLOCATE(data, stack)
  END SUBROUTINE exec_case_single

  SUBROUTINE exec_case_empty(total, pass, fail)
    INTEGER, INTENT(INOUT) :: total, pass, fail
    INTEGER, ALLOCATABLE :: data(:), stack(:)
    
    total = total + 1
    ALLOCATE(data(0), stack(0))
    
    CALL print_case_header("6. Empty Array")
    PRINT *, "   [In] : (empty)"
    CALL quicksort(data, stack)
    PRINT *, "   [Out]: (empty)"
    
    CALL assert_sorted_int(data, pass, fail)
    DEALLOCATE(data, stack)
  END SUBROUTINE exec_case_empty

  SUBROUTINE print_case_header(title)
    CHARACTER(LEN=*), INTENT(IN) :: title
    PRINT *, "----------------------------------------------------------------"
    PRINT *, title
  END SUBROUTINE print_case_header

  SUBROUTINE generate_random_data(arr)
    INTEGER, INTENT(OUT) :: arr(:)
    REAL :: r(SIZE(arr))
    CALL RANDOM_NUMBER(r)
    arr = INT(r * 100)
  END SUBROUTINE generate_random_data

  SUBROUTINE assert_sorted_int(arr, pass, fail)
    INTEGER, INTENT(IN) :: arr(:)
    INTEGER, INTENT(INOUT) :: pass, fail
    INTEGER :: i
    LOGICAL :: sorted
    
    sorted = .TRUE.
    IF (SIZE(arr) > 1) THEN
       DO i = 1, SIZE(arr) - 1
          IF (arr(i) > arr(i+1)) sorted = .FALSE.
       END DO
    END IF
    
    IF (sorted) THEN
       PRINT *, "   >>> STATUS: PASS"
       pass = pass + 1
    ELSE
       PRINT *, "   >>> STATUS: FAIL"
       fail = fail + 1
    END IF
  END SUBROUTINE assert_sorted_int

  SUBROUTINE assert_sorted_real(arr, pass, fail)
    REAL, INTENT(IN) :: arr(:)
    INTEGER, INTENT(INOUT) :: pass, fail
    INTEGER :: i
    LOGICAL :: sorted
    
    sorted = .TRUE.
    IF (SIZE(arr) > 1) THEN
       DO i = 1, SIZE(arr) - 1
          IF (arr(i) > arr(i+1)) sorted = .FALSE.
       END DO
    END IF
    
    IF (sorted) THEN
       PRINT *, "   >>> STATUS: PASS"
       pass = pass + 1
    ELSE
       PRINT *, "   >>> STATUS: FAIL"
       fail = fail + 1
    END IF
  END SUBROUTINE assert_sorted_real

  SUBROUTINE print_final_summary(total, pass, fail)
    INTEGER, INTENT(IN) :: total, pass, fail
    PRINT *, "================================================================"
    PRINT *, "TEST SUMMARY"
    PRINT *, "================================================================"
    PRINT '(A, T40, I5)', "  Total Cases:", total
    PRINT '(A, T40, I5)', "  Passed:     ", pass
    PRINT '(A, T40, I5)', "  Failed:     ", fail
    PRINT *, "----------------------------------------------------------------"
    IF (fail == 0) THEN
       PRINT *, "  RESULT: SUCCESS"
    ELSE
       PRINT *, "  RESULT: FAILURE"
    END IF
    PRINT *, "================================================================"
  END SUBROUTINE print_final_summary

END PROGRAM run_tests