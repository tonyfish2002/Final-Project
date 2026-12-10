This project includes a description of the English Premier League (EPL) Players' Statistics data set and the findings from the primary analysis. The analysis was to examine if players on EPL teams as of 2020-09-24 have significantly different win rates than Arsenal players.

All code used to generate the clean data set and outputs of the final report is located in the code directory. The Poisson regression table and the figure will be located in the output directory, whereas the clean data set will be located in the clean_data directory.

Made with R 4.6.2

## Automated report build (Ideal)

To generate the report without manually building the image, run (with Docker Desktop running):

``` bash
make report-windows
```

or

``` bash
make report-mac-linux
```

## Docker

This repository contains a Dockerfile, which can be used to build an image and run a container locally. Running a container will build the report (final_report.html) and place it in the report/ directory.

To build the image locally, go to Git Bash (Windows), Terminal (Mac), or an equivalent. Make sure you have Docker Desktop installed and running. Then move to the project directory and run

``` bash
docker build -t project_image . 
```

The image is also located on DockerHub: <https://hub.docker.com/repository/docker/tonyfish2002/final_project/general>

Then, to build the report on a Windows OS, run:

``` bash
docker run -v "$$(pwd)/report":/home/rstudio/project/report project_image
```

or for Mac or Linux OS:

``` bash
docker run -v "/$$(pwd)/report"://home/rstudio/project/report project_image
```
## Other

To generate the report (final_project.html) without docker, run

``` bash
make 
```

Here, the report will be in the project root directory, not report/

Note that this may require your R packages to be synchronized with the ones I used for this project To do this, run

``` bash
make install
```

To only produce the clean data set, run

``` bash
make clean_data/data_clean.rds
```

For the table, run

``` bash
make output/table.rds
```

For the figure, run

``` bash
make output/fig_f.rds
```

To delete all objects created via the make commands, run

``` bash
make clean
```
