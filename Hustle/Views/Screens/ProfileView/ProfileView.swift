//
//  ProfileView.swift
//  Hustle
//
//  Created by Denis Arsenault on 5/19/25.
//

import SwiftUI
import CloudKit
import PhotosUI

@MainActor
struct ProfileView: View {
    
    @State private var viewModel = ProfileViewModel()
    @FocusState private var focusedTextField: ProfileTextField?
    
    enum ProfileTextField {
        case firstName, lastName, companyName, bio
    }
    
    var body: some View {
        ZStack {
            VStack {
                HStack(spacing: 16) {
                    ProfileImageView(viewModel: viewModel)
                    
                    VStack(spacing: 1) {
                        TextField("First Name", text: $viewModel.firstName)
                            .profileNameStyle()
                            .focused($focusedTextField, equals: .firstName)
                            .onSubmit { focusedTextField = .lastName }
                            .submitLabel(.next)
                        
                        TextField("Last Name", text: $viewModel.lastName)
                            .profileNameStyle()
                            .focused($focusedTextField, equals: .lastName)
                            .onSubmit { focusedTextField = .companyName }
                            .submitLabel(.next)
                        
                        TextField("Company Name", text: $viewModel.companyName)
                            .focused($focusedTextField, equals: .companyName)
                            .onSubmit { focusedTextField = .bio }
                            .submitLabel(.next)
                    }
                    .padding(.trailing, 16)
                }
                .padding(.vertical)
                .background(Color(.secondarySystemBackground), in: .rect(cornerRadius: 24, style: .continuous))
                .padding(.horizontal)
                
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        CharactersRemainView(currentCount: viewModel.bio.count)
                            .offset(x: 14)
                            .accessibilityAddTraits(.isHeader)
                        Spacer()
                        
                        if viewModel.isCheckedIn {
                            Button {
                                viewModel.checkOut()
                            } label: {
                                CheckOutButton()
                            }
                            .disabled(viewModel.isLoading)
                        }
                    }

                    TextField("Enter your bio", text: $viewModel.bio, axis: .vertical)
                        .textFieldStyle(.roundedBorder)
                        .lineLimit(4...6)
                        .focused($focusedTextField, equals: .bio)
                        .accessibilityHint(Text("This TextField is for your bio and has a 100 character maximum."))
                        .padding(8)
                        .overlay {
                            RoundedRectangle(cornerRadius: 24, style: .continuous)
                                .stroke(.gray.opacity(0.5), lineWidth: 1)
                        }
                }
                .padding(20)

                Button(viewModel.buttonTitle) {
                    viewModel.determineButtonAction()
                }
                .buttonStyle(.glassProminent)
                .tint(.brandPrimary)

                Spacer()
            }
            .toolbar {
                ToolbarItemGroup(placement: .keyboard) {
                    Button(role: .close) { focusedTextField = nil }
                }
            }
            
            if viewModel.isLoading { LoadingView() }
        }
        .navigationTitle("Profile")
        .ignoresSafeArea(.keyboard)
        .task {
            viewModel.getProfile()
            viewModel.getCheckedInStatus()
        }
        .alert(item: $viewModel.alertItem, content: { $0.alert })
    }
}

#Preview {
    NavigationStack { ProfileView() }
}


fileprivate struct NameBackgroundView: View {
    var body: some View {
        Color(.secondarySystemBackground)
            .frame(height: 130)
            .clipShape(.rect(cornerRadius: 12))
            .padding(.horizontal)
    }
}


fileprivate struct ProfileImageView: View {

    var viewModel: ProfileView.ProfileViewModel
    @State private var selectedImage: PhotosPickerItem?

    var body: some View {
        ZStack(alignment: .bottom) {
            AvatarView(image: viewModel.avatar, size: 84)

            PhotosPicker(selection: $selectedImage, matching: .images) {
                Image(systemName: "square.and.pencil")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 14, height: 14)
                    .foregroundStyle(.white)
                    .padding(.bottom, 6)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityAddTraits(.isButton)
        .accessibilityLabel(Text("Profile Photo"))
        .accessibilityHint(Text("Opens the iPhone's photo picker"))
        .padding(.leading, 12)
        .onChange(of: selectedImage) { _, _ in
            Task {
                if let pickerItem = selectedImage, 
                    let data = try? await pickerItem.loadTransferable(type: Data.self) {
                    if let image = UIImage(data: data) {
                        viewModel.avatar = image
                    }
                }
            }
        }
    }
}

fileprivate struct CharactersRemainView: View {
    var currentCount: Int
    private var remaining: Int { 100 - currentCount }

    var body: some View {
        Text("Bio: \(Text("\(remaining)").bold().foregroundStyle(currentCount <= 100 ? .brandPrimary : .pink)) Characters Remain")
            .font(.callout)
            .foregroundStyle(.secondary)
    }
}

struct CheckOutButton: View {
    
    var body: some View {
        Label("Check Out", systemImage: "mappin.and.ellipse")
            .font(.system(size: 12, weight: .semibold))
            .foregroundStyle(.white)
            .padding(10)
            .frame(height: 28)
            .background(Color.grubRed, in: .capsule)
            .accessibilityLabel(Text("Check out of current location"))
    }
}
