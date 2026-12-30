--- @meta

// I might try to PR a fix for this upstream to glua-api-snippets! For now this will give us the typing stuff we want

--- @class Angle
--- @field __add fun(self: Angle, other: Angle): Angle
--- @field __sub fun(self: Angle, other: Angle): Angle
--- @field __mul fun(self: Angle, multiplier: number): Angle
--- @field __div fun(self: Angle, divisor: number): Angle
--- @field __unm fun(self: Angle): Angle
--- @field __tostring fun(self: Angle): string

--- @class Vector
--- @field __add fun(self: Vector, other: Vector): Vector
--- @field __sub fun(self: Vector, other: Vector): Vector
--- @field __mul fun(self: Vector, multiplier: number|Vector): Vector
--- @field __div fun(self: Vector, divisor: number|Vector): Vector
--- @field __unm fun(self: Vector): Vector
--- @field __tostring fun(self: Vector): string

--- @class Color
--- @field __tostring fun(self: Color): string

--- @class ConVar
--- @field __tostring fun(self: ConVar): string

--- @class File
--- @field __gc fun(self: File)
--- @field __tostring fun(self: File): string
