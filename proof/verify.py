"""Check the six finite certificates using Python integers and the standard library."""
import argparse
from time import perf_counter


def require(condition, message):
    if not condition:
        raise ValueError(message)


def even_list(v):
    return [4, 2*v + 4, 4*v + 4, 4*v*v + 2*v - 4]


def direct_prefix(v, bound):
    """Scan the definition. Bit n of one/many means exactly one/at least two pairs."""
    members = one = many = 0
    mask = (1 << (bound + 1)) - 1
    for n in range(1, bound + 1):
        if n not in (4, v) and (n <= v or not ((one >> n) & 1)):
            continue
        added = (members << n) & mask
        many |= one & added
        one = (one | added) & ~many
        members |= 1 << n
    return members.to_bytes((bound + 8) // 8, "little")


def bit(packed, n):
    return (packed[n // 8] >> (n % 8)) & 1


def odd_table(v, evens, bound):
    """Conditional odd indicators z[i], 2*i+1 <= bound; negative indices are zero."""
    delays = [e // 2 for e in evens]
    count = (bound + 1) // 2
    pad = max(delays)
    z = bytearray(pad + count)
    seed = (v - 1) // 2
    z[pad + seed] = 1
    a, b, c, d = delays
    for i in range(pad + seed + 1, len(z)):
        z[i] = (z[i-a] + z[i-b] + z[i-c] + z[i-d] == 1)
    return z[pad:]


def pack_odds(z):
    packed = bytearray((len(z) + 7) // 8)
    for i, member in enumerate(z):
        if member:
            packed[i // 8] |= 1 << (i % 8)
    return int.from_bytes(packed, "little")


def verify_middle(z, direct_end, bound):
    """Certify >=2 distinct odd pairs for each even m in (direct_end, bound]."""
    last = bound // 2
    target = (1 << (last + 1)) - (1 << (direct_end // 2 + 1))
    odds = pack_odds(z)
    seen = twice = used = 0
    for i, present in enumerate(z):
        if not present:
            continue
        if 2*i + 2 > last:
            break
        # Keep larger indices j >= i+1. Move bit j to q=i+j+1, i.e. 2q is the sum.
        hits = ((odds >> (i+1)) << (2*i+2)) & target
        twice |= seen & hits
        seen |= hits
        used += 1
        if used % 32 == 0 and twice == target:
            return used, 2*i+1, target.bit_count()
    require(twice == target, f"uncertified even candidates: {(target ^ twice).bit_count()}")
    return used, 2*i+1, target.bit_count()


def check_window(z, start, length, offsets, rounds):
    """Synchronous four-of-five rule on full rows inside one window."""
    segment = z[start:start+length]
    require(len(segment) == length, "incomplete window")
    marks = pack_odds(segment)
    initial = marks.bit_count()
    d = max(offsets)
    rows = (1 << (length-d)) - 1
    for _ in range(rounds):
        old = marks
        for missing in offsets:
            ready = rows
            for k in offsets:
                if k != missing:
                    ready &= old >> k
            marks |= ready << missing
    core = (1 << d) - 1
    require(((marks >> (length//2)) & core) == core, "missing central marks")
    return initial, marks.bit_count()


CASES = {
    15: (0, 4096, 101, 57),
    31: (0, 16384, 38, 42),
    63: (8192, 65536, 81, 53),
    127: (32768, 262144, 91, 63),
    255: (262144, 1048576, 171, 63),
    511: (0, 8388608, 39, 37),
}


def certify(v):
    started = perf_counter()
    s, length, left, right = CASES[v]
    evens = even_list(v)
    offsets = [0] + [e//2 for e in evens]
    d = offsets[-1]
    bound = 4*(s+2*length)
    h = 4*d
    require(len(set(offsets)) == 5 and v//2 < d <= length//2, "invalid geometry")
    print(f"v={v} E={evens} B={bound} d={d}", flush=True)
    direct = direct_prefix(v, h)
    require([n for n in range(0,h+1,2) if bit(direct,n)] == evens, "wrong even prefix")
    z = odd_table(v, evens, bound)
    require(all(z[n//2] == bit(direct,n) for n in range(1,h+1,2)), "wrong odd prefix")
    print(f" direct_definition=[0,{h}] all_even_and_odd_bits_match", flush=True)
    used, last, count = verify_middle(z, h, bound)
    print(f" even_targets=({h},{bound}] count={count} two_witnesses_each"
          f" small_terms_tested={used} last_small_term={last}", flush=True)
    for start, rounds in ((s,left), (s+length,right)):
        initial, final = check_window(z, start, length, offsets, rounds)
        print(f" window_start={start} length={length} rounds={rounds} initial={initial}"
              f" marked={final} consecutive_core={d}", flush=True)
    print(f"PASS v={v} elapsed_seconds={perf_counter()-started:.3f}", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--v", type=int, nargs="+", choices=CASES, default=list(CASES))
    for seed in parser.parse_args().v:
        certify(seed)
