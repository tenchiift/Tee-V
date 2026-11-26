package com.ctc.wstx.shaded.msv_core.grammar.util;

import a0.a;
import androidx.appcompat.app.q;
import androidx.appcompat.app.t;
import com.ctc.wstx.shaded.msv_core.grammar.AttributeExp;
import com.ctc.wstx.shaded.msv_core.grammar.BinaryExp;
import com.ctc.wstx.shaded.msv_core.grammar.ChoiceExp;
import com.ctc.wstx.shaded.msv_core.grammar.ConcurExp;
import com.ctc.wstx.shaded.msv_core.grammar.DataExp;
import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor;
import com.ctc.wstx.shaded.msv_core.grammar.InterleaveExp;
import com.ctc.wstx.shaded.msv_core.grammar.ListExp;
import com.ctc.wstx.shaded.msv_core.grammar.MixedExp;
import com.ctc.wstx.shaded.msv_core.grammar.OneOrMoreExp;
import com.ctc.wstx.shaded.msv_core.grammar.OtherExp;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceContainer;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.SequenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.ValueExp;
import com.huawei.openalliance.ad.ppskit.constant.aw;

/* JADX INFO: loaded from: classes.dex */
public class ExpressionPrinter implements ExpressionVisitor {
    public static final int CONTENTMODEL = 2;
    public static final int FRAGMENT = 1;
    protected final int mode;
    public static final ExpressionPrinter fragmentInstance = new ExpressionPrinter(1);
    public static final ExpressionPrinter contentModelInstance = new ExpressionPrinter(2);
    public static final ExpressionPrinter smallestInstance = new ExpressionPrinter(3);

    public ExpressionPrinter(int i10) {
        this.mode = i10;
    }

    public static boolean isComplex(Expression expression) {
        return expression instanceof BinaryExp;
    }

    private Object optional(Expression expression) {
        if (!(expression instanceof OneOrMoreExp)) {
            if (isComplex(expression)) {
                return "(" + expression.visit(this) + ")?";
            }
            return expression.visit(this) + aw.f3do;
        }
        OneOrMoreExp oneOrMoreExp = (OneOrMoreExp) expression;
        if (isComplex(oneOrMoreExp.exp)) {
            return "(" + oneOrMoreExp.exp.visit(this) + ")*";
        }
        return oneOrMoreExp.exp.visit(this) + "*";
    }

    public static String printContentModel(Expression expression) {
        return (String) expression.visit(contentModelInstance);
    }

    public static String printFragment(Expression expression) {
        return (String) expression.visit(fragmentInstance);
    }

    public static String printSmallest(Expression expression) {
        return (String) expression.visit(smallestInstance);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
    public Object onAnyString() {
        return "<anyString>";
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
    public Object onAttribute(AttributeExp attributeExp) {
        return "@" + attributeExp.nameClass.toString() + "<" + attributeExp.exp.visit(this) + ">";
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
    public Object onChoice(ChoiceExp choiceExp) {
        Expression expression = choiceExp.exp1;
        Expression expression2 = Expression.epsilon;
        if (expression == expression2) {
            return optional(choiceExp.exp2);
        }
        return choiceExp.exp2 == expression2 ? optional(expression) : printBinary(choiceExp, aw.aI);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
    public Object onConcur(ConcurExp concurExp) {
        return printBinary(concurExp, "&");
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
    public Object onData(DataExp dataExp) {
        return "$" + dataExp.name.localName;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
    public Object onElement(ElementExp elementExp) {
        if ((this.mode & 2) != 0) {
            return elementExp.getNameClass().toString();
        }
        return elementExp.getNameClass().toString() + "<" + elementExp.contentModel.visit(this) + ">";
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
    public Object onEpsilon() {
        return "#epsilon";
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
    public Object onInterleave(InterleaveExp interleaveExp) {
        return printBinary(interleaveExp, "^");
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
    public Object onList(ListExp listExp) {
        return "list[" + listExp.exp.visit(this) + "]";
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
    public Object onMixed(MixedExp mixedExp) {
        return "mixed[" + mixedExp.exp.visit(this) + "]";
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
    public Object onNullSet() {
        return "#nullSet";
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
    public Object onOneOrMore(OneOrMoreExp oneOrMoreExp) {
        if (isComplex(oneOrMoreExp.exp)) {
            return "(" + oneOrMoreExp.exp.visit(this) + ")+";
        }
        return oneOrMoreExp.exp.visit(this) + "+";
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
    public Object onOther(OtherExp otherExp) {
        return otherExp.printName() + "[" + otherExp.exp.visit(this) + "]";
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
    public Object onRef(ReferenceExp referenceExp) {
        if ((this.mode & 1) != 0) {
            return a.c(new StringBuilder("{%"), referenceExp.name, "}");
        }
        return "(" + referenceExp.exp.visit(this) + ")";
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
    public Object onSequence(SequenceExp sequenceExp) {
        return printBinary(sequenceExp, ",");
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
    public Object onValue(ValueExp valueExp) {
        return "$$" + valueExp.value;
    }

    public String printBinary(BinaryExp binaryExp, String str) {
        String str2;
        if (binaryExp.exp1.getClass() == binaryExp.getClass() || !isComplex(binaryExp.exp1)) {
            str2 = (String) binaryExp.exp1.visit(this);
        } else {
            str2 = "(" + binaryExp.exp1.visit(this) + ")";
        }
        String strD = a9.a.d(str2, str);
        if (!isComplex(binaryExp.exp2)) {
            StringBuilder sbD = q.d(strD);
            sbD.append(binaryExp.exp2.visit(this));
            return sbD.toString();
        }
        StringBuilder sbF = t.f(strD, "(");
        sbF.append(binaryExp.exp2.visit(this));
        sbF.append(")");
        return sbF.toString();
    }

    public String printRefContainer(ReferenceContainer referenceContainer) {
        String string = "";
        for (ReferenceExp referenceExp : referenceContainer) {
            StringBuilder sbD = q.d(string);
            sbD.append(referenceExp.name);
            sbD.append("  : ");
            sbD.append(referenceExp.exp.visit(this));
            sbD.append("\n");
            string = sbD.toString();
        }
        return string;
    }
}
