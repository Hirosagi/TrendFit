//
//  SelectableUserCell.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 02/10/2023.
//

import SwiftUI
import Kingfisher

struct SelectableUserCell: View {
    let viewModel: SelectableUserCellViewModel
    
    var body: some View {
        VStack {
            HStack{
                if let imageUrl = viewModel.profileImageURL{
                    KFImage((imageUrl))
                        .resizable()
                        .scaledToFill()
                        .frame(width: 48, height: 48)
                        .clipShape(Circle())
                }else{
                    Image("UserDefault")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 48, height: 48)
                        .clipShape(Circle())
                }
                
                VStack(alignment: .leading, spacing: 4){
                    Text(viewModel.fullname)
                        .font(.system(size: 14, weight: .semibold))
                    Text(viewModel.username)
                        .font(.system(size: 14))
                }
                .foregroundColor(Color("White"))
                Spacer()
                
                Image(systemName: viewModel.selectedImageName)
                    .resizable()
                    .frame(width: 20, height: 20)
                    .foregroundColor(viewModel.selectedImageForegroundColor)

            }
            .padding(.horizontal)
        }
        .padding(.top)
    }
}
