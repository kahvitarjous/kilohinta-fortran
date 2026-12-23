# kilohinta (Fortran)

Price-per-kilo (kilohinta) calculations in Fortran, packaged for
[fpm](https://fpm.fortran-lang.org/). Compare grocery and coffee offers by
EUR/kg instead of pack price, so a 450 g bag and a 500 g bag can be ranked
fairly: `eur_per_kg = price * 1000 / grams`.

Version 1.0.0, MIT licensed.

## Use

Add it as an fpm dependency, then:

```fortran
use kilohinta, only: dp, price_per_kilo, try_price_per_kilo, is_cheaper

real(dp) :: kilo
kilo = price_per_kilo(5.49_dp, 450.0_dp)   ! 12.20 EUR/kg
kilo = price_per_kilo(6.00_dp, 500.0_dp)   ! 12.00 EUR/kg, cheaper per kilo
```

`price_per_kilo` returns -1 for invalid input (negative price or
non-positive grams). `try_price_per_kilo(price, grams, value, stat)`
reports the reason via the `kilohinta_ok`, `kilohinta_negative_price` and
`kilohinta_nonpositive_grams` status codes. `is_cheaper(a_price, a_grams,
b_price, b_grams)` compares two offers directly.

## Tests

```sh
fpm test
```

For live Finnish coffee offers compared by kilohinta, see the [Kahvi Tarjous kilohintalaskuri](https://kahvitarjous.com/kahvin-kilohinta/).
