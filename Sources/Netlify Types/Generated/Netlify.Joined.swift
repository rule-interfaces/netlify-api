public import Form

extension Netlify {
    public struct Joined<Element: Hashable & Sendable & Form::Form.Coded>: Hashable, Sendable, ExpressibleByArrayLiteral {
        public var elements: [Element]

        public init(_ elements: [Element]) { self.elements = elements }

        public init(arrayLiteral elements: Element...) { self.elements = elements }
    }
}

extension Netlify.Joined: Form::Form.Coded {
    public struct Fields: Form::Form.Coding, Hashable, Sendable {
        public init() {}
    }

    public static var fields: Fields { Fields() }
}

extension Netlify.Joined.Fields {
    public typealias Input = Form::Form.Node
    public typealias Output = Netlify.Joined<Element>
    public typealias Buffer = Form::Form.Node
    public typealias Failure = Form::Form.Error

    public var shape: Form::Form.Shape {
        var trail = Form::Form.Shape.Trail()
        return shape(in: &trail)
    }

    public func shape(in trail: inout Form::Form.Shape.Trail) -> Form::Form.Shape { .array(Element.fields.shape(in: &trail), .joined(by: ",")) }

    public func parse(_ input: inout Form::Form.Node) throws(Form::Form.Error) -> Netlify.Joined<Element> {
        guard case .value(let text) = input else { throw .shape(path: [], expected: "a list joined by commas") }
        let parts = text.split(separator: ",")
        var elements: [Element] = []
        elements.reserveCapacity(parts.count)
        for part in parts {
            var node = Form::Form.Node.value(String(part))
            elements.append(try Element.fields.parse(&node))
        }
        return .init(elements)
    }

    public func serialize(_ output: borrowing Netlify.Joined<Element>, into buffer: inout Form::Form.Node) throws(Form::Form.Error) {
        var text = ""
        var isFirst = true
        for element in output.elements {
            var written = Form::Form.Node.empty
            try Element.fields.serialize(element, into: &written)
            guard case .value(let part) = written else { throw .shape(path: [], expected: "a single value") }
            if !isFirst { text += "," }
            text += part
            isFirst = false
        }
        buffer = isFirst ? .empty : .value(text)
    }
}
