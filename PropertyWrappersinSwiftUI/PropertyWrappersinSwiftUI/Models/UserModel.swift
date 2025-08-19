//
//  UserModel.swift
//  PropertyWrappers
//
//  Created by Mac on 18/08/25.
//

import Foundation
class User:ObservableObject{
    
  @Published var name:String = String()
}


class CounterModel:ObservableObject{
    
    @Published var count:Int = Int()
    
}


class stateObjectUser:ObservableObject{
  @Published  var counter:Int = 5
}
