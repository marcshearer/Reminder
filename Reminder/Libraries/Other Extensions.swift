//
//  Other Extensions.swift
//  Reminder
//
//  Created by Marc Shearer on 01/02/2021.
//

import SwiftUI

extension CGPoint {
    
    func distance(to point: CGPoint) -> CGFloat {
        return sqrt(pow((self.x - point.x), 2) + pow((self.y - point.y), 2))
    }
    
    func offsetBy(dx: CGFloat = 0.0, dy: CGFloat = 0.0) -> CGPoint {
        return CGPoint(x: self.x + dx, y: self.y + dy)
    }
}

extension CGRect {
    
    var center: CGPoint {
        get {
            return CGPoint(x: self.midX, y: self.midY)
        }
    }

    func offsetBy(dx: CGFloat = 0.0, dy: CGFloat = 0.0) -> CGRect {
        return CGRect(x: self.minX + dx, y: self.minY + dy, width: self.width, height: self.height)
    }
    
    func offsetBy(offset: CGPoint) -> CGRect {
        return CGRect(x: self.minX + offset.x, y: self.minY + offset.y, width: self.width, height: self.height)
    }
    
    func grownBy(dx: CGFloat = 0.0, dy: CGFloat = 0.0) -> CGRect {
        return CGRect(x: self.minX - dx, y: self.minY - dy, width: self.width + (2 * dx), height: self.height + (2 * dy))
    }
}

extension CGPoint {
    
    static prefix func - (point: CGPoint) -> CGPoint {
        return CGPoint(x: -point.x, y: -point.y)
    }
}


extension Array {
    
    mutating func rotate(by rotations: Int) {
        if rotations == 0 || self.count <= 1 {
            return
        }

       let length = self.count
       let rotations = (length + rotations % length) % length

       let reversed: Array = self.reversed()
       let leftPart: Array = reversed[0..<rotations].reversed()
       let rightPart: Array = reversed[rotations..<length].reversed()
       self = leftPart + rightPart
    }
 
    func element(_ index: Int) -> Element? {
        var result: Element?
        if index >= 0 && index < self.count {
            result = self[index]
        }
        return result
    }
}

extension Dictionary {
    public static func +=(lhs: inout [Key: Value], rhs: [Key: Value]) {
        rhs.forEach({ lhs[$0] = $1})
    }
}


extension NSMutableAttributedString {
    
    static func + (left: NSMutableAttributedString, right: NSMutableAttributedString) -> NSMutableAttributedString {
        let result = NSMutableAttributedString()
        result.append(left)
        result.append(right)
        return result
    }
}

extension Float {
    func toString(places: Int, exact: Bool = false) -> String{
        let rounded = Utility.round(self, places: places)
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = places
        if exact {
            formatter.minimumFractionDigits = places
        }
        let number = NSNumber(value: rounded)
        return formatter.string(from: number)!
    }
}

extension Decimal {
    func toString(places: Int) -> String {
        return "\(self)"
    }
}

extension Int {
    var sign: Int {
        return (self == 0 ? 0 : (self > 0 ? 1 : -1))
    }
    
    func toString() -> String {
        return "\(self)"
    }
}

extension View {
    /// Applies the given transform if the given condition evaluates to `true`.
    /// - Parameters:
    ///   - condition: The condition to evaluate.
    ///   - transform: The transform to apply to the source `View`.
    /// - Returns: Either the original `View` or the modified `View` if the condition is `true`.
    @ViewBuilder func `if`<Content: View>(_ condition: @autoclosure () -> Bool, transform: (Self) -> Content) -> some View {
        if condition() {
            transform(self)
        } else {
            self
        }
    }
}

extension NSObject {
    
    class func sort(_ first: NSObject, _ second: NSObject, sortKeys: [(value: String, direction: SortDirection)]) -> Bool {
        // Returns true if the first record is less than the second on the sort criteria
        var sign: [Int: Int] = [:]
        var result = false
        for (index, key) in sortKeys.enumerated() {
            if let firstValue = first.value(forKey: key.value) as? Float, let secondValue = second.value(forKey: key.value) as? Float {
                // Also handles Ints and Bools
                sign[index] = (firstValue == secondValue ? 0 : firstValue < secondValue ? -1 : 1) * (key.direction == .descending ? -1 : 1)
            } else if let firstValue = first.value(forKey: key.value) as? String, let secondValue = second.value(forKey: key.value) as? String {
                sign[index] = (firstValue == secondValue ? 0 : firstValue < secondValue ? -1 : 1) * (key.direction == .descending ? -1 : 1)
            } else {
                fatalError("This type is not supported")
            }
        }
        for index in 0..<sortKeys.count {
            if sign[index] == 0 {
                // Equal - look at next level
            } else if sign[index] ?? 0 > 0 {
                // First > Second - return false
                result = false
                break
            } else {
                // First < Second - return true
                result = true
                break
            }
        }
        return result
    }
}

#if canImport(AppKit)
extension Color {
    
    var rgbValue: Int {
        return (((Int(NSColor(self).redComponent) * 256) + Int(NSColor(self).greenComponent)) * 256) + Int(NSColor(self).blueComponent)
    }
    
    var excelValue: Int {
        return (((Int(NSColor(self).blueComponent) * 256) + Int(NSColor(self).greenComponent)) * 256) + Int(NSColor(self).redComponent)
    }
    
}
#endif
