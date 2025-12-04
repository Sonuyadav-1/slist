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
    
    @State private var title:String = ""
    @State private var isAlertShowing:Bool = false
    
    
    var body: some View {
        NavigationStack{
            List{
                ForEach(Lists)
                {
                    Lists in
                    Text(Lists.title)
                        .font(.title)
                        .fontWeight(.light)
                        .padding(.vertical, 4)
                        .swipeActions{
                            Button("Delete", role:
                                    .destructive){
                                        modelContext.delete(Lists)
                                    }
                        }
                    
                }
            }
            .navigationTitle("My List")
            .toolbar{
                ToolbarItem(placement:
                        .topBarTrailing){
                            Button{
                                isAlertShowing.toggle()
                            }label:{
                                Image(systemName:"plus")
                                    .imageScale(.large)
                            }
                        }
            }
                        .alert("Create a new list", isPresented:$isAlertShowing){
                            TextField("Enter a list", text: $title)
                            Button(){
                            modelContext.insert(Listt(title: title))
                                title = " "
                            }label: {
                                 Text("Save")
                            }
                            .disabled(title.isEmpty)
                        }
                        
            .overlay{
                if Lists.isEmpty{
                    ContentUnavailableView("My lists are not available",
                    systemImage: "plus.circle",
                    description:Text("No lists yet. Add one to get started."))
                }
            }
        }
    }
}
#Preview("Second List"){
    
        
        let container = try! ModelContainer(for: Listt.self,configurations:
            ModelConfiguration (isStoredInMemoryOnly: true))
        
  
    let ctx = container.mainContext
    ctx.insert(Listt(title: "Swift Coding Club"))
    ctx.insert(Listt(title: "Python Coding Club"))
    ctx.insert(Listt(title: "Java Coding Club"))
    
        
    return ContentView()
        .modelContainer(container)
    }



#Preview ("Main List"){
    ContentView()
        .modelContainer(for: Listt.self,inMemory: true)
}
