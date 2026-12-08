FROM rocker/tidyverse:4.6.2 as base

RUN mkdir /home/rstudio/project
WORKDIR /home/rstudio/project

RUN mkdir -p renv
COPY renv.lock renv.lock
COPY .Rprofile .Rprofile
COPY renv/activate.R renv/activate.R
COPY renv/settings.json renv/settings.json

RUN mkdir renv/.cache
ENV RENV_PATHS_CACHE=renv/.RENV_PATHS_CACHE

RUN Rscript -e "renv::restore(prompt = FALSE)"

###### DO NOT EDIT STAGE 1 BUILD LINES ABOVE ######

FROM rocker/tidyverse:4.6.2

RUN mkdir /home/rstudio/project

WORKDIR /home/rstudio/project
COPY --from=base /home/rstudio/project .

COPY Makefile . 
COPY final_project.Rmd .

RUN mkdir code
RUN mkdir output
RUN mkdir raw_data
RUN mkdir clean_data

COPY raw_data/final_proj_ds.csv raw_data

COPY code code

RUN mkdir report
ENTRYPOINT make && mv final_project.html report/
 