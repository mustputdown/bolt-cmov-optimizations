// Complete immutable numeric-record index; normal C++17 compilation, no optimization attributes.
// Binary files contain little-endian uint64_t fields (x86-64).
#include <algorithm>
#include <charconv>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
struct Record { uint64_t key, value; };
struct Answer { uint64_t found, value; };
static_assert(sizeof(Record) == 16 && sizeof(Answer) == 16);
uint64_t number(const std::string &s) {
  uint64_t n = 0;
  auto r = std::from_chars(s.data(), s.data() + s.size(), n);
  if (r.ec != std::errc() || r.ptr != s.data() + s.size() || s.empty())
    throw std::runtime_error("invalid unsigned integer");
  return n;
}
void build(const char *input, const char *output) {
  if (std::string(input) == output) throw std::runtime_error("path collision");
  std::ifstream in(input);
  if (!in) throw std::runtime_error("cannot open CSV");
  std::vector<Record> rows;
  std::string line;
  while (std::getline(in, line)) {
    auto comma = line.find(',');
    if (comma == std::string::npos) throw std::runtime_error("expected key,value CSV");
    rows.push_back({number(line.substr(0, comma)), number(line.substr(comma + 1))});
  }
  if (!in.eof()) throw std::runtime_error("CSV read failed");
  std::sort(rows.begin(), rows.end(), [](Record a, Record b) { return a.key < b.key; });
  std::vector<uint64_t> keys, values;
  for (auto r : rows) {
    if (!keys.empty() && keys.back() == r.key) throw std::runtime_error("duplicate key");
    keys.push_back(r.key); values.push_back(r.value);
  }
  std::ofstream out(output, std::ios::binary | std::ios::trunc);
  uint64_t header[] = {0x3158444951455255ULL, uint64_t(rows.size())};
  out.write(reinterpret_cast<const char *>(header), sizeof(header));
  out.write(reinterpret_cast<const char *>(keys.data()), keys.size() * 8);
  out.write(reinterpret_cast<const char *>(values.data()), values.size() * 8);
  out.close();
  if (!out) throw std::runtime_error("index write failed");
  std::cout << "records=" << rows.size() << '\n';
}
void query(const char *index, const char *queries, const char *output, const char *expected) {
  if (std::string(index) == output || std::string(queries) == output)
    throw std::runtime_error("path collision");
  std::ifstream in(index, std::ios::binary);
  uint64_t header[2] = {};
  in.read(reinterpret_cast<char *>(header), sizeof(header));
  if (!in || header[0] != 0x3158444951455255ULL || header[1] > (1ULL << 27))
    throw std::runtime_error("invalid index header");
  std::vector<uint64_t> keys(header[1]), values(header[1]);
  in.read(reinterpret_cast<char *>(keys.data()), keys.size() * 8);
  in.read(reinterpret_cast<char *>(values.data()), values.size() * 8);
  if (!in || in.peek() != EOF || !std::is_sorted(keys.begin(), keys.end()) ||
      std::adjacent_find(keys.begin(), keys.end()) != keys.end())
    throw std::runtime_error("invalid index contents");
  std::ifstream q(queries, std::ios::binary);
  std::ofstream out(output, std::ios::binary | std::ios::trunc);
  if (!q || !out) throw std::runtime_error("cannot open query/output file");
  uint64_t buffer[4096];
  Answer answers[4096];
  uint64_t count = 0, hits = 0, checksum = 1469598103934665603ULL;
  while (q.read(reinterpret_cast<char *>(buffer), sizeof(buffer)) || q.gcount()) {
    auto bytes = q.gcount();
    if (bytes % 8) throw std::runtime_error("truncated query key");
    size_t n = bytes / 8;
    for (size_t i = 0; i < n; ++i) {
      uint64_t key = buffer[i];
      auto it = std::lower_bound(keys.begin(), keys.end(), key);
      bool found = it != keys.end() && *it == key;
      uint64_t value = found ? values[it - keys.begin()] : 0;
      answers[i] = {uint64_t(found), value};
      hits += found;
      checksum = (checksum ^ key) * 1099511628211ULL;
      checksum = (checksum ^ value ^ uint64_t(found)) * 1099511628211ULL;
    }
    out.write(reinterpret_cast<const char *>(answers), n * sizeof(Answer));
    count += n;
  }
  if (!q.eof()) throw std::runtime_error("query read failed");
  out.close();
  if (!out) throw std::runtime_error("answer write failed");
  if (std::string(expected) != "-" && checksum != number(expected))
    throw std::runtime_error("answer checksum mismatch");
  std::cout << "queries=" << count << " hits=" << hits << " checksum=" << checksum << '\n';
}
int main(int argc, char **argv) {
  try {
    if (argc == 4 && std::string(argv[1]) == "build") build(argv[2], argv[3]);
    else if (argc == 6 && std::string(argv[1]) == "query") query(argv[2], argv[3], argv[4], argv[5]);
    else throw std::runtime_error("usage: record-query build CSV INDEX | query INDEX KEYS ANSWERS CHECKSUM_OR_DASH");
    return 0;
  } catch (const std::exception &e) { std::cerr << e.what() << '\n'; return 1; }
}