/* Build alongside Lua 5.2.4's src/*.c, omitting lua.c and luac.c.
   Match the chunk architecture (little-endian x86, 4-byte size_t). */
#include <stdio.h>
#include <string.h>
#include <locale.h>
#include "lua.h"
#include "lauxlib.h"
#include "lobject.h"
#include "lstate.h"
#include "lundump.h"

static void clear_line_numbers(Proto *p) {
    int i;
    p->linedefined = p->lastlinedefined = 0;
    for (i = 0; i < p->sizep; i++) clear_line_numbers(p->p[i]);
}

static int append_chunk(lua_State *L, const void *s, size_t size, void *ctx) {
    (void)L;
    if (size) luaL_addlstring((luaL_Buffer *)ctx, (const char *)s, size);
    return 0;
}

static int canonical_chunk(lua_State *L, const char *file, const char *mode) {
    Proto *p;
    luaL_Buffer buffer;
    if (luaL_loadfilex(L, file, mode) != LUA_OK) return 0;
    p = getproto(L->top - 1);
    clear_line_numbers(p);
    luaL_buffinit(L, &buffer);
    luaU_dump(L, p, append_chunk, &buffer, 1);
    luaL_pushresult(&buffer);
    lua_remove(L, -2);
    return 1;
}

int main(int argc, char **argv) {
    char pair[32768];
    const char *candidate_mode = argc == 2 && !strcmp(argv[1], "--chunks") ? "b" : "t";
    setlocale(LC_CTYPE, ".UTF-8");
    while (fgets(pair, sizeof pair, stdin)) {
        char *source = strchr(pair, '\t');
        lua_State *L;
        if (!source) return 2;
        *source++ = '\0';
        source[strcspn(source, "\r\n")] = '\0';
        L = luaL_newstate();
        if (!L) return 3;
        if (!canonical_chunk(L, source, candidate_mode) || (*pair && !canonical_chunk(L, pair, "b"))) {
            printf("error\t%s\n", lua_tostring(L, -1));
        } else if (!*pair) {
            puts("original-text");
        } else {
            puts(lua_rawequal(L, -1, -2) ? "bytecode-match" : "syntax-only");
        }
        lua_close(L);
        fflush(stdout);
    }
    return ferror(stdin) ? 4 : 0;
}
