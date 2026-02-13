//
//  GoalSetterSheet.swift
//  Sit-ups-Counter
//
//  Created by Riptik Jhajhria on 13/02/26.
//

import SwiftUI

struct GoalSetterSheet: View {

    @ObservedObject var viewModel: CameraViewModel
    @Environment(\.dismiss) private var dismiss

    private let presets = [10, 20, 30, 40, 50, 75, 100]

    private let accentBlue     = Color(red: 0.18, green: 0.46, blue: 0.98)
    private let accentBlueSoft = Color(red: 0.18, green: 0.46, blue: 0.98).opacity(0.12)
    private let pageBG         = Color(red: 0.96, green: 0.97, blue: 1.00)

    var body: some View {
        NavigationStack {
            ZStack {
                pageBG.ignoresSafeArea()

                VStack(spacing: 32) {

                    // Rep counter display
                    VStack(spacing: 8) {
                        Text("\(viewModel.goalReps)")
                            .font(.system(size: 80, weight: .black, design: .rounded))
                            .foregroundStyle(accentBlue)
                            .contentTransition(.numericText())
                            .animation(.spring(response: 0.3), value: viewModel.goalReps)

                        Text("REPS GOAL")
                            .font(.system(size: 12, weight: .bold))
                            .tracking(3)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 28)
                    .background(accentBlueSoft)
                    .clipShape(RoundedRectangle(cornerRadius: 24))

                    // Stepper
                    HStack(spacing: 0) {
                        stepperButton(icon: "minus", action: { if viewModel.goalReps > 1 { viewModel.goalReps -= 1 } })
                        Spacer()
                        Text("Adjust Goal")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(.secondary)
                        Spacer()
                        stepperButton(icon: "plus", action: { if viewModel.goalReps < 500 { viewModel.goalReps += 1 } })
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 16)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 18))
                    .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 3)

                    // Quick presets
                    VStack(alignment: .leading, spacing: 12) {
                        Text("QUICK PRESETS")
                            .font(.system(size: 11, weight: .bold))
                            .tracking(2)
                            .foregroundStyle(.secondary)
                            .padding(.horizontal, 4)

                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                            ForEach(presets, id: \.self) { preset in
                                Button {
                                    withAnimation(.spring(response: 0.3)) {
                                        viewModel.goalReps = preset
                                    }
                                } label: {
                                    Text("\(preset)")
                                        .font(.system(size: 15, weight: .bold, design: .rounded))
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 12)
                                        .background(viewModel.goalReps == preset ? accentBlue : Color.white)
                                        .foregroundStyle(viewModel.goalReps == preset ? .white : accentBlue)
                                        .clipShape(RoundedRectangle(cornerRadius: 12))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 12)
                                                .stroke(accentBlue.opacity(0.3), lineWidth: 1)
                                        )
                                        .shadow(color: viewModel.goalReps == preset ? accentBlue.opacity(0.3) : .clear,
                                                radius: 6, x: 0, y: 3)
                                }
                                .animation(.spring(response: 0.2), value: viewModel.goalReps)
                            }
                        }
                    }

                    Spacer()

                    // Confirm button
                    Button {
                        dismiss()
                    } label: {
                        Text("Set Goal")
                            .font(.system(size: 16, weight: .bold))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(accentBlue)
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                            .shadow(color: accentBlue.opacity(0.35), radius: 10, x: 0, y: 4)
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 8)
                .padding(.bottom, 32)
            }
            .navigationTitle("Set Your Goal")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(accentBlue)
                }
            }
        }
        .presentationDetents([.medium])
        .presentationCornerRadius(28)
    }

    @ViewBuilder
    private func stepperButton(icon: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            ZStack {
                Circle()
                    .fill(accentBlueSoft)
                    .frame(width: 44, height: 44)
                Image(systemName: icon)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(accentBlue)
            }
        }
    }
}