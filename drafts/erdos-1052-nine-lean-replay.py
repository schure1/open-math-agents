"""Build selected nine-component Lean theorems from their source imports."""

import argparse
from concurrent.futures import FIRST_COMPLETED, ThreadPoolExecutor, wait
from graphlib import TopologicalSorter
import os
from pathlib import Path
import re
import subprocess


SOURCES = Path(__file__).resolve().parent
LOCAL_IMPORT = re.compile(r'^import «(erdos-1052-[^»]+)»$', re.MULTILINE)


def build(runtime, build_dir, targets, jobs):
    mathlib = runtime / 'mathlib4'
    upstream = runtime / 'formal-conjectures'
    lean_bin, = runtime.glob('lean-4.33.1-*/bin/lean' + ('.exe' if os.name == 'nt' else ''))
    version = subprocess.check_output([lean_bin, '--version'], text=True)
    if 'version 4.33.1' not in version:
        raise ValueError(version)
    print(version.strip(), flush=True)
    build_dir.mkdir(parents=True, exist_ok=True)
    libraries = [build_dir, upstream / '.lake/build/lib/lean', mathlib / '.lake/build/lib/lean']
    libraries.extend(sorted((mathlib / '.lake/packages').glob('*/.lake/build/lib/lean')))
    env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, libraries)))

    def compile_module(root, source, output):
        output.parent.mkdir(parents=True, exist_ok=True)
        print(source.name, flush=True)
        subprocess.run([lean_bin, f'--root={root}', '-o', output, source], env=env, check=True)

    statement = Path('FormalConjectures/ErdosProblems/1052.lean')
    compile_module(upstream, upstream / statement, (build_dir / statement).with_suffix('.olean'))
    dependencies = {}

    def collect(name):
        if name in dependencies:
            return
        source = SOURCES / (name + '.lean')
        dependencies[name] = LOCAL_IMPORT.findall(source.read_text(encoding='utf-8-sig'))
        for dependency in dependencies[name]:
            collect(dependency)

    def compile_local(name):
        source = SOURCES / (name + '.lean')
        compile_module(SOURCES, source, build_dir / (name + '.olean'))

    for name in targets:
        collect(name)
    order = TopologicalSorter(dependencies)
    order.prepare()
    with ThreadPoolExecutor(max_workers=jobs) as pool:
        pending = {}
        while order.is_active():
            for name in order.get_ready():
                pending[pool.submit(compile_local, name)] = name
            finished, _ = wait(pending, return_when=FIRST_COMPLETED)
            for future in finished:
                future.result()
                order.done(pending.pop(future))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--runtime', type=Path, required=True,
                        help='parent of the pinned toolchain, mathlib4 and formal-conjectures')
    parser.add_argument('--build', type=Path, required=True, help='directory for compiled imports')
    parser.add_argument('--jobs', type=int, default=1, help='concurrent independent Lean modules')
    parser.add_argument('targets', nargs='+', help='local Lean module names without .lean')
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error('--jobs must be positive')
    build(args.runtime.resolve(), args.build.resolve(), args.targets, args.jobs)
