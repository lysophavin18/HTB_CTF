package main

import (
	"fmt"
	"github.com/gin-gonic/gin"
)

func main() {
	gin.SetMode(gin.ReleaseMode)
	r := gin.Default()
	r.GET("/internal/dispatch", func(c *gin.Context) {
		fmt.Printf("[GIN] path=%q raw=%q requri=%q\n", c.Request.URL.Path, c.Request.URL.RawPath, c.Request.RequestURI)
		c.String(200, "DISPATCHED")
	})
	r.GET("/", func(c *gin.Context) {
		fmt.Printf("[GIN root] path=%q raw=%q requri=%q\n", c.Request.URL.Path, c.Request.URL.RawPath, c.Request.RequestURI)
		c.String(404, "not found")
	})
	fmt.Println("gin on :8092")
	r.Run("127.0.0.1:8092")
}
