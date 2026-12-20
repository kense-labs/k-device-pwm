import std;
import device_pwm from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let duties = [-1, 0, 25, 50, 100, 101];
    for en in 0..2 {
        for di in 0..6 {
            let d = duties[di];
            var ch = device_pwm::PwmChannel { enabled: en == 1, period: 100, duty: 10 };
            let exp = en == 1 && d >= 0 && d <= 100;
            let r = device_pwm::set_duty(ch, d);
            let post = if exp { r.rc == 0 && ch.duty == d && r.permille == d * 10 } else { r.rc > 0 && ch.duty == 10 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
