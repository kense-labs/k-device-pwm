namespace device_pwm_core;

import std;

inline fn duty_permille(duty: i64, period: i64) -> i64 {
    return (duty * 1000) / period;
}
