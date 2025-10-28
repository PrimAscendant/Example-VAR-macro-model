FROM rocker/r-ver:4.3

# Install system dependencies
RUN apt-get update && apt-get install -y \
    libxml2-dev \
    libssl-dev \
    libcurl4-openssl-dev \
    libfontconfig1-dev \
    && rm -rf /var/lib/apt/lists/*

# Install R packages
# RUN R -e "install.packages(c('readxl', 'zoo', 'vars', 'ggplot2', 'dplyr', 'forecast'), repos='https://cloud.r-project.org')"

# Install required R packages
RUN R -e "install.packages(c('readxl', 'zoo', 'vars', 'tseries', 'ggplot2', 'dplyr', 'tidyr', 'ggpubr', 'urca', 'lmtest', 'sandwich', 'strucchange', 'MASS'), repos='https://cloud.r-project.org/')"

# Set working directory
WORKDIR /app

# Copy project files
COPY . /app

# Default command
CMD ["Rscript", "test.r"]