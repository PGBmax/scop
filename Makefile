# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: pboucher <pboucher@student.42.fr>          +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2026/04/16 14:46:02 by pboucher          #+#    #+#              #
#    Updated: 2026/04/16 15:01:37 by pboucher         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

#============ NAME ============#

NAME			= 	scop

#========= COMPILATOR =========#

CC 				= 	c++

#=========== FLAGS ============#

INC_DIR			= 	./include/ \
					./GLFW/include/GLFW/ \
					./include/glad/. \
					./srcs/

CLASSE_H		=	Camera/ \
					ChunkMaker/ \
					FrameBuffer/ \
					Texture/ \
					Shader/ \
					Camera/ \
					Window/ \
					Managers/ \
					UI/ \
					UI/Elements \
					UI/Interfaces \
					Terminal/ \
					Scenes/ \
					World/

GLFWARCHIVE		=	GLFW/build/src/libglfw3.a

INC_DIR			:=	$(addprefix -I, $(INC_DIR))
CLASSE_H		:=	$(addprefix -I./srcs/, $(CLASSE_H))

CFLAGS 			= 	-MP -MMD -Wall -Werror -Wextra -g -std=c++17

MAKEFLAGS		=	--no-print-directory

#=========== COLOR ============#

BASE_COLOR 		=	\033[0;39m
GRAY 			=	\033[0;90m
RED 			=	\033[0;91m
GREEN 			=	\033[0;92m
YELLOW 			=	\033[0;93m
BLUE 			=	\033[0;94m
MAGENTA			=	\033[0;95m
CYAN 			=	\033[0;96m
WHITE			=	\033[0;97m

#========== SOURCES ===========#

SRC_DIR 		= 	srcs/
SRC_NAME 		=	main.cpp

OBJ_DIR 		=	obj/
OBJ_NAME		=	$(SRC_NAME:.cpp=.o)
OBJ				=	$(patsubst %, $(OBJ_DIR)%, $(OBJ_NAME))

all:		glfw glad $(NAME)

glfw:
	@if ls | grep -q "GLFW"; then \
		echo "$(RED)GLFW Found $(BASE_COLOR)"; \
	else \
		echo "$(RED)GLFW Not Found $(BASE_COLOR)"; \
		echo "$(RED)Downloading GLFW from github  $(BASE_COLOR)"; \
		git clone https://github.com/glfw/glfw.git GLFW; \
		echo "$(RED)Compiling GLFW $(BASE_COLOR)"; \
		cmake -S GLFW -B GLFW/build; \
		cmake --build GLFW/build; \
	fi

glad:
	@if ls srcs | grep -q "glad"; then \
		echo "$(RED)glad Found $(BASE_COLOR)"; \
	else \
		echo "$(RED)glad Not Found $(BASE_COLOR)"; \
		echo "$(RED)Downloading glad from github  $(BASE_COLOR)"; \
		pip install glad; \
		git clone https://github.com/Dav1dde/glad.git glad; \
		python -m glad --out-path=glad/build --generator=c; \
		mkdir -p glad2; \
		cp glad/build/include/glad/glad.h glad2/.; \
		cp glad/build/src/glad.c glad2/.; \
		rm -rf glad; \
		mv glad2 glad; \
		mv glad/glad.c glad/glad.cpp; \
		mkdir -p srcs/glad; \
		mkdir -p include/glad; \
		mv glad/glad.cpp srcs/glad/; \
		mv glad/glad.h include/glad/; \
		rm -rf glad; \
	fi

$(NAME):	$(OBJ)
	@$(CC) $(CFLAGS) -o $(NAME) $(OBJ) $(GLFWARCHIVE) $(LDFLAGS)
	@echo "$(GREEN)scop successfully compiled! $(BASE_COLOR)"

$(OBJ_DIR)%.o:$(SRC_DIR)%.cpp
	@mkdir -p $(dir $@)
	@echo "$(YELLOW)Compiling: $< $(BASE_COLOR)"
	@$(CC) $(CFLAGS) $(CLASSE_H) $(INC_DIR) $< -c -o $@

clean:
	@rm -rf $(OBJ_DIR)
	@echo "$(BLUE)scop objects files cleanned! $(BASE_COLOR)"

fclean:	clean
	@rm -f $(NAME)
	@echo "$(CYAN)scop executable file cleanned! $(BASE_COLOR)"

dclean: fclean
	@rm -rf srcs/glad
	@rm -rf include/glad
	@rm -rf GLFW
	@rm -rf glm
	@echo "$(GREEN)Cleaned external libraries $(BASE_COLOR)"

re: 		fclean all

.PHONY :	all glwf glad clean fclean dclean re