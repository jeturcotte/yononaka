#| This class produces a layer of cells
unit class Yononaka::Layer;

#| A layer consists of cells that sit atop the simulation's geometry
use Yononaka::Geometry;
use Yononaka::Cell;

has Yononaka::Geometry $.geometry is required;
has Yononaka::Cell:U $.type = Yononaka::Cell;
has @!cells;


#| Get the cells in the layer
method cells {

  @!cells

}


#| Return any one cell by its coordinates
method cell ( Int $x, Int $y ) {

  my $index = $!geometry.index-of( $x, $y );
  return unless $index.defined;
  return @!cells[$index];

}


#| Set up the cells for the layer based on the geometry
submethod TWEAK {

  my $geom = $!geometry;
  my $type = $!type;

  for $geom.raw-coordinates -> ( $x, $y ) {
    @!cells.push: $type.new( x => $x, y => $y, layer => self );
  }

}
