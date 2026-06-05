//
//  ContentView.swift
//  CovidXrayApp
//
//  Created by Yiğithan Özdemir on 23.05.2026.
//
import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Ana Sayfa", systemImage: "house.fill")
                }

            PredictView()
                .tabItem {
                    Label("Tahmin", systemImage: "waveform.path.ecg")
                }

            ModelView()
                .tabItem {
                    Label("Model", systemImage: "brain.head.profile")
                }

            AboutView()
                .tabItem {
                    Label("Hakkında", systemImage: "info.circle.fill")
                }

            TechnologyView()
                .tabItem {
                    Label("Teknoloji", systemImage: "cpu.fill")
                }
        }
        .tint(.red)
    }
}

#Preview {
    ContentView()
}
