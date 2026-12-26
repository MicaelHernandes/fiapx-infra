package main

import (
	"flag"
	"fmt"
	"os"
	"time"

	"github.com/golang-jwt/jwt/v5"
)

func main() {
	subject := flag.String("sub", "postman-user", "id do usuário")
	email := flag.String("email", "postman@fiapx.local", "e-mail do usuário")
	ttl := flag.Duration("ttl", time.Hour, "validade do token")
	flag.Parse()

	secret := os.Getenv("VIDEO_SERVICE_JWT_SECRET")
	if secret == "" {
		secret = "local-dev-video-secret"
	}

	token, err := jwt.NewWithClaims(jwt.SigningMethodHS256, jwt.MapClaims{
		"sub": *subject, "email": *email, "iss": "fiapx-web", "exp": time.Now().Add(*ttl).Unix(),
	}).SignedString([]byte(secret))
	if err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}
	fmt.Println(token)
}
