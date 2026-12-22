# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- 0.2.0 :: A World with Layers of Cells
    - A Cell is an object, living within a layer, sitting upon the geometry, that can possess attributes and carry out behabiors.
    - A World is a collection of Layers.  One is the minimum, but not necessarily the maximum.
    - Geometry has raw-coordinates and index-of functions designed to rapidly locate any given cell without seeking the entire landscape.
- 0.1.0 :: Geometry
    - A geometry is now defined, has optional wraps in two dimensions, can normalize coordinates, and won't instantiate if defined poorly.  It does, however, allow a 1x1 world, and there should be no means of a 0x0 world even being created.
    - That geometry allows any one cell to know about it's neighbors in three ways.  There are cardinal-slash-orthogonal neighbor up, down, left and right as well as diagonal neighbors.  These then can be combined as neighbors, implying all immediately adjacent cells.
- 0.0.0 :: Distribution skeleton
    - Basic README
    - Basic META6
    - A few basic tests


### Changed

- 0.2.0 :: Rearranged the order this project is taking aiming for a 'satisficing' usable version with the world, cells, ticks, project definition abstraction and data of
- 0.0.0 :: After a little light reading, switched over to Artistic-2.0 before this goes anywhere.

