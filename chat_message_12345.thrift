namespace py chat
namespace java chat

struct ChatMessage {
  1: required i64 id,
  2: required string content,
  3: required string sender,
  4: required i64 timestamp,
  5: optional string recipient,
  6: optional bool isRead = false
}
