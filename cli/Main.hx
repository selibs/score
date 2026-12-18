package;

import s.decl.Node;

class Main {
	public static function main() {
        var cwd = Sys.getCwd();
        var decl = Node.parseFile("project.decl");
        trace(Sys.args());
        trace(Sys.getCwd());
        trace(decl);
    }
}
