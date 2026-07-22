NAME		= inception
SRCS		= docker-compose.yml
ENV_FILE	= .env

USER_NAME	= $(shell whoami)
DATA_DIR	= /home/$(USER_NAME)/data

all:
	@mkdir -p $(DATA_DIR)/wordpress
	@mkdir -p $(DATA_DIR)/mariadb
	@cd srcs && docker compose --env-file $(ENV_FILE) -f $(SRCS) up -d --build

up: all

down:
	@cd srcs && docker compose --env-file $(ENV_FILE) -f $(SRCS) down -v

clean: down

fclean: clean
	@podman system prune -af --volumes 2>/dev/null || docker system prune -af
	@podman run --rm -v $(DATA_DIR):/data debian:bookworm rm -rf /data/wordpress /data/mariadb 2>/dev/null || true
	@rm -rf $(DATA_DIR)

re: fclean all

.PHONY: all up down clean fclean re
