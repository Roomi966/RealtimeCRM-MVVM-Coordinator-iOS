import Foundation
protocol RealtimeClientProtocol{func updates()->AsyncStream<Lead>}
final class MockRealtimeClient:RealtimeClientProtocol{func updates()->AsyncStream<Lead>{AsyncStream{continuation in let task = Task{try? await Task.sleep(nanoseconds:1_000_000_000);guard !Task.isCancelled else{return};continuation.yield(Lead(name:"Maya Stone",company:"Northstar Labs",stage:"New realtime lead"));continuation.finish()};continuation.onTermination = {_ in task.cancel()}}}}
