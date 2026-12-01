#ifndef LIBASM_H
#define LIBASM_H


#include <stddef.h>
#include <unistd.h>


typedef struct s_list
{
    void* data;
    struct s_list* next;
} t_list;


int ft_atoi_base(char* str, char* base);

void* ft_calloc(size_t nmemb, size_t size);

void ft_list_push_front(t_list** begin_list, void* data);

void ft_list_remove_if(t_list** begin_list, void* data_ref, int (*cmp)(), void (*free_fct)(void*));

unsigned int ft_list_size(t_list* begin_list);

void ft_list_sort(t_list** begin_list, int (*cmp)());

ssize_t ft_read(int fd, void* buf, size_t count);

void* ft_simd_memchr(const void* s, int c, size_t n);

int ft_strcmp(const char* s1, const char* s2);

char* ft_strcpy(char* dest, const char* src);

char* ft_strdup(const char *s);

size_t ft_strlen(const char* s);

ssize_t ft_write(int fd, const void* buf, size_t count);


#endif
