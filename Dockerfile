# Use the official Python image
FROM python:3.9

# Set working directory
WORKDIR /app

# Copy application files
COPY . .

# Install required packages
RUN apt-get update && apt-get install -y curl gnupg unixodbc unixodbc-dev

# Add Microsoft SQL Server package repository (NEW METHOD – no apt-key)
RUN curl https://packages.microsoft.com/keys/microsoft.asc \
    | gpg --dearmor \
    | tee /usr/share/keyrings/microsoft.gpg > /dev/null

# FIXED: removed lsb_release and added 'buster'
RUN echo "deb [signed-by=/usr/share/keyrings/microsoft.gpg] https://packages.microsoft.com/debian/10/prod buster main" \
    > /etc/apt/sources.list.d/mssql-release.list

# Install msodbcsql17
RUN apt-get update \
    && ACCEPT_EULA=Y apt-get install -y msodbcsql17

# Install Python dependencies
RUN pip install -r requirements.txt

# Start FastAPI app
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]
