# Phase 8: EigenLisp Open Standards

## Status

Added 2026-12-29. The place of this phase in the plan, its rules, its method of testing and the criteria by which the standards of bodies other than the W3C and the WHATWG are included are decided (see [Decisions](../02-decisions.md), 2.24). The division into libraries and the order of the work are open (see [Open Decisions](../11-open-decisions.md), item 11). No library of this phase is developed before the decisions that concern it are made.

## Purpose

The phase complements the mission of the project (see [Project Goals](../01-project-goals.md), 1.1). Some of the standards support scientific computing directly, such as formats for the exchange of data; others make scientific computing accessible to more users and from more systems. A standard is not excluded because it does not serve scientific computing directly.

## Scope

Libraries that implement open standards, in the following groups:

1. **W3C.** The finished standards of the World Wide Web Consortium (W3C) that place requirements on software. A standard of the W3C is *finished* when it is a Recommendation that has not been superseded, declared obsolete or rescinded.
2. **WHATWG.** The Living Standards of the WHATWG. They have no finished state; a library states the date of the text that it implements (see [Premises](../04-premises.md), 4.11).
3. **Other bodies.** Standards of other bodies, such as the IETF, the Unicode Consortium, Ecma International, ISO/IEC and the Open Geospatial Consortium (OGC), where interoperability calls for them.

The standards of the first two groups form the larger part of the scope. They fall into the following subjects. The list describes the scope; it is not a division into libraries.

- **Markup and documents:** XML, with its linking, schema, query, transformation and security standards; HTML, DOM and forms; publishing
- **Presentation:** CSS and selectors; graphics, mathematics and fonts; timed media and captions
- **Data:** RDF, linked data and tabular data; ontologies and rules; data vocabularies; social web and annotation
- **Applications and services:** URLs, character encodings, streams and network requests; browser interfaces, performance and web security; web services; identity and credentials; the Web of Things; voice and multimodal interaction; mobile and device description; WebAssembly
- **Subjects common to the others:** accessibility; architecture, internationalization and quality

A standard that gives guidance only, and places no requirement on software, is not implemented by a library.

### Criteria for Other Bodies

The following criteria were decided on 2026-12-29 (see [Decisions](../02-decisions.md), 2.24).

1. **Use.** A standard of another body is included as the subject of a library when a library of the first two groups needs it, or when it supports scientific computing or widens access to it.
2. **Openness.** Among the standards included, those that are fully open, in the sense of [Premises](../04-premises.md), 4.12, are preferred: where a fully open standard and one that is not serve the same purpose, the fully open one is implemented.
3. **Deferral.** A standard that is not fully open is deferred, not excluded, since interoperability with it is still required. One whose text is sold, or whose use requires a paid license, is deferred until the project can meet the cost. One whose terms are not settled, for example because of a patent claim whose terms are not known, is deferred until they are.

A format that is maintained by a single project, without a standards body, is judged by the same criteria.

Examples to be assessed are [JSON](https://www.rfc-editor.org/info/rfc8259) and [CBOR](https://www.rfc-editor.org/info/rfc8949) of the IETF, on which standards of the W3C depend, and [Zarr](https://www.ogc.org/standards/zarr-storage-specification/), a format for the storage of large arrays, of which the OGC has endorsed version 2.0 as a community standard.

A standard of the first two groups may require one that is deferred. The standard that requires it is not deferred on that account: the library implements what is required as far as texts available without charge permit, and records the rest.

### Limits of the Criteria

The criteria concern only what this phase takes as the subject of a library. They do not apply to the standards and specifications on which other parts of the plan rely, among them the ANSI Common Lisp standard, IEEE 754, Unicode, the instruction-set architectures and the interfaces of the GPU frameworks. The plan does not depend on whether each of these is fully open.

## Rules

The rules of [Phase 4](4-libraries.md) apply: the libraries are written as conforming code, with fast paths conditional on `#+eigenlisp` and on the portability layer (*Conformance*); their portability is checked with cl-feature-matrix (*Test Targets*); and heavy, implementation-specific optimizations target EigenLisp Core only, while other implementations reproduce the interface and the results (*Optimization Policy*).

## Testing

1. **Official test suites.** A library is tested against the official test suite of each standard that it implements, where one exists. Examples are the [XML Conformance Test Suites](https://www.w3.org/XML/Test/) and [web-platform-tests](https://github.com/web-platform-tests/wpt). The latter is written for browsers; how far it applies to a library outside a browser is to be determined for each standard.
2. **Expected failures.** A library passes a suite when no unexpected failure occurs relative to a recorded and reviewed list of expected failures, as for ansi-test (see [Phase 3](3-core.md), *Ecosystem Support*).
3. **Standards without a suite.** The project writes the tests, each of which names the requirement that it tests.
4. **Implementations.** The suites run on EigenLisp Core and on the other implementations on which the result-comparison tests of Phase 4 run (see Phase 4, *Static and Run-Time Checks*).
5. **Numerical results.** Where a standard requires floating-point results, and neither the standard nor its suite states a tolerance, the bounds of Phase 4 apply (*Reproducible Results*). They do not apply to other results.
6. **Framework.** The suites are run, and the project's own tests are written, with the library for scientific debugging of [Phase 4](4-libraries.md) (*Scope*). A test that may not be changed is run unchanged, through an adapter written with that library.
7. **Statements of conformance.** A statement that a library conforms to a standard names the version or date of the standard, the revision of the suite and the list of expected failures. It is made by the project, not by the body that publishes the standard.

## Licenses

The license of each test suite, and of any data taken from the text of a standard, is audited before the material is copied into a repository (see [Phase 0](0-research.md), item 11). The [W3C Test Suite License](https://www.w3.org/copyright/test-suite-license-2023/) does not permit the tests to be changed; web-platform-tests is distributed under the BSD 3-Clause License. Verified 2026-12-29.

## Targets of Other Phases

The following specifications of the W3C and the WHATWG are targets on which other parts of the plan depend. They remain where they are:

| Specification | Use in the plan |
|---|---|
| WebAssembly (W3C) | A target of the Metamachine and of the VLM ([Phase 1](1-metamachine.md), [Phase 2](2-vlm.md)) |
| WebGPU and WGSL (W3C) | A backend of EigenLisp GPU ([Phase 5](5-gpu.md)) |
| Fetch (WHATWG) | A possible transport of the Quicklisp client in browsers ([Open Decisions](../11-open-decisions.md), item 6) |

Any library of this phase that reads, writes or validates these formats is separate from that use.

## Research and Design

Development is preceded by the following steps, whose results are recorded in this repository:

1. a catalogue of the standards of the W3C and the WHATWG, with their status and the dependencies among them
2. a survey of the standards of other bodies, and of formats maintained by single projects: those on which the catalogued standards depend, and those in use in scientific computing, each with its status, its terms and its assessment under the criteria above
3. a survey of the existing Common Lisp libraries that implement any of these standards, with their licenses
4. a survey of the official test suites, with their licenses
5. a testing strategy for each standard: how its suite is run outside a browser, how tests that may not be changed are run unchanged, and which tests the project writes itself, all with the library for scientific debugging (see *Testing*)
6. design alternatives, from which the open decisions of this phase are made

## Schedule

The phase follows Phase 4 in the plan. Its dependencies are given in [Dependencies](../07-dependencies.md), item 7.
