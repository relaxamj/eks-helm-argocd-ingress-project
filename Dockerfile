# Build Stage
FROM golang:1.22.5 AS base

# Set working directory
WORKDIR /app

# Copy go module files
COPY go.mod ./

# Download dependencies
RUN go mod download

# Copy source code
COPY . .

# Build application
RUN go build -o main .

#######################################################

# Runtime Stage
FROM gcr.io/distroless/base

# Copy binary
COPY --from=base /app/main .

# Copy static files
COPY --from=base /app/static ./static

# Expose application port
EXPOSE 8080

# Run application
CMD ["./main"]
