NAME = fractol

SRC = fractol.c fractol_utils.c fractol_events.c ft_strncmp.c ft_atof.c main.c

OBJ = $(SRC:.c=.o)

MLX_DIR = minilibx-linux

MLX_LIB = $(MLX_DIR)/libmlx.a

LIBS = -L$(MLX_DIR) -lmlx -lXext -lX11 -lm

CC = cc

CFLAGS = -Wall -Wextra -Werror -O3

all: $(NAME)

$(MLX_LIB):
	@echo "MiniLibX derleniyor..."
	@make -C $(MLX_DIR)

$(NAME): $(MLX_LIB) $(OBJ)
	$(CC) $(CFLAGS) $(OBJ) $(LIBS) -o $(NAME)

%.o: %.c fract_ol.h
	$(CC) $(CFLAGS) -I$(MLX_DIR) -c $< -o $@

clean:
	rm -f $(OBJ)
	# clean yaparken minilibx klasörünü de temizlemek istersen:
	@make clean -C $(MLX_DIR)

fclean: clean
	rm -f $(NAME)

re: fclean all

.PHONY: all clean fclean re