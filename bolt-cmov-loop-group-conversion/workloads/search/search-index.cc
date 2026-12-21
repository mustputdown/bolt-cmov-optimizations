// Algorithm-level workload: unmodified std::lower_bound, normal optimization.
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>

extern "C" __attribute__((noinline)) uint64_t
search_index(const uint64_t *begin, size_t count, uint64_t key) {
  return std::lower_bound(begin, begin + count, key) - begin;
}

static uint64_t random_next(uint64_t &state) {
  state ^= state << 13; state ^= state >> 7; return state ^= state << 17;
}

int main(int argc, char **argv) {
  if (argc != 6) return 2;
  size_t count = std::strtoull(argv[1], nullptr, 10);
  size_t queries = std::strtoull(argv[2], nullptr, 10);
  unsigned repeats = std::strtoul(argv[3], nullptr, 10);
  unsigned mode = std::strtoul(argv[4], nullptr, 10);
  uint64_t seed = std::strtoull(argv[5], nullptr, 10);
  if (!count || count > (1U << 25) || !queries || queries > (1U << 22) ||
      !repeats || repeats > 100000 || mode > 2 || !seed) return 2;
  std::vector<uint64_t> values(count), keys(queries);
  for (size_t i = 0; i < count; ++i) values[i] = i * 4 + 1;
  for (size_t i = 0; i < queries; ++i) keys[i] = random_next(seed) % (count * 4 + 8);
  if (mode == 1) std::sort(keys.begin(), keys.end());
  if (mode == 2) std::fill(keys.begin(), keys.end(), keys[0]);
  uint64_t checksum = 0;
  for (unsigned r = 0; r < repeats; ++r)
    for (uint64_t key : keys) {
      uint64_t got = search_index(values.data(), values.size(), key);
      // Independent closed-form answer for this monotone index. Keys cover
      // missing values and both ends; no second binary-search implementation.
      uint64_t expected = std::min<uint64_t>(count, (key + 2) / 4);
      if (got != expected) { std::fprintf(stderr, "search mismatch\n"); return 1; }
      checksum += got;
    }
  std::printf("n=%zu queries=%zu repeats=%u mode=%u checksum=%llu\n", count, queries,
              repeats, mode, static_cast<unsigned long long>(checksum));
}
