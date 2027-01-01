# Changelog

## procedural 0.0.1.9036

- fix: bug in calculating possible combinations as code is built
- added prop: possible choice count

## procedural 0.0.1.9035

- [`construct_code()`](https://andrewallenbruce.github.io/procedural/reference/construct_code.md)
  tidying
- fix(bug): `init_axis()` referred to wrong variable name

## procedural 0.0.1.9034

- `as_code()` -\>
  [`construct_code()`](https://andrewallenbruce.github.io/procedural/reference/construct_code.md)
- `section()` -\> `init_axis()`

## procedural 0.0.1.9033

- testing code construction with internal data
- added `child_()` helper

## procedural 0.0.1.9032

- refactored
  [`definitions()`](https://andrewallenbruce.github.io/procedural/reference/definitions.md),
  [`includes()`](https://andrewallenbruce.github.io/procedural/reference/definitions.md),
  [`explanations()`](https://andrewallenbruce.github.io/procedural/reference/definitions.md)

## procedural 0.0.1.9031

- added `prop_constant()` & `as_code()`
- added final description to finished `Code`

## procedural 0.0.1.9030

- S7 Axis classes + `add_axis()` methods

## procedural 0.0.1.9029

- fix: filtering of rows when a table is created

## procedural 0.0.1.9028

- `add_axis()`

## procedural 0.0.1.9027

- `section()` refactor

## procedural 0.0.1.9026

- bumped `vctrs` & `purrr` dependencies
- S7 class

## procedural 0.0.1.9025

- added missing `deviceAggregation` table from definitions file
- renamed several helpers
- `split_order`

## procedural 0.0.1.9024

- updated `S7` to v1.0.1

## procedural 0.0.1.9023

- `process_tables` (v2)

## procedural 0.0.1.9022

- fix: `tables` file parsed incorrectly

## procedural 0.0.1.9021

- simplified `definition` and `tables` function families
- reprocessed `order` file
- cleaned up `io` code flow

## procedural 0.0.1.9020

- renaming, restructuring, rewriting

## procedural 0.0.1.9019

- refactored
  [`definitions()`](https://andrewallenbruce.github.io/procedural/reference/definitions.md),
  [`explanations()`](https://andrewallenbruce.github.io/procedural/reference/definitions.md),
  [`includes()`](https://andrewallenbruce.github.io/procedural/reference/definitions.md)
- refactoring `io` functions
- added `explanation()`

## procedural 0.0.1.9018

- added `load_parquet()` helper

## procedural 0.0.1.9017

- removed processed xml/txt files in `extdata`

## procedural 0.0.1.9016

- added `conversion_table` dataset

## procedural 0.0.1.9015

- added parquet files

## procedural 0.0.1.9014

- document the processing pipeline
- updated S7 version

## procedural 0.0.1.9013

- added source archive to extdata/

## procedural 0.0.1.9012

- added [`table()`](https://rdrr.io/r/base/table.html)
- added `index()`

## procedural 0.0.1.9011

- [`includes()`](https://andrewallenbruce.github.io/procedural/reference/definitions.md)
  added

## procedural 0.0.1.9010

- io refactoring

## procedural 0.0.1.9009

- added io functionality

## procedural 0.0.1.9008

- internal clean up

## procedural 0.0.1.9007

- removed usage of `pins` package altogether

## procedural 0.0.1.9006

- refactored internal `tables` dataset

## procedural 0.0.1.9005

- refactored `definitions` dataset

## procedural 0.0.1.9004

- hardened `code_range()`

## procedural 0.0.1.9003

- new implementation of `code_range()`

## procedural 0.0.1.9002

- [`definitions()`](https://andrewallenbruce.github.io/procedural/reference/definitions.md)
  now returns full entries by default

## procedural 0.0.1.9001

- internal restructuring

## procedural 0.0.1.9000

- new
  [`definitions()`](https://andrewallenbruce.github.io/procedural/reference/definitions.md)
  implementation
- new version
- onLoad pins
- import standalones
- refactored `pcs()`

## procedural 0.0.1

- Initial commit.
