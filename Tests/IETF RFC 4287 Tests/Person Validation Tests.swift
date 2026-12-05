import Foundation
import IETF_RFC_2822
import Testing

@testable import IETF_RFC_4287

enum `Person Validation Tests` {}

extension `Person Validation Tests` {
    @Suite
    struct `Person Email Validation` {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}
    }
}

extension `Person Validation Tests`.`Person Email Validation`.Unit {
    @Test
    func `Person with valid email succeeds`() throws {
        let email = try IETF.RFC.`2822`.AddrSpec(ascii: "john@example.com".utf8.map { Byte($0) })
        let person = IETF.RFC.`4287`.Person(name: "John Doe", uri: nil, email: email)

        #expect(person.name == "John Doe")
        #expect(person.email?.description == "john@example.com")
    }

    @Test
    func `Person with nil email succeeds`() {
        let person = IETF.RFC.`4287`.Person(name: "Jane Doe", uri: nil, email: nil)

        #expect(person.name == "Jane Doe")
        #expect(person.email == nil)
    }

    @Test
    func `Person with URI and email`() throws {
        let email = try IETF.RFC.`2822`.AddrSpec(ascii: "contact@example.org".utf8.map { Byte($0) })
        let person = IETF.RFC.`4287`.Person(
            name: "Contact Person",
            uri: "https://example.org",
            email: email
        )

        #expect(person.name == "Contact Person")
        #expect(person.uri == "https://example.org")
        #expect(person.email?.description == "contact@example.org")
    }

    @Test
    func `Person with convenience emailString initializer`() throws {
        let person = try IETF.RFC.`4287`.Person(
            name: "Test User",
            uri: nil,
            email: IETF.RFC.`2822`.AddrSpec(ascii: "test@example.com".utf8.map { Byte($0) }),
            base: nil,
            lang: nil
        )

        #expect(person.name == "Test User")
        #expect(person.email?.description == "test@example.com")
    }

    @Test
    func `Invalid email string throws`() {
        #expect(throws: IETF.RFC.`2822`.AddrSpec.Error.self) {
            try IETF.RFC.`4287`.Person(
                name: "Invalid",
                uri: nil,
                email: IETF.RFC.`2822`.AddrSpec(ascii: "not-an-email".utf8.map { Byte($0) })
            )
        }
    }

    @Test
    func `Email with special characters in local-part`() throws {
        let email = try IETF.RFC.`2822`.AddrSpec(ascii: "user+tag@example.com".utf8.map { Byte($0) })
        let person = IETF.RFC.`4287`.Person(name: "Tagged User", uri: nil, email: email)

        #expect(person.email?.description == "user+tag@example.com")
    }

    @Test
    func `Email with subdomain`() throws {
        let email = try IETF.RFC.`2822`.AddrSpec(ascii: "admin@mail.example.com".utf8.map { Byte($0) })
        let person = IETF.RFC.`4287`.Person(name: "Admin", uri: nil, email: email)

        #expect(person.email?.description == "admin@mail.example.com")
    }
}

extension `Person Validation Tests` {
    @Suite
    struct `Person Codable with Email` {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}
    }
}

extension `Person Validation Tests`.`Person Codable with Email`.Unit {
    @Test
    func `Encode Person with email`() throws {
        let email = try IETF.RFC.`2822`.AddrSpec(ascii: "test@example.com".utf8.map { Byte($0) })
        let person = IETF.RFC.`4287`.Person(name: "Test", uri: nil, email: email)

        let encoder = JSONEncoder()
        let data = try encoder.encode(person)
        let json = String(data: data, encoding: .utf8)!

        #expect(json.contains("\"name\":\"Test\""))
        #expect(json.contains("\"email\":\"test@example.com\""))
    }

    @Test
    func `Decode Person with email`() throws {
        let json = """
            {"name":"Decoder","email":"decode@example.com"}
            """

        let decoder = JSONDecoder()
        let person = try decoder.decode(IETF.RFC.`4287`.Person.self, from: json.data(using: .utf8)!)

        #expect(person.name == "Decoder")
        #expect(person.email?.description == "decode@example.com")
    }

    @Test
    func `Decode Person without email`() throws {
        let json = """
            {"name":"No Email"}
            """

        let decoder = JSONDecoder()
        let person = try decoder.decode(IETF.RFC.`4287`.Person.self, from: json.data(using: .utf8)!)

        #expect(person.name == "No Email")
        #expect(person.email == nil)
    }

    @Test
    func `Decode Person with invalid email format throws`() {
        let json = """
            {"name":"Bad","email":"invalid"}
            """

        let decoder = JSONDecoder()
        #expect(throws: DecodingError.self) {
            _ = try decoder.decode(IETF.RFC.`4287`.Person.self, from: json.data(using: .utf8)!)
        }
    }

    @Test
    func `Round-trip encoding preserves email`() throws {
        let email = try IETF.RFC.`2822`.AddrSpec(ascii: "round@trip.com".utf8.map { Byte($0) })
        let original = IETF.RFC.`4287`.Person(name: "Round Trip", uri: "https://trip.com", email: email)

        let encoder = JSONEncoder()
        let data = try encoder.encode(original)

        let decoder = JSONDecoder()
        let decoded = try decoder.decode(IETF.RFC.`4287`.Person.self, from: data)

        #expect(decoded.name == original.name)
        #expect(decoded.uri == original.uri)
        #expect(decoded.email?.description == original.email?.description)
    }
}

extension `Person Validation Tests` {
    @Suite
    struct `Person IRI.Representable Integration` {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}
    }
}

extension `Person Validation Tests`.`Person IRI.Representable Integration`.Unit {
    @Test
    func `Person with IRI from string literal`() throws {
        let iri: IETF.RFC.`3987`.IRI = "https://example.com/~user"
        let email = try IETF.RFC.`2822`.AddrSpec(ascii: "user@example.com".utf8.map { Byte($0) })
        let person = IETF.RFC.`4287`.Person(name: "User", uri: iri, email: email)

        #expect(person.uri == "https://example.com/~user")
    }

    @Test
    func `Person with Foundation URL via IRI.Representable`() throws {
        let url = URL(string: "https://example.com/~user")!
        let iri: IETF.RFC.`3987`.IRI = try .init(url.absoluteString)
        let email = try IETF.RFC.`2822`.AddrSpec(ascii: "user@example.com".utf8.map { Byte($0) })
        let person = IETF.RFC.`4287`.Person(name: "User", uri: iri, email: email)

        #expect(person.uri == "https://example.com/~user")
    }
}
