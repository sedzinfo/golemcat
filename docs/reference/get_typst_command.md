# Find the typst compiler

Finds the `typst` command line: the `GOLEMCAT_TYPST` environment
variable, then `typst` on the path, then the copy that comes with
'quarto' (`quarto typst`).

## Usage

``` r
get_typst_command()
```

## Value

list with `cmd`, the program, and `args`, the arguments that go before
`compile`; `NULL` when none is found

## Examples

``` r
golemcat:::get_typst_command()
#> $cmd
#> [1] "C:\\Users\\dzach\\AppData\\Local\\MICROS~1\\WinGet\\Packages\\TYPSTT~1.SOU\\TYPST-~1\\typst.exe"
#> 
#> $args
#> character(0)
#> 
```
