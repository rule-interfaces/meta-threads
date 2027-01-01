import Byte
import Coder
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Meta_Threads
import Standard_Library_Extensions_Test_Support
import Testing

extension Meta.Threads.Failure {
    @Suite
    struct Test {
        @Suite
        struct Unit {}
    }
}

extension Meta.Threads.Failure.Test.Unit {
    static func response(_ status: IETF.RFC.`9110`.Status, _ body: String) -> HTTP.Router.Response {
        var response = HTTP.Router.Response(status: status)
        response.content = Array(body.utf8).map(Byte.init(bitPattern:))
        return response
    }

    @Test
    func `Meta's code 100 with subcode 33 is read as missing`() throws {
        var response = Self.response(
            .badRequest,
            #"{"error":{"message":"Unsupported get request.","type":"GraphMethodException","code":100,"error_subcode":33,"fbtrace_id":"A"}}"#
        )

        #expect(try Meta.Threads.Failure.refusal.parse(&response) == .missing)
    }

    @Test
    func `any other error of Meta is a refusal with its status`() throws {
        var response = Self.response(.forbidden, #"{"error":{"message":"No permission","type":"OAuthException","code":10}}"#)

        #expect(try Meta.Threads.Failure.refusal.parse(&response) == .refused(Meta.Threads.Error(message: "No permission", type: "OAuthException", code: 10), .forbidden))
    }

    @Test
    func `a success is no refusal and a refusal without Meta's error cannot be read`() {
        var success = Self.response(.ok, #"{"id":"1"}"#)
        var garbled = Self.response(.badGateway, "<html>")

        #expect(throws: HTTP.Router.Error.mismatch) { try Meta.Threads.Failure.refusal.parse(&success) }
        #expect(throws: HTTP.Router.Error.malformed) { try Meta.Threads.Failure.refusal.parse(&garbled) }
    }

    @Test
    func `missing is written as Meta writes it and read back as missing`() throws {
        var response = HTTP.Router.Response(status: .ok)
        try Meta.Threads.Failure.refusal.serialize(.missing, into: &response)

        #expect(response.status == .badRequest)
        #expect(try Meta.Threads.Failure.refusal.parse(&response) == .missing)
    }

    @Test
    func `a transport error reads as unreachable and an unread response as unreadable`() {
        #expect(Meta.Threads.Failure.unreachable(HTTP.Router.Error.mismatch) == .unreachable)
        #expect(Meta.Threads.Failure.unreadable(.malformed) == .unreadable)
    }

    @Test
    func `an error code prints as the number Meta writes`() {
        #expect("\(Meta.Threads.Error.Code(190))" == "190")
    }

    @Test(.hang)
    func `a read that finds nothing gives nil and every other failure stays`() async throws {
        #expect(try await Meta.Threads.Failure.found { () throws(Meta.Threads.Failure) in "post" } == "post")
        #expect(try await Meta.Threads.Failure.found { () throws(Meta.Threads.Failure) -> String in throw .missing } == nil)
        await #expect(throws: Meta.Threads.Failure.unreachable) {
            try await Meta.Threads.Failure.found { () throws(Meta.Threads.Failure) -> String in throw .unreachable }
        }
    }

    @Test
    func `the fields of a read are its names joined by commas, and an unknown name reads as none`() {
        #expect(Meta.Threads.Fields<Field>([.id, .name]).description == "id,name")
        #expect(Meta.Threads.Fields<Field>("id,name") == [.id, .name])
        #expect(Meta.Threads.Fields<Field>("id,other") == nil)
    }

    enum Field: String, Hashable, Sendable, CaseIterable {
        case id
        case name
    }
}
