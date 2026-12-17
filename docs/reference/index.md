# Package index

## App

- [`run_app()`](https://sedzinfo.github.io/golemcat/reference/run_app.md)
  : Run the app

## Questionnaire

The IPIP-50 item bank and answer options, and reading and checking item
banks fitted with mirt

- [`get_ipip50()`](https://sedzinfo.github.io/golemcat/reference/get_ipip50.md)
  : Get the IPIP-50 Big Five questionnaire
- [`read_item_bank()`](https://sedzinfo.github.io/golemcat/reference/read_item_bank.md)
  : Read an item bank
- [`read_likert()`](https://sedzinfo.github.io/golemcat/reference/read_likert.md)
  : Read the answer options
- [`validate_item_bank_against_mirt()`](https://sedzinfo.github.io/golemcat/reference/validate_item_bank_against_mirt.md)
  : Check an item bank against its mirt model

## Adaptive test

The CAT session: start, next item, answer, results

- [`cat_start()`](https://sedzinfo.github.io/golemcat/reference/cat_start.md)
  : Start an adaptive test
- [`cat_item()`](https://sedzinfo.github.io/golemcat/reference/cat_item.md)
  : Get the item to show now
- [`cat_answer()`](https://sedzinfo.github.io/golemcat/reference/cat_answer.md)
  : Answer the current item
- [`cat_results()`](https://sedzinfo.github.io/golemcat/reference/cat_results.md)
  : Compute the results of a CAT session

## Report

The PDF report of the profile, made with typst

- [`report_pdf()`](https://sedzinfo.github.io/golemcat/reference/report_pdf.md)
  : Write the PDF report of a test

## Rating scale model engine

Response probabilities, information, item selection, likelihood and EAP,
the same as catR

- [`compute_pi_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_pi_rsm.md)
  : Compute category probabilities of the rating scale model
- [`compute_ii_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_ii_rsm.md)
  : Compute item information of the rating scale model
- [`compute_next_item_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_next_item_rsm.md)
  : Choose the next item by maximum Fisher information
- [`compute_likelihood_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_likelihood_rsm.md)
  : Compute the likelihood of a response pattern
- [`compute_eap_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_eap_rsm.md)
  : Compute the EAP ability estimate
- [`compute_eap_se_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_eap_se_rsm.md)
  : Compute the standard error of the EAP estimate
- [`compute_normal_density()`](https://sedzinfo.github.io/golemcat/reference/compute_normal_density.md)
  : Compute the normal density
- [`integrate_cat()`](https://sedzinfo.github.io/golemcat/reference/integrate_cat.md)
  : Integrate by the trapezoidal rule

## UI

Internal functions not meant to run independently

## Server

Internal functions not meant to run independently
