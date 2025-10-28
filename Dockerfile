FROM rocker/r-ver:4.3

# Install system dependencies
RUN apt-get update && apt-get install -y \
    libxml2-dev \
    libssl-dev \
    libcurl4-openssl-dev \
    libfontconfig1-dev \
    libxt-dev \
    libjpeg-dev \
    cmake \
    libnlopt-dev \
    && rm -rf /var/lib/apt/lists/*

# Install R packages (excluding non-R ones like 'reportlab')
RUN R -e "install.packages(c( \
  'readxl', 'zoo', 'vars', 'tseries', 'ggplot2', 'dplyr', 'tidyr', \
  'ggpubr', 'urca', 'lmtest', 'sandwich', 'strucchange', 'stargazer', \
  'openxlsx', 'forecast', 'lme4', 'pbkrtest', 'car', 'rstatix'), \
  repos='https://cloud.r-project.org', Ncpus = 2)"

# Install compatible MASS version manually
RUN R -e "install.packages('https://cran.r-project.org/src/contrib/Archive/MASS/MASS_7.3-60.tar.gz', repos=NULL, type='source')"

# Set working directory
WORKDIR /app

# Copy project files
COPY . /app

# Default command
CMD ["Rscript", "model.r"]
