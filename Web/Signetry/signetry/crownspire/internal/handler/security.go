package handler

import "github.com/gin-gonic/gin"

const contentSecurityPolicy = "default-src 'self'; " +
	"sandbox allow-scripts allow-same-origin allow-forms; " +
	"script-src 'self'; " +
	"script-src-elem 'self'; " +
	"script-src-attr 'unsafe-inline'; " +
	"style-src 'self' 'unsafe-inline'; " +
	"img-src 'self'; " +
	"font-src 'self'; " +
	"media-src 'self'; " +
	"connect-src 'self'; " +
	"frame-src 'none'; " +
	"child-src 'none'; " +
	"worker-src 'none'; " +
	"object-src 'none'; " +
	"base-uri 'none'; " +
	"form-action 'self'; " +
	"frame-ancestors 'none'"

func SecurityHeaders() gin.HandlerFunc {
	return func(c *gin.Context) {
		c.Header("Content-Security-Policy", contentSecurityPolicy)
		c.Next()
	}
}
