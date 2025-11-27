//
//  SegmentedControl.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 24/08/2023.
//

import SwiftUI

struct SegmentedControl: View {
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
                        .frame(width: 50, height: 25)
                        .foregroundColor(.clear)
                        .overlay(
                        Image(systemName: "photo")
                                .resizable()
                                .scaledToFit()
                                .foregroundColor(selection == 0 ? Color("Violet"): Color("Grey"))
                                )
                }
                .foregroundColor(selection == 0 ? Color("Violet"): Color("Grey"))
                .frame(minWidth: 0, maxWidth: .infinity)

                
                Button {
                    withAnimation(.easeInOut(duration: 0.5)) {
                        selection = 1
                    }

                } label: {
                    Rectangle()
                        .frame(width: 50, height: 25)
                        .foregroundColor(.clear)
                        .overlay(
                        Image(systemName: "bookmark")
                                .resizable()
                                .scaledToFit()
                                .foregroundColor(selection == 0 ? Color("Grey"): Color("Violet"))
                                )
                }
                .foregroundColor(selection == 1 ? Color("Violet"): Color("Grey"))
                .frame(minWidth: 0, maxWidth: .infinity)
            }
            Divider()
                .overlay{
                    HStack {
                        Divider()
                            .frame(width: UIScreen.main.bounds.width / 2, height: 3)
                        .background(Color("Violet"))
                    }
                    .frame(maxWidth: .infinity, alignment: selection == 0 ? .leading : .trailing)
                    .offset(y: -1)
                }
        }

    }
    
    struct SegmentedControl_Previews: PreviewProvider {
        static var previews: some View {
            SegmentedControl(selection: .constant(0))
        }
    }
}
