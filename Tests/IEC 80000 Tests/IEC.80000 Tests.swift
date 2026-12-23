import IEC_80000
import Testing

@Suite
struct `IEC.80000 Tests` {
    @Test
    func `the family's namespace is named by its number`() {
        #expect("\(IEC.`80000`.self)" == "`80000`")
    }
}
