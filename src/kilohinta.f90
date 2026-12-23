!> Kilohinta: price per kilo (EUR/kg) for grocery and coffee offers.
!>
!> Shelf prices hide the real comparison when pack sizes differ: a 450 g
!> coffee bag at 5.49 EUR costs 12.20 EUR/kg, while a 500 g bag at
!> 6.00 EUR costs 12.00 EUR/kg, so the dearer-looking bag is cheaper.
module kilohinta
  implicit none
  private

  integer, parameter, public :: dp = selected_real_kind(15, 307)

  !> Status codes returned by try_price_per_kilo.
  integer, parameter, public :: kilohinta_ok = 0
  integer, parameter, public :: kilohinta_negative_price = 1
  integer, parameter, public :: kilohinta_nonpositive_grams = 2

  public :: price_per_kilo, try_price_per_kilo, is_cheaper

contains

  !> Price per kilo in EUR/kg: price * 1000 / grams.
  !> Returns -1 for invalid input (negative price or non-positive grams);
  !> use try_price_per_kilo when the reason for rejection matters.
  pure real(dp) function price_per_kilo(price, grams) result(value)
    real(dp), intent(in) :: price  !! Pack price in EUR (>= 0)
    real(dp), intent(in) :: grams  !! Pack weight in grams (> 0)
    if (price < 0.0_dp .or. grams <= 0.0_dp) then
      value = -1.0_dp
    else
      value = price * 1000.0_dp / grams
    end if
  end function price_per_kilo

  !> Validating variant: stat is kilohinta_ok on success, otherwise a
  !> kilohinta_* error code and value is set to 0.
  pure subroutine try_price_per_kilo(price, grams, value, stat)
    real(dp), intent(in) :: price
    real(dp), intent(in) :: grams
    real(dp), intent(out) :: value
    integer, intent(out) :: stat
    if (price < 0.0_dp) then
      value = 0.0_dp
      stat = kilohinta_negative_price
    else if (grams <= 0.0_dp) then
      value = 0.0_dp
      stat = kilohinta_nonpositive_grams
    else
      value = price * 1000.0_dp / grams
      stat = kilohinta_ok
    end if
  end subroutine try_price_per_kilo

  !> True when offer A is strictly cheaper per kilo than offer B.
  !> Returns .false. if either offer is invalid.
  pure logical function is_cheaper(price_a, grams_a, price_b, grams_b) &
      result(cheaper)
    real(dp), intent(in) :: price_a, grams_a, price_b, grams_b
    real(dp) :: kilo_a, kilo_b
    kilo_a = price_per_kilo(price_a, grams_a)
    kilo_b = price_per_kilo(price_b, grams_b)
    if (kilo_a < 0.0_dp .or. kilo_b < 0.0_dp) then
      cheaper = .false.
    else
      cheaper = kilo_a < kilo_b
    end if
  end function is_cheaper

end module kilohinta
