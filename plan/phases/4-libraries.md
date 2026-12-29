# Phase 4: EigenLisp Libraries

## Scope

Linear algebra, fast Fourier transforms, special functions, solvers for ordinary and partial differential equations, random-number generation and statistics, interval arithmetic, and units of measurement.

Scientific debugging: a test framework in which each test is an experiment, with seeded trials, verdicts drawn from their evidence, hypotheses recorded as data, delta debugging and statistical fault localization. It is based on [cl-falsify](https://github.com/thephoeron/cl-falsify), by the orchestrator, under the MIT License and in Quicklisp. Added 2026-12-29.

## Conformance

The libraries are written as conforming code. Fast paths are conditional on `#+eigenlisp` and on a small portability layer.

## Test Targets

The primary test target is EigenLisp Core. Because the libraries are also intended for users of other implementations, their portability is tested from a single host with cl-feature-matrix (https://github.com/thephoeron/cl-feature-matrix). Its operator `assert-portable` reads each library once for each implementation profile (13 profiles are provided) and checks its `#+` and `#-` conditionals and its definitions, without loading it.

## Optimization Policy

Heavy, implementation-specific optimizations target EigenLisp Core only. On other implementations, the libraries reproduce the interface and the results, but not the performance. Decided.

## Reproducible Results

Every implementation's results are checked against a common, correctly rounded reference (MPFR), within implementation-dependent error bounds, so that the limitations of one implementation (for example CLISP) never widen the bounds of another (for example SBCL). Any two implementations then agree within the sum of their bounds. Results are not compared directly with those of EigenLisp Core, whose own error would compound. Decided.

### Tiers

The tiers follow IEEE 754:

1. **Exact results** (integer and rational arithmetic, exact algorithms): identical on every implementation; no bound applies.
2. **Basic operations of IEEE 754** (addition, subtraction, multiplication, division, square root, fused multiply-add and conversions), which IEEE 754 requires to be correctly rounded: the expected bound is ½ ulp; only implementations that deviate receive entries of their own.
3. **Transcendental functions and exponentiation** (`exp`, `log`, `sin`, `expt` and others), for which IEEE 754 only recommends correct rounding: a measured bound in ulps for each function and implementation.
4. **Composite algorithms:** a stated error bound for each algorithm (for example a backward-error bound for linear algebra), for each implementation where they differ.

### Tables of Bounds

The tables of bounds are keyed by implementation, version, operating system, processor architecture and floating-point format, since bounds change with each of these. For example, the `long-float` of ECL depends on how ECL was built, and the precision of `long-float` in CLISP is set by the user. The tables are stored with the profiles of cl-feature-matrix, which use the same keys.

### Calibration

A calibration run measures each implementation's worst-case error for each function against MPFR, and records it in the tables.

### Limits

Each bound has a maximum. An implementation that exceeds the maximum is reported as non-conforming for that function, and is not given a wider bound, so that the tables never absorb a defect.

### Differences of Meaning

A bound in ulps cannot express a result of a different type, an error signaled where another implementation returns a special value, or an unsupported value. Such differences are recorded for each implementation as an expected alternative result or condition, or as a documented exclusion, and the tests check that each implementation behaves as its profile states. Known cases:

- floating-point exceptions and special values: by default, CCL and SBCL signal errors for overflow, division by zero and invalid operations, while other implementations may return infinities or NaNs; the standard specifies neither behavior
- floating-point types that differ between implementations (the mappings of `short-float` and `long-float`)
- the default floating-point contagion of CLISP, which rounds mixed-precision arithmetic to the precision of the least precise argument
- the absence of denormalized floating-point numbers near underflow in CLISP

## Static and Run-Time Checks

cl-feature-matrix reads code without loading it, expanding its macros or running it, so it cannot detect differences of behavior. The libraries' result-comparison tests, which are a subset of their full test suites, therefore also run, with their tables of bounds and recorded differences, on one or two other implementations on the same Linux host (for example SBCL and ECL; an ECL built with support for `long double` also exercises a distinct `long-float`).

## Profile for cl-feature-matrix

A profile of EigenLisp for cl-feature-matrix is captured on EigenLisp Core with the program `harvest-profile.lisp` of cl-feature-matrix, and contributed upstream.

## Schedule

Development can begin before Core exists, on any conforming implementation. Acceptance testing on Core begins when Core runs.
