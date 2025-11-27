//
//  NotificationView.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 01/11/2023.
//

import SwiftUI

struct NotificationView: View {
    @ObservedObject var viewModel = NotificationViewModel()
    
    var body: some View {
        if #available(iOS 16.0, *) {
            NavigationStack {
                ScrollView{
                    LazyVStack(spacing: 20){
                        ForEach(viewModel.notifications) { notification in
                            NotificationCell(viewModel:  NotificationCellViewModel(notification: notification))
                        }
                    }
                }
                .navigationTitle("Notifications")
                .refreshable {
                    viewModel.fechNotifications()
                }
                .onAppear{
                    viewModel.fechNotifications()
                }
            }
        } else {
            // Fallback on earlier versions
        }
    }
}

struct NotificationView_Previews: PreviewProvider {
    static var previews: some View {
        NotificationView()
    }
}
