NAME		?= libasm.a


FILES		=	calloc		\
				read		\
				strcmp		\
				strcpy		\
				strdup		\
				strlen		\
				write

BONUS_FILES	=	atoi_base		\
				list_push_front	\
				list_remove_if	\
				list_size		\
				list_sort		\
				simd_memchr


SRCS		:=	$(addprefix src/ft_, $(addsuffix .s, $(FILES)))
BONUS_SRCS	:=	$(addprefix src/ft_, $(addsuffix _bonus.s, $(BONUS_FILES)))

OBJS		:=	$(SRCS:.s=.o)
BONUS_OBJS	:=	$(BONUS_SRCS:.s=.o)


$(NAME): $(OBJS)
	ar rcs $(NAME) $(OBJS)

%.o: %.s
	nasm -f elf64 $< -o $@


all: $(NAME)

clean:
	rm -f $(OBJS)
	rm -f $(BONUS_OBJS)

fclean: clean
	rm -f $(NAME)

re: fclean all

bonus: all $(BONUS_OBJS)
	ar rcs $(NAME) $(OBJS) $(BONUS_OBJS)


.PHONY: all clean fclean re bonus
