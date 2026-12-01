#include <err.h>
#include <mach-o/dyld.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

int main(int argc, char *argv[])
{
    static const char player[] = "mpv-formula";
    uint32_t size = 0;
    _NSGetExecutablePath(NULL, &size);
    // Leave room for the sibling's name even if the launcher is renamed.
    char *path = malloc((size_t)size + sizeof(player));
    if (!path)
        err(1, "malloc");
    if (_NSGetExecutablePath(path, &size) != 0)
        errx(1, "cannot locate launcher");
    char *name = strrchr(path, '/');
    if (!name)
        errx(1, "invalid launcher path: %s", path);
    memcpy(name + 1, player, sizeof(player));

    char **args = calloc((size_t)argc + 3, sizeof(*args));
    if (!args)
        err(1, "calloc");
    args[0] = path;
    args[1] = "--player-operation-mode=pseudo-gui";
    for (int i = 1; i < argc; i++)
        args[i + 1] = argv[i];

    if (setenv("MPVBUNDLE", "true", 1) != 0)
        err(1, "setenv MPVBUNDLE");
    execv(path, args);
    err(1, "%s", path);
}
