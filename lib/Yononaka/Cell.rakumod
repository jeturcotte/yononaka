#| This class represents a cell or patch, sitting upon the simulation's geometry, and can possess various properties and run various behaviors.
unit class Yononaka::Cell;

#| The x-coordinate of the cell within the simulation's geometry.
has Int $.x is required;

#| The y-coordinate of the cell within the simulation's geometry.
has Int $.y is required;

#| The layer to which the cell belongs within the simulation's geometry ( optional )
has $.layer;


#| Each cell will have a number of neighboring cells within its layer .. though this can vary in number according to whether the layer's geometry wraps around its edges
method neighbors {

  return () unless $!layer.defined;
  return self.layer.neighbors( self );

}


#| Return the diagonally adjacent neighbors of the cell
method diagonal-neighbors {

  return () unless $!layer.defined;
  return self.layer.diagonal-neighbors( self );

}


#| Return the orthogonally adjacent neighbors of the cell
method orthogonal-neighbors {

  return () unless $!layer.defined;
  return self.layer.orthogonal-neighbors( self );

}
