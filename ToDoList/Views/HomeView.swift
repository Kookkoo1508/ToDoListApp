//
//  HomeView.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 29/7/2568 BE.
//
import SwiftUI

struct HomeView: View {
    @ObservedObject var viewModel: TaskViewModel
    @Binding var path: NavigationPath
    
    @State private var taskCountToday: Int = 0
    @State private var selectedDate = Date()
    @State private var shouldRefreshTasks = false
    
    var body: some View {
        NavigationStack(path: $path) {
            ZStack {
                Color(red: 0.87, green: 0.95, blue: 0.87)
                    .ignoresSafeArea()
                
                VStack(spacing: 16) {
                    // 📅 Card: Date Picker + Task Summary
                    VStack(alignment: .leading, spacing: 12) {
                        DateSelectorView(selectedDate: $selectedDate)
                            .onChange(of: selectedDate) {
                                refreshTaskData(for: selectedDate)
                            }
                        
                        HStack {
                            Image(systemName: "chart.bar.fill")
                                .foregroundColor(.blue)
                            Text("วันนี้มี \(taskCountToday) งาน")
                                .font(.subheadline)
                                .foregroundColor(.black)
                            Spacer()
                        }
                    }
                    .padding(15)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(red: 0.85, green: 0.93, blue: 1.0))
                            .shadow(color: .gray.opacity(0.1), radius: 4, x: 0, y: 2)
                    )
                    .padding(.horizontal)
                    
                    // 📋 Card: Task List
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Image(systemName: "checklist")
                                .foregroundColor(.blue)
                            Text("งานที่ต้องทำ")
                                .font(.headline)
                                .foregroundColor(.blue)
                            Spacer()
                        }
                        .padding(15)
                        .background(
                            Capsule()
                                .fill(Color(red: 0.85, green: 0.93, blue: 1.0))
                                .shadow(color: .gray.opacity(0.1), radius: 4, x: 0, y: 2)
                        )
                        .padding(.horizontal)
                        
                        List {
                            if viewModel.tasks.isEmpty {
                                HStack {
                                    Image(systemName: "zzz")
                                        .foregroundColor(.orange)
                                    Text("ยังไม่มีงานที่ต้องทำ")
                                        .foregroundColor(.gray)
                                        .fontWeight(.medium)
                                    Spacer()
                                }
                                .padding()
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color(red: 0.85, green: 0.93, blue: 1.0))
                                )
                                .padding(.horizontal)
                                .transition(.move(edge: .top).combined(with: .opacity))
                                .listRowInsets(EdgeInsets(top: 8, leading: 0, bottom: 8, trailing: 0))
                                .listRowBackground(Color.clear)
                            } else {
                                ForEach(viewModel.indexedTasks) { indexed in
                                    TaskRowView(
                                        task: indexed.task,
                                        index: indexed.index,
                                        total: indexed.total,
                                        onToggle: { viewModel.toggleTask(indexed.task) },
                                        onDelete: { viewModel.deleteTask(indexed.task) }
                                    )
                                    .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                                    .listRowBackground(Color.clear)
                                }
                            }
                        }
                        .listStyle(.plain)
                        .scrollContentBackground(.hidden)
                        .refreshable {
                            await viewModel.refreshTasks()
                            selectedDate = Date()
                            refreshTaskData(for: selectedDate)
                        }
                    }
                    .padding(.top, 4)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        path.append(Route.record)
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 30))
                    }
                }
                ToolbarItem(placement: .principal) {
                    Text("รายการที่ตั้งใจทำ")
                        .font(.headline)
                        .foregroundColor(.black)
                }
            }
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .record:
                    VoiceTaskRecordView(viewModel: viewModel, path: $path)
                case .preview(let transcript):
                    VoiceTaskPreviewView(
                        transcript: transcript,
                        viewModel: viewModel,
                        path: $path,
                        dueDate: $selectedDate,
                        shouldRefreshTasks: $shouldRefreshTasks
                    )
                }
            }
            .onAppear {
                refreshTaskData(for: selectedDate)
            }
            .onChange(of: shouldRefreshTasks) {
                if shouldRefreshTasks {
                    refreshTaskData(for: selectedDate)
                    shouldRefreshTasks = false
                }
            }
        }
    }
    
    private func refreshTaskData(for date: Date) {
        viewModel.loadTasks(for: date)
        viewModel.countTasks(for: date) { count in
            taskCountToday = count
        }
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView(viewModel: TaskViewModel(), path: .constant(NavigationPath()))
    }
}



//struct HomeView_Previews: PreviewProvider {
//    static var previews: some View {
//        NavigationStack {
//            HomeView(viewModel: TaskViewModel(), path: .constant(NavigationPath()))
//        }
//    }
//}
//
//#Preview {
//    HomeView(viewModel: TaskViewModel(), path: .constant(NavigationPath()))
//}
