"""Time and memory of a .tflite file on this computer.

    python inference/benchmark.py [--package DIR | --model FILE] [--runs 200]
"""
import argparse
import ctypes
import os
import sys
import time
from pathlib import Path

import numpy as np

from predict import PACKAGE, Classifier


def memory_mb() -> float:
    """Working set of this process."""
    if sys.platform == "win32":
        from ctypes import wintypes

        class Counters(ctypes.Structure):
            _fields_ = [("cb", wintypes.DWORD), ("faults", wintypes.DWORD)] + [
                (n, ctypes.c_size_t) for n in ("peak", "working", "a", "b", "c", "d", "page", "peak_page")]

        c = Counters(cb=ctypes.sizeof(Counters))
        kernel = ctypes.WinDLL("kernel32")
        kernel.GetCurrentProcess.restype = wintypes.HANDLE
        query = kernel.K32GetProcessMemoryInfo
        query.argtypes = [wintypes.HANDLE, ctypes.c_void_p, wintypes.DWORD]
        query(kernel.GetCurrentProcess(), ctypes.byref(c), c.cb)
        return c.working / 2**20
    with open("/proc/self/statm") as f:
        return int(f.read().split()[1]) * os.sysconf("SC_PAGE_SIZE") / 2**20


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--package", type=Path, default=PACKAGE)
    p.add_argument("--model", type=Path)
    p.add_argument("--runs", type=int, default=200)
    a = p.parse_args()
    path = a.model or a.package / "model.tflite"
    print(f"{path.name}: {path.stat().st_size / 1e6:.1f} MB, {os.cpu_count()} cores")
    for plain, threads in ((False, 1), (False, 4), (True, 4)):
        before, start = memory_mb(), time.perf_counter()
        model = Classifier(path, threads=threads, reference_kernels=plain)
        x = np.random.default_rng(1).integers(0, 256, (model.size, model.size, 3)).astype(np.uint8)
        model(x)
        first = (time.perf_counter() - start) * 1000
        times = []
        for _ in range(a.runs):
            start = time.perf_counter()
            model(x)
            times.append((time.perf_counter() - start) * 1000)
        print(f"  {'plain' if plain else 'XNNPACK':8s} {threads} threads: start {first:6.1f} ms, "
              f"median {np.median(times):5.2f} ms, 95% {np.percentile(times, 95):5.2f} ms, "
              f"memory +{memory_mb() - before:.0f} MB")


if __name__ == "__main__":
    main()
