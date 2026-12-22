#ifndef POWER_MGMT_H
#define POWER_MGMT_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

void power_mgmt_init(void);
void power_mgmt_sleep_ms(uint32_t ms);
void power_mgmt_idle(void);
void power_mgmt_standby(void);

#ifdef __cplusplus
}
#endif

#endif /* POWER_MGMT_H */
