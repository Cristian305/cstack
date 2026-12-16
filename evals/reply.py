"""Print every assistant text message from a `claude -p --output-format stream-json`
run, so graders see the whole conversation, not just the final reply. Cost goes to stderr."""
import json
import sys

texts, result = [], {}
for line in open(sys.argv[1]):
    line = line.strip()
    if not line:
        continue
    event = json.loads(line)
    if event.get("type") == "assistant":
        for block in event.get("message", {}).get("content", []):
            if block.get("type") == "text":
                texts.append(block["text"])
    elif event.get("type") == "result":
        result = event
print("\n\n---\n\n".join(texts))
cost = result.get("total_cost_usd") or 0
print("  cost $%.2f, %s turns" % (cost, result.get("num_turns")), file=sys.stderr)
