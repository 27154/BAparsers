using Antlr4.Runtime.Misc;

namespace sasm;
//Visit pode ser descrito como:
// Um passeio pela linguagem formal buscando suas referências originais.
// Nota #0: verificar o uso de outros métodos que não IDENTIFIER. [a, b, c...; n_k+1 methods].

public class Svisitor: SimpleBaseVisitor<object?>
{
    private Dictionary<String, object?> Variables {get;}=new();
    public override object? VisitAssignment(SimpleParser.AssignmentContext context)
    {
        //Isso dá nome aos bois.
        var varName = context.IDENTIFIER().GetText();
        //Isso dá "valor" aos bois.
        var value = Visit(context.expression());
        Variables[varName] = value;
        return null;
    }
}