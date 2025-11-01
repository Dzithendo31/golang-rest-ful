package routes

import (
	"github.com/Dzithendo31/golang-rest-ful/internal/handlers"
	"github.com/gin-gonic/gin"
)

func Register(r *gin.Engine) {
	api := r.Group("/api")
	{
		api.GET("/health", handlers.Health)
		api.GET("/ready", handlers.Ready)
		api.GET("/hello", handlers.Hello)
	}
}
