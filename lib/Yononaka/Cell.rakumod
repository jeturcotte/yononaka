#| This class represents a cell or patch, sitting upon the simulation's geometry, and can possess various properties and run various behaviors.
unit class Yononaka::Cell;

#| The x-coordinate of the cell within the simulation's geometry.
has Int $.x is required;

#| The y-coordinate of the cell within the simulation's geometry.
has Int $.y is required;