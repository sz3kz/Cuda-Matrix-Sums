#ifndef MY_TIMER_H
#define MY_TIMER_H

#include <chrono>


class Timer {
  private:
    // alias Clock and Second to shorted chrono library function specification
    using Clock = std::chrono::steady_clock;
    using Second = std::chrono::duration<double, std::ratio<1> >;

    // start of time - evaluated when Timer class object is created
    std::chrono::time_point<Clock> m_start_of_time { Clock::now() };
  public:
    // define a read-only function that calculates time elapsed after creation
    double elapsed() const;
};

#endif
