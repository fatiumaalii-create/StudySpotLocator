//
//  StudyMapView.swift
//  Study Spot
//
//  Created by apple on 16/11/2026.
//




import SwiftUI
import MapKit
import CoreLocation

extension CLLocationCoordinate2D {
    static let quietCafe = CLLocationCoordinate2D(latitude: 25.1972, longitude: 55.2744)
    static let campusLibrary = CLLocationCoordinate2D(latitude: 25.1985, longitude: 55.2774)
}

struct StudyMapView: View {
    @ObservedObject var locationManager = LocationManager()

    @State private var mapStyleName = "Standard"
    let styleNames = ["Standard", "Hybrid"]

    private var currentStyle: MapStyle {
        if mapStyleName == "Standard" {
            return .standard
        } else {
            return .hybrid
        }
    }

    var body: some View {
        VStack(spacing: 8) {

            Picker("Map Style", selection: $mapStyleName) {
                ForEach(styleNames, id: \.self) { style in
                    Text(style)
                }
            }
            .pickerStyle(SegmentedPickerStyle())
            .padding(.horizontal, 20)

            Map(interactionModes: .all) {
                Marker("Quiet Cafe", systemImage: "cup.and.saucer.fill", coordinate: .quietCafe)
                    .tint(.red)
                Marker("Campus Library", systemImage: "building.columns.fill", coordinate: .campusLibrary)
                    .tint(.red)
            }
            .mapStyle(currentStyle)

            .mapControls {
                MapUserLocationButton()
                MapCompass()
                MapPitchToggle()
            }
        }
        .navigationTitle("Map")
        .onAppear {
            locationManager.requestPermission()
        }
    }
}


class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    private let manager = CLLocationManager()

    override init() {
        super.init()
        manager.delegate = self
    }

    func requestPermission() {
        manager.requestWhenInUseAuthorization()
    }

    func locationManager(_ manager: CLLocationManager,
                         didChangeAuthorization status: CLAuthorizationStatus) {
        switch status {
        case .notDetermined:
            print("Location permission: not determined.")
        case .restricted, .denied:
            print("Location permission: denied/restricted.")
        case .authorizedWhenInUse, .authorizedAlways:
            print("Location permission: granted.")
        @unknown default:
            print("Unknown authorization status.")
        }
    }
}
