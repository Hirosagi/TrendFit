//
//  ReportViewModel.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 02/11/2023.
//

import Foundation

class ReportViewModel: ObservableObject{
    @Published var report = ""
    
    func reportPost(post: Post){
        NotificationViewModel.uploadReport(type: .signaler, post: post, report: report)
    }
}
