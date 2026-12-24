# symmetry

Use this package when you need a rotation held as the plain numbers of its N by N matrix, or a rotation by a whole number of quarter turns.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/symmetry", branch: "main")`
- `.product(name: "Symmetry", package: "symmetry")`
- `.product(name: "Symmetry Pair", package: "symmetry")`, which needs `traits: ["Pair"]` on the `.package` line

## Products

- `Symmetry` (library)
- `Symmetry Pair` (library)

## Traits

- `Pair`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Symmetry

- `Symmetry` (enum)
- `Symmetry.Phase` (enum)
- `Symmetry.Rotation` (struct)

### Symmetry_Pair

- `Symmetry.Phase.Value` (typealias)
