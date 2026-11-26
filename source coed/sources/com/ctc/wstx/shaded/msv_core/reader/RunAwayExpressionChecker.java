package com.ctc.wstx.shaded.msv_core.reader;

import androidx.appcompat.app.q;
import com.ctc.wstx.shaded.msv_core.grammar.AttributeExp;
import com.ctc.wstx.shaded.msv_core.grammar.BinaryExp;
import com.ctc.wstx.shaded.msv_core.grammar.ChoiceExp;
import com.ctc.wstx.shaded.msv_core.grammar.ConcurExp;
import com.ctc.wstx.shaded.msv_core.grammar.DataExp;
import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid;
import com.ctc.wstx.shaded.msv_core.grammar.InterleaveExp;
import com.ctc.wstx.shaded.msv_core.grammar.ListExp;
import com.ctc.wstx.shaded.msv_core.grammar.MixedExp;
import com.ctc.wstx.shaded.msv_core.grammar.OneOrMoreExp;
import com.ctc.wstx.shaded.msv_core.grammar.OtherExp;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.SequenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.UnaryExp;
import com.ctc.wstx.shaded.msv_core.grammar.ValueExp;
import java.util.HashSet;
import java.util.Set;
import java.util.Stack;
import java.util.Vector;
import org.xml.sax.Locator;

/* JADX INFO: loaded from: classes.dex */
public class RunAwayExpressionChecker implements ExpressionVisitorVoid {
    protected static final RuntimeException eureka = new RuntimeException();
    private final GrammarReader reader;
    private final Set<Expression> testedExps = new HashSet();
    private Set<Expression> contentModel = new HashSet();
    private Stack<Expression> refStack = new Stack<>();
    private Stack<Expression> unprocessedElementExps = new Stack<>();

    public RunAwayExpressionChecker(GrammarReader grammarReader) {
        this.reader = grammarReader;
    }

    private void check(Expression expression) {
        try {
            expression.visit(this);
            while (!this.unprocessedElementExps.isEmpty()) {
                this.contentModel.clear();
                this.refStack.clear();
                ((ElementExp) this.unprocessedElementExps.pop()).contentModel.visit(this);
            }
        } catch (RuntimeException e10) {
            if (e10 != eureka) {
                throw e10;
            }
        }
    }

    public static void check(GrammarReader grammarReader, Expression expression) {
        new RunAwayExpressionChecker(grammarReader).check(expression);
    }

    private void enter(Expression expression) {
        if (!this.contentModel.contains(expression)) {
            this.contentModel.add(expression);
            this.refStack.push(expression);
            return;
        }
        int size = this.refStack.size();
        Vector vector = new Vector();
        String string = "";
        for (int iIndexOf = this.refStack.indexOf(expression); iIndexOf < size; iIndexOf++) {
            if (this.refStack.elementAt(iIndexOf) instanceof ReferenceExp) {
                ReferenceExp referenceExp = (ReferenceExp) this.refStack.elementAt(iIndexOf);
                if (referenceExp.name != null) {
                    if (string.length() != 0) {
                        string = string.concat(" > ");
                    }
                    StringBuilder sbD = q.d(string);
                    sbD.append(referenceExp.name);
                    string = sbD.toString();
                    Locator declaredLocationOf = this.reader.getDeclaredLocationOf(referenceExp);
                    if (declaredLocationOf != null) {
                        vector.add(declaredLocationOf);
                    }
                }
            }
        }
        this.reader.reportError((Locator[]) vector.toArray(new Locator[0]), GrammarReader.ERR_RUNAWAY_EXPRESSION, new Object[]{string});
        throw eureka;
    }

    private void leave() {
        this.contentModel.remove(this.refStack.pop());
    }

    public final void binaryVisit(BinaryExp binaryExp) {
        Expression expression;
        int i10 = 0;
        while (true) {
            enter(binaryExp);
            i10++;
            binaryExp.exp2.visit(this);
            expression = binaryExp.exp1;
            if (!(expression instanceof BinaryExp)) {
                break;
            } else {
                binaryExp = (BinaryExp) expression;
            }
        }
        expression.visit(this);
        while (i10 > 0) {
            leave();
            i10--;
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onAnyString() {
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onAttribute(AttributeExp attributeExp) {
        enter(attributeExp);
        attributeExp.exp.visit(this);
        leave();
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onChoice(ChoiceExp choiceExp) {
        binaryVisit(choiceExp);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onConcur(ConcurExp concurExp) {
        binaryVisit(concurExp);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onData(DataExp dataExp) {
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onElement(ElementExp elementExp) {
        if (this.testedExps.add(elementExp)) {
            this.unprocessedElementExps.push(elementExp);
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onEpsilon() {
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onInterleave(InterleaveExp interleaveExp) {
        binaryVisit(interleaveExp);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onList(ListExp listExp) {
        unaryVisit(listExp);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onMixed(MixedExp mixedExp) {
        unaryVisit(mixedExp);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onNullSet() {
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onOneOrMore(OneOrMoreExp oneOrMoreExp) {
        unaryVisit(oneOrMoreExp);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onOther(OtherExp otherExp) {
        enter(otherExp);
        otherExp.exp.visit(this);
        leave();
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onRef(ReferenceExp referenceExp) {
        enter(referenceExp);
        if (!this.testedExps.contains(referenceExp)) {
            this.testedExps.add(referenceExp);
            referenceExp.exp.visit(this);
        }
        leave();
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onSequence(SequenceExp sequenceExp) {
        binaryVisit(sequenceExp);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onValue(ValueExp valueExp) {
    }

    public final void unaryVisit(UnaryExp unaryExp) {
        enter(unaryExp);
        unaryExp.exp.visit(this);
        leave();
    }
}
