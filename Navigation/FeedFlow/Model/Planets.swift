//
//  Planets.swift
//  Navigation
//
//  Created by Artem Apokin on 26.09.2025.
//

import Foundation

let planetsUrl: String = "https://swapi.dev/api/planets/2/?format=json"

/*
"name": "Tatooine",
    "rotation_period": "23",
    "orbital_period": "304",
    "diameter": "10465",
    "climate": "arid",
    "gravity": "1 standard",
    "terrain": "desert",
    "surface_water": "1",
    "population": "200000",
    "residents": [
        "https://swapi.dev/api/people/1/",
        "https://swapi.dev/api/people/2/",
        "https://swapi.dev/api/people/4/",
        "https://swapi.dev/api/people/6/",
        "https://swapi.dev/api/people/7/",
        "https://swapi.dev/api/people/8/",
        "https://swapi.dev/api/people/9/",
        "https://swapi.dev/api/people/11/",
        "https://swapi.dev/api/people/43/",
        "https://swapi.dev/api/people/62/"
    ],
    "films": [
        "https://swapi.dev/api/films/1/",
        "https://swapi.dev/api/films/3/",
        "https://swapi.dev/api/films/4/",
        "https://swapi.dev/api/films/5/",
        "https://swapi.dev/api/films/6/"
    ],
    "created": "2014-12-09T13:50:49.641000Z",
    "edited": "2014-12-20T20:58:18.411000Z",
    "url": "https://swapi.dev/api/planets/1/"
}
 
 
 
 {
     "name": "Luke Skywalker",
     "height": "172",
     "mass": "77",
     "hair_color": "blond",
     "skin_color": "fair",
     "eye_color": "blue",
     "birth_year": "19BBY",
     "gender": "male",
     "homeworld": "https://swapi.dev/api/planets/1/",
     "films": [
         "https://swapi.dev/api/films/1/",
         "https://swapi.dev/api/films/2/",
         "https://swapi.dev/api/films/3/",
         "https://swapi.dev/api/films/6/"
     ],
     "species": [],
     "vehicles": [
         "https://swapi.dev/api/vehicles/14/",
         "https://swapi.dev/api/vehicles/30/"
     ],
     "starships": [
         "https://swapi.dev/api/starships/12/",
         "https://swapi.dev/api/starships/22/"
     ],
     "created": "2014-12-09T13:50:51.644000Z",
     "edited": "2014-12-20T21:17:56.891000Z",
     "url": "https://swapi.dev/api/people/1/"
 }
*/


struct Planet: Codable {
    var name: String
    var rotationPeriod: String
    var orbitalPeriod: String
    var diameter: String
    var climate: String
    var gravity: String
    var terrain: String
    var surfaceWater: String
    var population: String
    var residents: [String]
    var films: [String]
   // var created: Date
   // var edited: Date
    var url: String
    
    private enum CodingKeys: String, CodingKey {
        case name = "name"
        case rotationPeriod = "rotation_period"
        case orbitalPeriod = "orbital_period"
        case diameter = "diameter"
        case climate = "climate"
        case gravity = "gravity"
        case terrain = "terrain"
        case surfaceWater = "surface_water"
        case population = "population"
        
        case residents = "residents"
        case films = "films"
        
     //   case created = "created"
     //   case edited = "edited"
        case url = "url"
    }
    
}


struct Person: Codable {
    let name: String
    let height: String // Используем строку, потому что значение высоты задаётся строковым типом
    let mass: String   // Аналогично высоте, масса представлена строкой
    let hairColor: String
    let skinColor: String
    let eyeColor: String
    let birthYear: String
    let gender: String
    let homeworld: String
    let films: [String]
    let species: [String]
    let vehicles: [String]
    let starships: [String]
//    let created: Date
//    let edited: Date
    let url: String
    
    private enum CodingKeys: String, CodingKey {
        case name,
             height,
             mass,
             hairColor = "hair_color",
             skinColor = "skin_color",
             eyeColor = "eye_color",
             birthYear = "birth_year",
             gender,
             homeworld,
             films,
             species,
             vehicles,
             starships,
 //            created,
  //           edited,
             url
    }
}

