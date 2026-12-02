#| This class produces a layer of cells
unit class Yononaka::Layer;

#| A layer consists of cells that sit atop the simulation's geometry
use Yononaka::Geometry;
use Yononaka::Cell;

has Yononaka::Geometry $.geometry is required;
has Yononaka::Cell:U $.type is required;
has @!cells;

#| Get the cells in the layer
method cells {
  @!cells
}

#| Set up the cells for the layer based on the geometry
submethod TWEAK {

  my $geom = $!geometry;
  my $type = $!type;

  for $geom.min-x .. $geom.max-x -> $x {
    for $geom.min-y .. $geom.max-y -> $y {
      @!cells.push: $type.new( x => $x, y => $y, layer => self );
    }
  }

}
