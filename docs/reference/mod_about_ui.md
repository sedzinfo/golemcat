# Build the About tab

Builds a static page: what the app does, how the questionnaire was
calibrated, the acknowledgments and references, and the license of the
package.

## Usage

``` r
mod_about_ui(id)
```

## Arguments

- id:

  module namespace id, a string

## Value

`tagList` of Shiny UI elements

## Details

The page has no inputs, so it has no module server.

## Examples

``` r
shiny::fluidPage(golemcat:::mod_about_ui(id = "about"))
#> <div class="container-fluid">
#>   <div id="about-page" class="container py-4" style="max-width: 860px;">
#>     <h2>About</h2>
#>     <p>
#>       <strong>golemcat</strong>
#>        is a computerized adaptive test (CAT) of the Big Five personality
#>        traits. Instead of giving everyone the same 50 statements, it picks after each answer the
#>        statement that tells the most about the person, and moves on from a trait as soon as its
#>        score is precise enough. At the end it shows a profile of the five traits, which can be
#>        downloaded as a PDF report.
#>     </p>
#>     <p>
#>       To see what happens behind the test, the estimate and its standard error after every
#>        answer, under the rating scale model and five other IRT models, open the 
#>       <strong>CAT</strong>
#>        tab of <a href="https://sedzinfo-golemirt.share.connect.posit.cloud/" target="_blank" rel="noopener">golemirt</a>, an app for learning item response theory.
#>     </p>
#>     <h3 class="mt-4">How it works</h3>
#>     <p>
#>       Each trait is scored with the rating scale model (Andrich, 1978). After every answer the
#>        score is estimated by expected a posteriori (EAP) estimation, the next statement is the one
#>        with the most Fisher information at that estimate, and a trait stops when its standard
#>        error falls below the chosen threshold or its statements run out. The engine gives the
#>        same results as the catR package, and the scores the same as mirt's EAP scores.
#>     </p>
#>     <h3 class="mt-4">Acknowledgments</h3>
#>     <p>
#>       The 50 statements are the Big-Five Factor Markers of the <a href="https://ipip.ori.org/" target="_blank" rel="noopener">International Personality Item Pool</a> (IPIP; Goldberg, 1992), which are in the public domain. Thanks to Lewis R. Goldberg and
#>        the IPIP for making them free for everyone to use.
#>     </p>
#>     <p>
#>       The statements were calibrated on the answers of about 20,000 people to the Big Five test
#>        of the <a href="https://openpsychometrics.org/" target="_blank" rel="noopener">Open-Source Psychometrics Project</a>, which publishes its anonymous data for research and teaching. The comparison group of
#>        the results is that sample: people who took the test online, not a representative sample
#>        of any population.
#>     </p>
#>     <p>
#>       The models were fitted with <a href="https://cran.r-project.org/package=mirt" target="_blank" rel="noopener">mirt</a> (Chalmers, 2012), and the adaptive engine follows <a href="https://cran.r-project.org/package=catR" target="_blank" rel="noopener">catR</a> (Magis &amp; Barrada, 2017). The app
#>        is built with <a href="https://shiny.posit.co/" target="_blank" rel="noopener">Shiny</a>, <a href="https://thinkr-open.github.io/golem/" target="_blank" rel="noopener">golem</a> and <a href="https://rstudio.github.io/bslib/" target="_blank" rel="noopener">bslib</a>. Thanks to their authors and to the R community.
#>     </p>
#>     <h3 class="mt-4">References</h3>
#>     <ul>
#>       <li>Andrich, D. (1978). A rating formulation for ordered response categories. Psychometrika, 43(4), 561-573.</li>
#>       <li>Chalmers, R. P. (2012). mirt: A multidimensional item response theory package for the R environment. Journal of Statistical Software, 48(6), 1-29.</li>
#>       <li>Goldberg, L. R. (1992). The development of markers for the Big-Five factor structure. Psychological Assessment, 4(1), 26-42.</li>
#>       <li>Magis, D., &amp; Barrada, J. R. (2017). Computerized adaptive testing with R: Recent updates of the package catR. Journal of Statistical Software, Code Snippets, 76(1), 1-19.</li>
#>       <li>van der Linden, W. J., &amp; Glas, C. A. W. (Eds.) (2010). Elements of Adaptive Testing. Springer.</li>
#>     </ul>
#>     <h3 class="mt-4">License</h3>
#>     <p>
#>       golemcat is free software under the <a href="https://www.gnu.org/licenses/gpl-3.0.html" target="_blank" rel="noopener">GNU General Public License v3</a>.
#>        It is a teaching and research tool, not a clinical or diagnostic instrument.
#>     </p>
#>     <p class="text-body-secondary">Author and maintainer: Dimitrios Zacharatos.</p>
#>   </div>
#> </div>
```
