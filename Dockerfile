FROM golang:1.25.1
WORKDIR /ParcelApp
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o /parcel_app 
CMD ["/parcel_app"]