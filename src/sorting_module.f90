!> \file sorting_module.f90
!> \brief Core module providing iterative Quicksort capabilities.
!> \details This module implements a non-recursive, allocation-free Quicksort
!> algorithm compatible with embedded system constraints.

MODULE sorting_module
  IMPLICIT NONE
  PRIVATE

  !> Public interface for the sorting algorithm
  PUBLIC :: quicksort

  !> \interface quicksort
  !> \brief Generic interface handling both Integer and Real types.
  INTERFACE quicksort
     MODULE PROCEDURE sort_integers
     MODULE PROCEDURE sort_reals
  END INTERFACE quicksort

CONTAINS

  !> \brief Sorts an INTEGER array using an iterative stack-based approach.
  !> \param[in,out] array The data array to be sorted.
  !> \param[in,out] work_stack Auxiliary memory for stack operations (Size >= 2*N).
  PURE SUBROUTINE sort_integers(array, work_stack)
    INTEGER, INTENT(INOUT) :: array(:)
    INTEGER, INTENT(INOUT) :: work_stack(:)

    INTEGER :: n, sp, low, high, pivot_index

    n = SIZE(array)
    IF (n < 2) RETURN

    ! Initialize Stack Pointer (sp)
    sp = 0
    CALL push_pair(work_stack, sp, 1, n)

    ! Main Iterative Loop
    DO WHILE (sp > 0)
       CALL pop_pair(work_stack, sp, low, high)
       
       ! Partition the subarray
       CALL partition_int(array, low, high, pivot_index)

       ! Push right side if needed
       IF (pivot_index + 1 < high) THEN
          CALL push_pair(work_stack, sp, pivot_index + 1, high)
       END IF

       ! Push left side if needed
       IF (pivot_index - 1 > low) THEN
          CALL push_pair(work_stack, sp, low, pivot_index - 1)
       END IF
    END DO
  END SUBROUTINE sort_integers

  !> \brief Sorts a REAL array using an iterative stack-based approach.
  !> \param[in,out] array The data array to be sorted.
  !> \param[in,out] work_stack Auxiliary memory for stack operations.
  PURE SUBROUTINE sort_reals(array, work_stack)
    REAL, INTENT(INOUT) :: array(:)
    INTEGER, INTENT(INOUT) :: work_stack(:)

    INTEGER :: n, sp, low, high, pivot_index

    n = SIZE(array)
    IF (n < 2) RETURN

    sp = 0
    CALL push_pair(work_stack, sp, 1, n)

    DO WHILE (sp > 0)
       CALL pop_pair(work_stack, sp, low, high)
       
       CALL partition_real(array, low, high, pivot_index)

       IF (pivot_index + 1 < high) THEN
          CALL push_pair(work_stack, sp, pivot_index + 1, high)
       END IF

       IF (pivot_index - 1 > low) THEN
          CALL push_pair(work_stack, sp, low, pivot_index - 1)
       END IF
    END DO
  END SUBROUTINE sort_reals

  ! ---------------------------------------------------------
  ! INTERNAL HELPER PROCEDURES
  ! ---------------------------------------------------------

  !> \brief Lomuto partition scheme for Integers.
  PURE SUBROUTINE partition_int(arr, low, high, p_idx)
    INTEGER, INTENT(INOUT) :: arr(:)
    INTEGER, INTENT(IN)    :: low, high
    INTEGER, INTENT(OUT)   :: p_idx

    INTEGER :: pivot_val, i, j
    
    pivot_val = arr(high)
    i = low - 1

    DO j = low, high - 1
       IF (arr(j) <= pivot_val) THEN
          i = i + 1
          CALL swap_int(arr(i), arr(j))
       END IF
    END DO
    
    CALL swap_int(arr(i + 1), arr(high))
    p_idx = i + 1
  END SUBROUTINE partition_int

  !> \brief Lomuto partition scheme for Reals.
  PURE SUBROUTINE partition_real(arr, low, high, p_idx)
    REAL, INTENT(INOUT) :: arr(:)
    INTEGER, INTENT(IN) :: low, high
    INTEGER, INTENT(OUT) :: p_idx

    REAL :: pivot_val
    INTEGER :: i, j
    
    pivot_val = arr(high)
    i = low - 1

    DO j = low, high - 1
       IF (arr(j) <= pivot_val) THEN
          i = i + 1
          CALL swap_real(arr(i), arr(j))
       END IF
    END DO
    
    CALL swap_real(arr(i + 1), arr(high))
    p_idx = i + 1
  END SUBROUTINE partition_real

  !> \brief Helper to push range [lo, hi] onto the stack.
  PURE SUBROUTINE push_pair(stack, sp, lo, hi)
    INTEGER, INTENT(INOUT) :: stack(:)
    INTEGER, INTENT(INOUT) :: sp
    INTEGER, INTENT(IN)    :: lo, hi

    ! Bounds check to prevent buffer overflow
    IF (sp + 2 <= SIZE(stack)) THEN
       sp = sp + 1
       stack(sp) = lo
       sp = sp + 1
       stack(sp) = hi
    END IF
  END SUBROUTINE push_pair

  !> \brief Helper to pop range [lo, hi] from the stack.
  PURE SUBROUTINE pop_pair(stack, sp, lo, hi)
    INTEGER, INTENT(IN)    :: stack(:)
    INTEGER, INTENT(INOUT) :: sp
    INTEGER, INTENT(OUT)   :: lo, hi

    hi = stack(sp)
    sp = sp - 1
    lo = stack(sp)
    sp = sp - 1
  END SUBROUTINE pop_pair

  !> \brief Elemental swap for Integers.
  PURE SUBROUTINE swap_int(a, b)
    INTEGER, INTENT(INOUT) :: a, b
    INTEGER :: temp
    temp = a; a = b; b = temp
  END SUBROUTINE swap_int

  !> \brief Elemental swap for Reals.
  PURE SUBROUTINE swap_real(a, b)
    REAL, INTENT(INOUT) :: a, b
    REAL :: temp
    temp = a; a = b; b = temp
  END SUBROUTINE swap_real

END MODULE sorting_module