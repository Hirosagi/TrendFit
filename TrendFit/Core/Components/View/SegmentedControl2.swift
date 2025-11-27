//
//  SegmentedControl2.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 02/09/2023.
//

import SwiftUI

struct SegmentedControl2: View {
    @Binding var selection: Int
    var body: some View {
        VStack(spacing: 5){
            HStack{
                Button {
                    withAnimation(.easeInOut(duration: 0.5)) {
                        selection = 0
                    }
                    
                } label: {
                    Rectangle()
                        .frame(width: 80, height: 25)
                        .foregroundColor(.clear)
                        .overlay(
                        Text("Following")
                                .foregroundColor(selection == 0 ? Color("Violet"): Color("Grey"))
                                )
                }
                .foregroundColor(selection == 0 ? Color("Violet"): Color(.white))
                .frame(minWidth: 0, maxWidth: .infinity)
                
                
                Button {
                    withAnimation(.easeInOut(duration: 0.5)) {
                        selection = 1
                    }
                    
                } label: {
                    Rectangle()
                        .frame(width: 80, height: 25)
                        .foregroundColor(.clear)
                        .overlay(
                        Text("For you")
                                .foregroundColor(selection == 0 ? Color("Grey"): Color("Violet"))
                                )
                }
                .foregroundColor(selection == 1 ? Color("Violet"): Color(.white))
                .frame(minWidth: 0, maxWidth: .infinity)
            }
            Divider()
                .padding(.horizontal)
                .overlay{
                    HStack {
                        Divider()
                            .frame(width: UIScreen.main.bounds.width / 2 - 40, height: 3)
                            .background(Color("Violet"))
                    }
                    .frame(maxWidth: .infinity, alignment: selection == 0 ? .leading : .trailing)
                    .offset(y: -1)
                    .padding(.horizontal)
                }
        }
    }
}

struct SegmentedControl2_Previews: PreviewProvider {
    static var previews: some View {
        SegmentedControl2(selection: .constant(0))
    }
}
