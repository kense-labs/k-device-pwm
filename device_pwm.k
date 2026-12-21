namespace device_pwm;

import std;
import .internal.device_pwm_core;

struct PwmChannel {
    enabled: bool = true,
    period:  i64  = 100,
    duty:    i64  = 0,
}

struct PwmResult {
    ok:       bool = false,
    rc:       i64  = 0,
    duty:     i64  = 0,
    permille: i64  = 0,
}

inline fn pwm_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "PWM channel disabled or invalid period"; }
    return "PWM duty cycle out of 0..period bounds";
}

inline fn set_duty(p: PwmChannel&, duty: i64) -> PwmResult {
    if !p.enabled || p.period <= 0 {
        return PwmResult { ok: false, rc: 1, .. };
    }
    if duty < 0 || duty > p.period {
        return PwmResult { ok: false, rc: 2, .. };
    }
    p.duty = duty;
    return PwmResult { ok: true, rc: 0, duty: duty, permille: device_pwm_core::duty_permille(duty, p.period) };
}
