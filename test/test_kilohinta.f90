program test_kilohinta
  use kilohinta, only: dp, price_per_kilo, try_price_per_kilo, is_cheaper, &
      kilohinta_ok, kilohinta_negative_price, kilohinta_nonpositive_grams
  implicit none
  real(dp) :: value
  integer :: stat, failures

  failures = 0

  call check(abs(price_per_kilo(6.00_dp, 500.0_dp) - 12.00_dp) < 1.0e-9_dp, &
      "6.00 EUR / 500 g = 12.00 EUR/kg")
  call check(abs(price_per_kilo(5.49_dp, 450.0_dp) - 12.20_dp) < 1.0e-9_dp, &
      "5.49 EUR / 450 g = 12.20 EUR/kg")
  call check(abs(price_per_kilo(0.0_dp, 500.0_dp)) < 1.0e-9_dp, &
      "free pack is 0 EUR/kg")
  call check(price_per_kilo(-1.0_dp, 500.0_dp) < 0.0_dp, &
      "negative price rejected")
  call check(price_per_kilo(5.0_dp, 0.0_dp) < 0.0_dp, &
      "zero grams rejected")

  call try_price_per_kilo(5.49_dp, 450.0_dp, value, stat)
  call check(stat == kilohinta_ok .and. abs(value - 12.20_dp) < 1.0e-9_dp, &
      "try_price_per_kilo success")
  call try_price_per_kilo(-1.0_dp, 450.0_dp, value, stat)
  call check(stat == kilohinta_negative_price, "negative price status code")
  call try_price_per_kilo(5.49_dp, 0.0_dp, value, stat)
  call check(stat == kilohinta_nonpositive_grams, "zero grams status code")

  call check(is_cheaper(6.00_dp, 500.0_dp, 5.49_dp, 450.0_dp), &
      "500 g bag beats 450 g bag per kilo")
  call check(.not. is_cheaper(5.49_dp, 450.0_dp, 6.00_dp, 500.0_dp), &
      "450 g bag does not beat 500 g bag per kilo")
  call check(.not. is_cheaper(-1.0_dp, 500.0_dp, 5.49_dp, 450.0_dp), &
      "invalid offer is never cheaper")

  if (failures > 0) error stop 1
  print *, "test_kilohinta: all tests passed"

contains

  subroutine check(condition, label)
    logical, intent(in) :: condition
    character(len=*), intent(in) :: label
    if (condition) then
      print *, "ok - ", label
    else
      failures = failures + 1
      print *, "FAIL - ", label
    end if
  end subroutine check

end program test_kilohinta
