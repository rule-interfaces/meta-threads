# meta-threads

An unofficial interface for the Meta API. Not affiliated with or endorsed by Meta.

A client for Meta's Threads API, composed on the rule.codes stack.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/meta-threads", branch: "main")`
- `.product(name: "Meta Threads", package: "meta-threads")`
- `.product(name: "Meta Threads HTTP Client", package: "meta-threads")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Meta Threads Test Support", package: "meta-threads")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Meta Threads` (library)
- `Meta Threads HTTP Client` (library)
- `Meta Threads Test Support` (library)

## Traits

- `HTTPClient`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Meta_Threads

- `Meta.Threads` (enum)
- `Meta.Threads.API` (struct)
- `Meta.Threads.API.Interface` (protocol)
- `Meta.Threads.Consent` (struct)
- `Meta.Threads.Container` (struct)
- `Meta.Threads.Container.Create` (struct)
- `Meta.Threads.Container.Create.Kind` (enum)
- `Meta.Threads.Container.Field` (enum)
- `Meta.Threads.Container.ID` (struct)
- `Meta.Threads.Containers` (struct)
- `Meta.Threads.Containers.Interface` (protocol)
- `Meta.Threads.Creation` (struct)
- `Meta.Threads.Credential` (struct)
- `Meta.Threads.Error` (struct)
- `Meta.Threads.Error.Code` (struct)
- `Meta.Threads.Error.Envelope` (struct)
- `Meta.Threads.Failure` (enum)
- `Meta.Threads.Failure.Refusal` (struct)
- `Meta.Threads.Failure.Refusal.Body` (typealias)
- `Meta.Threads.Failure.Refusal.Buffer` (typealias)
- `Meta.Threads.Failure.Refusal.Failure` (typealias)
- `Meta.Threads.Failure.Refusal.Input` (typealias)
- `Meta.Threads.Failure.Refusal.Output` (typealias)
- `Meta.Threads.Fields` (struct)
- `Meta.Threads.Grant` (struct)
- `Meta.Threads.Grant.Kind` (enum)
- `Meta.Threads.Post` (struct)
- `Meta.Threads.Post.Field` (enum)
- `Meta.Threads.Post.ID` (struct)
- `Meta.Threads.Posts` (struct)
- `Meta.Threads.Posts.Interface` (protocol)
- `Meta.Threads.Profile` (struct)
- `Meta.Threads.Profile.Field` (enum)
- `Meta.Threads.Profile.ID` (struct)
- `Meta.Threads.Profiles` (struct)
- `Meta.Threads.Profiles.Interface` (protocol)
- `Meta.Threads.Reference` (struct)
- `Meta.Threads.Token` (struct)
- `Meta.Threads.Tokens` (struct)
- `Meta.Threads.Tokens.Interface` (protocol)

### Meta_Threads_Test_Support

- `Meta.Threads.API.Laws` (enum)

## Operations

### `Meta.Threads.Containers`

- `create(profile:_:access:)`: `POST`, route not read
- `retrieve(id:fields:access:)`: `GET`, route not read
- `publish(profile:_:access:)`: `POST`, route not read

### `Meta.Threads.Posts`

- `retrieve(id:fields:access:)`: `GET`, route not read

### `Meta.Threads.Profiles`

- `me(fields:access:)`: `GET`, route not read

### `Meta.Threads.Tokens`

- `token(_:)`: `POST /oauth/access_token`
- `exchange(_:)`: `GET /access_token`
- `refresh(_:)`: `GET /refresh_access_token`

## Laws

- `Meta.Threads.API.Laws.answers(_:_:at:as:)`
- `Meta.Threads.API.Laws.reads(_:)`
