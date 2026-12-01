*This project has been created as part of the 42 curriculum by tbaricau*

# libasm

## Description

The goal of this project is to become familiar with assembly language by recoding simple C function in this language.

## Instructions

Build the library

```bash
make
```

Build the library with bonus functions

```bash
make bonus
```

Clean build files

```bash
make clean
```

Clean build files and library file

```bash
make fclean
```

Clean and rebuild the project

```bash
make re
```

## Usage

### `main.c`

```c
#include <stdio.h>

#include "libasm.h"


int main()
{
    printf("%lu\n", ft_strlen("Hello world!"));
    return (0);
}
```

```console
$ make
$ gcc main.c -L. -lasm
$ ./a.out
12
```
