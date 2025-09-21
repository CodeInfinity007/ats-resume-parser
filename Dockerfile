# Base Python image
FROM python:3.9

# Create non-root user
RUN useradd -m -u 1000 user
USER user
ENV PATH="/home/user/.local/bin:$PATH"

# Set working directory
WORKDIR /app

# Install dependencies
COPY --chown=user ./requirements.txt requirements.txt
RUN pip install --no-cache-dir --upgrade -r requirements.txt

# Copy project files
COPY --chown=user . /app

# Expose Hugging Face Spaces default port
EXPOSE 7860

# Run Flask using Gunicorn
CMD ["gunicorn", "-b", "0.0.0.0:7860", "app:app"]
