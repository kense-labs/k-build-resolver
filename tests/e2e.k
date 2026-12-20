import std;
import build_resolver from "..";

fn main() {
    assert(build_resolver::resolve_versions(["2.0.0", "1.2.1", "1.2.1-rc.2"], [">=1.0.0", "<2.0.0"]) == 1);
    assert(build_resolver::resolve_versions(["1.0.0"], [">1.0.0"]) == -1 && build_resolver::resolve_versions(["01.0.0"], [">0.0.0"]) == -2);
    assert(build_resolver::resolve_versions(["2.0.0", "1.2.1", "1.2.1-rc.2"], ["1.2.1"]) == 1);
    print("E2E OK");
}
