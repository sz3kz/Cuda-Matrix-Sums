#include "../../include/timer.h"

double Timer::elapsed() const {
  return std::chrono::duration_cast<Second> (
    Clock::now() - m_start_of_time).count();
}
