//
//  ContentView.swift
//  slist
//
//  Created by Student on 03/12/2025.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    //
    @Environment(\.modelContext)
    private var modelContext
    
    @Query private var Lists:[Listt]
    
    
    var body: some View {
        NavigationStack{
            List{
                ForEach(Lists)
                {
                    Lists in
                    Text(Lists.title)
                }
            }
            .navigationTitle("My List")
            .toolbar{
                ToolbarItem(placement:
                        .topBarTrailing){
                            Button{
                                
                            }label:{
                                Image(systemName:"plus")
                            }
                        }
            }
            .overlay{
                if Lists.isEmpty{
                    ContentUnavailableView("My lists are not available",
                    systemImage: "heart.circle",
                    description:Text("No lists yet. Add one to get started."))
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
