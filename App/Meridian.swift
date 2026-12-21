import SwiftUI
import MapKit

extension Point {
    var coordinate: CLLocationCoordinate2D { .init(latitude: lat, longitude: lon) }
    var camera: MapCameraPosition {
        .region(.init(center: coordinate, latitudinalMeters: 3200, longitudinalMeters: 3200))
    }
}

@main
struct Meridian: App {
    var body: some Scene { WindowGroup { Explorer() } }
}

struct Explorer: View {
    @State private var model = Simulation()
    @State private var camera = Point.start.camera
    @State private var editing = false
    @State private var satellite = false
    private let ocean = Color(red: 0.02, green: 0.36, blue: 0.34)

    var body: some View {
        NavigationStack {
            MapReader { proxy in
                Map(position: $camera, interactionModes: [.pan, .zoom]) {
                    if let p = model.active, p != model.selected {
                        Marker("Active", systemImage: "location.fill", coordinate: p.coordinate)
                            .tint(ocean)
                    }
                    Marker(model.selected == model.active ? "Active" : "Selected",
                           coordinate: model.selected.coordinate)
                        .tint(model.selected == model.active ? ocean : Color.indigo)
                }
                .mapStyle(satellite ? .hybrid : .standard)
                .onTapGesture { location in
                    if let c = proxy.convert(location, from: .local) {
                        model.selected = Point(lat: c.latitude, lon: c.longitude)
                    }
                }
            }
            .navigationTitle("Meridian")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Reset") {
                        model.reset()
                        camera = Point.start.camera
                        satellite = false
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        satellite.toggle()
                    } label: {
                        Image(systemName: satellite ? "map" : "globe.americas.fill")
                    }.accessibilityLabel("Switch map style")
                }
            }
            .safeAreaInset(edge: .bottom, spacing: 0) {
                VStack(alignment: .leading, spacing: 14) {
                    Label("In-app simulation only", systemImage: "scope")
                        .font(.subheadline.bold()).foregroundStyle(ocean)
                    Button { editing = true } label: {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Tap the map or edit coordinates").font(.caption)
                                    .foregroundStyle(.secondary)
                                Text(model.selected.label).font(.headline.monospacedDigit())
                            }
                            Spacer()
                            Image(systemName: "pencil.circle").font(.title2)
                        }.contentShape(Rectangle())
                    }.buttonStyle(.plain)
                    if let active = model.active {
                        Button {
                            model.selected = active
                            camera = active.camera
                        } label: {
                            Label("Active · \(active.label)", systemImage: "location.fill")
                                .font(.subheadline.monospacedDigit())
                        }
                    }
                    Button {
                        model.apply()
                        camera = model.selected.camera
                    } label: {
                        Text(model.active == model.selected ? "Simulation active" : "Simulate here")
                            .fontWeight(.semibold).frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent).controlSize(.large)
                    .disabled(model.active == model.selected)
                }
                .padding().background(.regularMaterial)
            }
            .sheet(isPresented: $editing) {
                CoordinateEditor(point: model.selected) { point in
                    model.selected = point
                    camera = point.camera
                }
            }
        }.tint(ocean).preferredColorScheme(.light)
    }
}

struct CoordinateEditor: View {
    @Environment(\.dismiss) private var dismiss
    @State private var lat: String
    @State private var lon: String
    let onPick: (Point) -> Void

    init(point: Point, onPick: @escaping (Point) -> Void) {
        _lat = State(initialValue: String(point.lat))
        _lon = State(initialValue: String(point.lon))
        self.onPick = onPick
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Latitude · −90 to 90") {
                    TextField("Latitude", text: $lat).keyboardType(.numbersAndPunctuation)
                }
                Section("Longitude · −180 to 180") {
                    TextField("Longitude", text: $lon).keyboardType(.numbersAndPunctuation)
                }
                if let p = Point.parse(lat, lon) {
                    Button("Select on map") { onPick(p); dismiss() }
                } else {
                    Text("Enter two numbers within the ranges above.").foregroundStyle(.red)
                }
            }
            .navigationTitle("Coordinates")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}
