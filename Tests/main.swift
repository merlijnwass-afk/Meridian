import Foundation
precondition(Point.parse(" -90", "180") == Point(lat: -90, lon: 180))
precondition(Point.parse("90", "-180") != nil)
precondition(Point.parse("52,3676", "4.9041") == .start)
for bad in ["", "NaN", "inf", "91", "-91", "x"] {
    precondition(Point.parse(bad, "0") == nil)
}
precondition(Point.parse("0", "180.01") == nil)
var sim = Simulation()
sim.apply()
sim.selected = Point(lat: 0, lon: 0)
precondition(sim.active == .start)
sim.apply()
precondition(sim.active == sim.selected)
sim.reset()
precondition(sim.active == nil && sim.selected == .start)
print("Model checks passed")
