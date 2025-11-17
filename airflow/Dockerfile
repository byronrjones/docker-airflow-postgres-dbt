FROM apache/airflow:2.6.3-python3.8

USER root

# Copy entrypoint script (initializes DB, creates admin user)
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Switch to non-root user to run pip as recommended by the image
USER airflow
ENV PATH=/home/airflow/.local/bin:${PATH}

# Install dbt and the postgres adapter into the airflow user's home (~/.local)
# Note: use constraints file for production as needed
RUN pip install --no-cache-dir --user dbt-core==1.5.2 dbt-postgres==1.5.2

ENTRYPOINT ["/entrypoint.sh"]