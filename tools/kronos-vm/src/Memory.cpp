#include <chrono>
#include <stdexcept>
#include "preCompiled.h"
#include "Memory.h"

MEMORY::MEMORY(int nMemorySizeBytes) :
    data(null),
    bOutOfRange(false),
    lastBadAddr(0)
{
    if (nMemorySizeBytes < 0 || nMemorySizeBytes > IGD480base * 4)
        throw std::invalid_argument("RAM overlaps IGD480");
    nMemorySize = (nMemorySizeBytes + 3) / 4;
    // The guest indexes both RAM and video memory relative to data.
    // Keep the address gap inaccessible via operator[].
    data = new int[IGD480bitmap + IGD480size]();
}

MEMORY::~MEMORY()
{
    delete[] data;
}

int MEMORY::readDisplayStatus(const int* reg) const
{
    // IGD480.init_hw polls SHIFT and PAUSE even in a headless VM.
    // Approximate a 50 Hz display with a 2 ms vertical blank.
    using namespace std::chrono;
    const auto us = duration_cast<microseconds>(steady_clock::now().time_since_epoch()).count();
    return (*reg & ~1) | int(us % 20000 < 2000);
}
