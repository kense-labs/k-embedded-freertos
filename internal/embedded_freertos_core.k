namespace embedded_freertos_core;

import std;

// 1=SetBits, 2=Increment, 3=SetValueWithoutOverwrite
inline fn action_valid(a: i64) -> bool {
    return a >= 1 && a <= 3;
}
