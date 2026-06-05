//
//  ContentView.swift
//  CovidXrayApp
//
//  Created by Yiğithan Özdemir on 23.05.2026.
//

import SwiftUI
import PhotosUI

struct PredictView: View {
    @State private var selectedItem: PhotosPickerItem?
    @State private var selectedImageData: Data?

    @State private var trueLabel: String?
    @State private var prediction: String?
    @State private var confidence: Double?
    @State private var isLoading = false
    @State private var errorMessage: String?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 22) {

                    headerView
                    imagePreview

                    PhotosPicker(
                        selection: $selectedItem,
                        matching: .images
                    ) {
                        Label("Röntgen Görüntüsü Seç", systemImage: "photo")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)

                    Button {
                        Task {
                            trueLabel = nil
                            await predict()
                        }
                    } label: {
                        if isLoading {
                            ProgressView()
                                .frame(maxWidth: .infinity)
                        } else {
                            Label("Tahmin Yap", systemImage: "waveform.path.ecg")
                                .frame(maxWidth: .infinity)
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(selectedImageData == nil || isLoading)

                    Button {
                        Task {
                            await randomTest()
                        }
                    } label: {
                        Label("Rastgele Test Yap", systemImage: "shuffle")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                    .disabled(isLoading)

                    resultView

                    Spacer()
                }
                .padding()
            }
            .navigationTitle("COVID X-Ray")
            .onChange(of: selectedItem) { _, newItem in
                Task {
                    if let data = try? await newItem?.loadTransferable(type: Data.self) {
                        selectedImageData = data
                        trueLabel = nil
                        prediction = nil
                        confidence = nil
                        errorMessage = nil
                    }
                }
            }
        }
    }

    private var headerView: some View {
        VStack(spacing: 8) {
            Image(systemName: "lungs.fill")
                .font(.system(size: 54))
                .foregroundStyle(.red)

            Text("COVID Röntgen Tespit Sistemi")
                .font(.title2.bold())
                .multilineTextAlignment(.center)

            Text("Göğüs röntgeni görüntüsünü yükleyerek COVID / NORMAL tahmini alabilirsiniz.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(.top, 20)
    }

    private var imagePreview: some View {
        Group {
            if let selectedImageData,
               let uiImage = UIImage(data: selectedImageData) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFit()
                    .frame(maxHeight: 280)
                    .clipShape(RoundedRectangle(cornerRadius: 18))
                    .shadow(radius: 8)
            } else {
                RoundedRectangle(cornerRadius: 18)
                    .fill(Color.gray.opacity(0.15))
                    .frame(height: 240)
                    .overlay {
                        VStack(spacing: 10) {
                            Image(systemName: "photo.badge.plus")
                                .font(.system(size: 42))
                                .foregroundStyle(.secondary)

                            Text("Henüz görüntü seçilmedi")
                                .foregroundStyle(.secondary)
                        }
                    }
            }
        }
    }

    private var resultView: some View {
        VStack(spacing: 12) {
            if let prediction {
                VStack(spacing: 10) {
                    Text("Tahmin Sonucu")
                        .font(.headline)

                    Text(prediction)
                        .font(.largeTitle.bold())
                        .foregroundStyle(prediction == "COVID" ? .red : .green)

                    if let confidence {
                        Text(String(format: "COVID Olasılığı: %.2f%%", confidence))
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }

                    if let trueLabel {
                        Divider()

                        Text("Gerçek Sınıf: \(trueLabel)")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        Text(prediction == trueLabel ? "Sonuç: Doğru" : "Sonuç: Yanlış")
                            .font(.headline)
                            .foregroundStyle(prediction == trueLabel ? .green : .red)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.gray.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 18))
            }

            if let errorMessage {
                Text(errorMessage)
                    .foregroundStyle(.red)
                    .font(.footnote)
                    .multilineTextAlignment(.center)
                    .padding()
            }
        }
    }

    private func predict() async {
        guard let selectedImageData else { return }

        isLoading = true
        errorMessage = nil

        do {
            let response = try await ApiClient.shared.predict(imageData: selectedImageData)
            prediction = response.label
            confidence = response.confidence
        } catch {
            errorMessage = "Tahmin alınamadı. Flask /predict API çalışıyor mu kontrol et."
        }

        isLoading = false
    }

    private func randomTest() async {
        let covidItems = (1...25).map { ("COVID-\($0)", "COVID") }
        let normalItems = (1...25).map { ("Normal-\($0)", "NORMAL") }

        let allItems = covidItems + normalItems

        guard let item = allItems.randomElement(),
              let uiImage = UIImage(named: item.0),
              let data = uiImage.jpegData(compressionQuality: 0.95) else {
            errorMessage = "Rastgele test görseli bulunamadı. Assets içinde COVID-1...COVID-25 ve normal-1...normal-25 olduğundan emin ol."
            return
        }

        selectedImageData = data
        trueLabel = item.1
        prediction = nil
        confidence = nil
        errorMessage = nil

        await predict()
    }
}

#Preview {
    PredictView()
}
