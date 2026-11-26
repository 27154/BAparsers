using Antlr4.Runtime;
using sasm;

var filename = "basic.ss";
var fileContents = File.ReadAllText(filename);

var inputStream = new AntlrInputStream(fileContents);
var lexer = new SimpleLexer(inputStream);
var commonTokenStream = new CommonTokenStream(lexer);
var parser = new SimpleParser(commonTokenStream);
var simpleContext = parser.program();
var visitor = new Svisitor();
visitor.Visit(simpleContext);