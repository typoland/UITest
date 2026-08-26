// One button, and proof that pressing it re-renders.
//
// Two things here are load-bearing rather than stylistic:
//
//  * `public`. In Embedded Swift an INTERNAL composite view nested inside a
//    PUBLIC view's `some View` body fails to specialize -- the compiler falls
//    back to unspecialized generics and rejects it with "a protocol type
//    cannot contain a generic method '_build'". All-public or all-internal is
//    fine; mixed is not. Keep custom views public.
//
//  * @State at the ROOT. UI.mount keeps a copy of the root view, so its state
//    boxes survive a rebuild. State declared in a CHILD view struct is
//    re-created (and reset) on every rebuild, because the parent's body
//    rebuilds the child struct itself.

public struct ContentView: View {
    @State var count: Int32 = 0

    public init() {}

    public var body: some View {
        // The Spacers are what centre this vertically: declaring one makes
        // the enclosing stack fill its parent along that axis instead of
        // sizing to its content, and the two then divide the slack.
        VStack(spacing: 12) {
            Spacer()

            Text("Taps")
                .font(.latoLight16)
                .textColor(.gray)

            // Numbers reach a label through .text -- Embedded Swift has no
            // dependable String interpolation for integers.
            Text(count.text)
                .font(.latoLight48)

            Button("Press me") {
                count += 1
            }
            .padding(10)
            .background(.darkBlue)
            .cornerRadius(8)

            Spacer()
        }
    }
}
