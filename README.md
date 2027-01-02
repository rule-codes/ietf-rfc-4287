# ietf-rfc-4287

An independent implementation of IETF RFC 4287. Not affiliated with, endorsed by or certified by the IETF.

Use this package when you need to model an Atom feed (RFC 4287) as values and have its structural rules checked when you build it.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

Only this package's own tests cover it: no public test program and no public test data does.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-4287", branch: "main")`
- `.product(name: "IETF RFC 4287", package: "ietf-rfc-4287")`
- `.product(name: "IETF RFC 4287 XML", package: "ietf-rfc-4287")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 4287` (library)
- `IETF RFC 4287 XML` (library)

## Traits

- `W3CXML`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_4287

- `IETF.RFC.4287` (enum)
- `IETF.RFC.4287.Author` (struct)
- `IETF.RFC.4287.Category` (struct)
- `IETF.RFC.4287.Content` (struct)
- `IETF.RFC.4287.Content.Kind` (enum)
- `IETF.RFC.4287.Contributor` (struct)
- `IETF.RFC.4287.Document` (enum)
- `IETF.RFC.4287.Entry` (struct)
- `IETF.RFC.4287.Entry.Error` (enum)
- `IETF.RFC.4287.Error` (enum)
- `IETF.RFC.4287.Feed` (struct)
- `IETF.RFC.4287.Feed.Error` (enum)
- `IETF.RFC.4287.Generator` (struct)
- `IETF.RFC.4287.Link` (struct)
- `IETF.RFC.4287.Link.Relation` (struct)
- `IETF.RFC.4287.Person` (struct)
- `IETF.RFC.4287.Person.Error` (enum)
- `IETF.RFC.4287.Rights` (struct)
- `IETF.RFC.4287.Source` (struct)
- `IETF.RFC.4287.Subtitle` (struct)
- `IETF.RFC.4287.Summary` (struct)
- `IETF.RFC.4287.Text` (struct)
- `IETF.RFC.4287.Text.ContentType` (enum)
- `IETF.RFC.4287.Title` (struct)

### IETF_RFC_4287_XML

- `IETF.RFC.4287.Report` (struct)
- `IETF.RFC.4287.Report.Extension` (struct)
- `IETF.RFC.4287.Report.Omission` (struct)
- `IETF.RFC.4287.Report.Step` (struct)

## Later documents

- Follows RFC 8288: Appendix A.2 describes how Atom links map to Web Linking, with relation types compared case-sensitively and registered ones in registered form; this package already compares them exactly.
