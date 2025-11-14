# **************************************************************************** #
#                                                                              #
#                                                         ::::::::             #
#    Makefile                                           :+:    :+:             #
#                                                      +:+                     #
#    By: iazaitce <iazaitce@student.codam.nl>         +#+                      #
#                                                    +#+                       #
#    Created: 2025/11/14 18:18:46 by iazaitce      #+#    #+#                  #
#    Updated: 2025/11/14 18:24:45 by iazaitce      ########   odam.nl          #
#                                                                              #
# **************************************************************************** #

NAME = libftprintf.a
CC = gcc
CFLAGS = -Wall -Wextra -Werror

SRC = ft_printf.c \
	ft_printf_extras.c\
	ft_printf_hex.c\

SRC_BONUS = 

OBJ = $(SRC:%.c=%.o)
BONUS_OBJ = $(SRC_BONUS:%.c=%.o)

ifdef ADD_BONUS
COMPILE_OBJS = $(OBJ) $(BONUS_OBJ)
else 
COMPILE_OBJS = $(OBJ)
endif

all: $(NAME)

%.o: %.c
	$(CC) $(CFLAGS) -c -o $@ $<

$(NAME): $(COMPILE_OBJS)
	ar rc $(NAME) $(COMPILE_OBJS)

bonus:
	@ $(MAKE) ADD_BONUS=1 all

clean:
	rm -f $(OBJ) $(BONUS_OBJ)

fclean: clean
	rm -f $(NAME)

re: fclean all

.PHONY: all bonus clean fclean re