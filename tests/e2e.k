import std;
import device_pwm from "..";

fn main() {
    var ch = device_pwm::PwmChannel { enabled: true, period: 100, duty: 0 };
    let z = device_pwm::set_duty(ch, 0);
    assert(z.ok && z.permille == 0);
    let mid = device_pwm::set_duty(ch, 25);
    assert(mid.ok && mid.permille == 250 && ch.duty == 25);

    let hi = device_pwm::set_duty(ch, 101);
    assert(!hi.ok && hi.rc == 2);
    assert(device_pwm::pwm_diagnostic(hi.rc) == "PWM duty cycle out of 0..period bounds");
    ch.enabled = false;
    let e1 = device_pwm::set_duty(ch, 10);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
