package handlers

import (
	"net/http"
	"os"
	"time"

	"github.com/gin-gonic/gin"
)

func Health(c *gin.Context) {
	c.JSON(http.StatusOK, gin.H{
		"status": "ok",
		"time":   time.Now().UTC().Format(time.RFC3339),
	})
}

func Ready(c *gin.Context) {
	// If you have dependencies (DB, cache), check them here.
	c.JSON(http.StatusOK, gin.H{"ready": true})
}

func Hello(c *gin.Context) {
	name := c.Query("name")
	if name == "" {
		name = "world"
	}
	c.JSON(http.StatusOK, gin.H{
		"message": "hello " + name,
		"env":     os.Getenv("APP_ENV"),
	})
}
