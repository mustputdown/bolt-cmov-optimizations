import argparse
import hashlib
import json
from pathlib import Path

parser = argparse.ArgumentParser()
parser.add_argument("binary", type=Path)
parser.add_argument("output", type=Path)
parser.add_argument("--function", default="search_index")
parser.add_argument("--misses", type=int, default=99)
parser.add_argument("--bad-hash", action="store_true")
args = parser.parse_args()
args.output.write_text(json.dumps({
    "schema": "cmov-group-miss-bound-v1",
    "function_regex": args.function,
    "block": 16,
    "first": 8,
    "last": 9,
    "keep_fallthrough": True,
    "deterministic_replay_verified": True,
    "count_kind": "exact-original-loop-edges",
    # Synthetic counts exercise the strict cost boundary, not performance.
    "executions": 1600,
    "total_branch_misses": args.misses,
    "original_sha256": "0" * 64 if args.bad_hash else
                       hashlib.sha256(args.binary.read_bytes()).hexdigest(),
}))
