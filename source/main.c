#include <stdio.h>
#include <stdlib.h>
#include <sys/process.h>
#include <io/pad.h>
#include <rsx/rsx.h>
#include <sysutil/video.h>

SYS_PROCESS_PARAM(1001, 0x100000);

int main(int argc, const char* argv[]) {
    (void)argc;
    (void)argv;

    padInfo padinfo;
    padData paddata;
    ioPadInit(7);

    // Loop base de teste para validar boot no PS3 HEN
    while (1) {
        ioPadGetInfo(&padinfo);
        for (int i = 0; i < MAX_PADS; i++) {
            if (padinfo.status[i]) {
                ioPadGetData(i, &paddata);
                if (paddata.BTN_START) {
                    ioPadEnd();
                    return 0;
                }
            }
        }
        sysUtilCheckCallback();
    }
}
