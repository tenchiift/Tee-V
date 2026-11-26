package com.ctc.wstx.shaded.msv_core.verifier.regexp;

import com.ctc.wstx.shaded.msv_core.driver.textui.Debug;
import com.ctc.wstx.shaded.msv_core.grammar.AttributeExp;
import com.ctc.wstx.shaded.msv_core.grammar.ChoiceExp;
import com.ctc.wstx.shaded.msv_core.grammar.ConcurExp;
import com.ctc.wstx.shaded.msv_core.grammar.DataExp;
import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid;
import com.ctc.wstx.shaded.msv_core.grammar.InterleaveExp;
import com.ctc.wstx.shaded.msv_core.grammar.ListExp;
import com.ctc.wstx.shaded.msv_core.grammar.MixedExp;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.OneOrMoreExp;
import com.ctc.wstx.shaded.msv_core.grammar.OtherExp;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.SequenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.ValueExp;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import com.ctc.wstx.shaded.msv_core.util.StringPair;

/* JADX INFO: loaded from: classes.dex */
public class CombinedChildContentExpCreator implements ExpressionVisitorVoid {
    private boolean checkTagName;
    private Expression content;
    private Expression continuation;
    private boolean foundConcur;
    private int numElements;
    protected final ExpressionPool pool;
    private ElementExp[] result = new ElementExp[4];
    private StartTagInfo tagInfo;

    public static class ExpressionPair {
        public final Expression content;
        public final Expression continuation;

        public ExpressionPair(Expression expression, Expression expression2) {
            this.content = expression;
            this.continuation = expression2;
        }
    }

    public CombinedChildContentExpCreator(ExpressionPool expressionPool) {
        this.pool = expressionPool;
    }

    public final ExpressionPair continueGet(Expression expression, StartTagInfo startTagInfo, boolean z10) {
        this.foundConcur = false;
        this.tagInfo = startTagInfo;
        this.checkTagName = z10;
        expression.visit(this);
        if (this.numElements != 1) {
            this.continuation = null;
        }
        return new ExpressionPair(this.content, this.continuation);
    }

    public ExpressionPair get(Expression expression, StartTagInfo startTagInfo) {
        StringPair stringPair;
        Object obj = expression.verifierTag;
        if (obj != null) {
            stringPair = new StringPair(startTagInfo.namespaceURI, startTagInfo.localName);
            OptimizationTag.OwnerAndCont ownerAndCont = (OptimizationTag.OwnerAndCont) ((OptimizationTag) obj).transitions.get(stringPair);
            if (ownerAndCont != null) {
                this.numElements = 1;
                ElementExp[] elementExpArr = this.result;
                ElementExp elementExp = ownerAndCont.owner;
                elementExpArr[0] = elementExp;
                return new ExpressionPair(elementExp.contentModel.getExpandedExp(this.pool), ownerAndCont.continuation);
            }
        } else {
            stringPair = null;
        }
        ExpressionPair expressionPair = get(expression, startTagInfo, true);
        if (this.numElements == 1) {
            OptimizationTag optimizationTag = (OptimizationTag) expression.verifierTag;
            if (optimizationTag == null) {
                optimizationTag = new OptimizationTag();
                expression.verifierTag = optimizationTag;
            }
            if (stringPair == null) {
                stringPair = new StringPair(startTagInfo.namespaceURI, startTagInfo.localName);
            }
            optimizationTag.transitions.put(stringPair, new OptimizationTag.OwnerAndCont(this.result[0], expressionPair.continuation));
        }
        return expressionPair;
    }

    public ExpressionPair get(Expression expression, StartTagInfo startTagInfo, boolean z10) {
        if (Debug.debug) {
            int i10 = 0;
            while (true) {
                ElementExp[] elementExpArr = this.result;
                if (i10 >= elementExpArr.length) {
                    break;
                }
                elementExpArr[i10] = null;
                i10++;
            }
        }
        this.numElements = 0;
        return continueGet(expression, startTagInfo, z10);
    }

    public final ElementExp[] getMatchedElements() {
        return this.result;
    }

    public final boolean isComplex() {
        return this.foundConcur;
    }

    public final int numMatchedElements() {
        return this.numElements;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onAnyString() {
        Expression expression = Expression.nullSet;
        this.continuation = expression;
        this.content = expression;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onAttribute(AttributeExp attributeExp) {
        Expression expression = Expression.nullSet;
        this.continuation = expression;
        this.content = expression;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onChoice(ChoiceExp choiceExp) {
        choiceExp.exp1.visit(this);
        Expression expression = this.content;
        Expression expression2 = this.continuation;
        choiceExp.exp2.visit(this);
        this.content = this.pool.createChoice(this.content, expression);
        this.continuation = this.pool.createChoice(this.continuation, expression2);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onConcur(ConcurExp concurExp) {
        this.foundConcur = true;
        concurExp.exp1.visit(this);
        Expression expression = this.content;
        Expression expression2 = this.continuation;
        concurExp.exp2.visit(this);
        this.content = this.pool.createConcur(this.content, expression);
        this.continuation = this.pool.createConcur(this.continuation, expression2);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onData(DataExp dataExp) {
        Expression expression = Expression.nullSet;
        this.continuation = expression;
        this.content = expression;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onElement(ElementExp elementExp) {
        if (this.checkTagName) {
            NameClass nameClass = elementExp.getNameClass();
            StartTagInfo startTagInfo = this.tagInfo;
            if (!nameClass.accepts(startTagInfo.namespaceURI, startTagInfo.localName)) {
                Expression expression = Expression.nullSet;
                this.continuation = expression;
                this.content = expression;
                return;
            }
        }
        int i10 = 0;
        while (true) {
            int i11 = this.numElements;
            if (i10 >= i11) {
                ElementExp[] elementExpArr = this.result;
                if (i11 == elementExpArr.length) {
                    ElementExp[] elementExpArr2 = new ElementExp[elementExpArr.length * 2];
                    System.arraycopy(elementExpArr, 0, elementExpArr2, 0, elementExpArr.length);
                    this.result = elementExpArr2;
                }
                ElementExp[] elementExpArr3 = this.result;
                int i12 = this.numElements;
                this.numElements = i12 + 1;
                elementExpArr3[i12] = elementExp;
                this.content = elementExp.contentModel.getExpandedExp(this.pool);
                this.continuation = Expression.epsilon;
                return;
            }
            if (this.result[i10] == elementExp) {
                this.content = elementExp.contentModel.getExpandedExp(this.pool);
                this.continuation = Expression.epsilon;
                return;
            }
            i10++;
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onEpsilon() {
        Expression expression = Expression.nullSet;
        this.continuation = expression;
        this.content = expression;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onInterleave(InterleaveExp interleaveExp) {
        interleaveExp.exp1.visit(this);
        Expression expression = this.content;
        Expression expression2 = Expression.nullSet;
        if (expression == expression2) {
            interleaveExp.exp2.visit(this);
            this.continuation = this.pool.createInterleave(this.continuation, interleaveExp.exp1);
            return;
        }
        Expression expression3 = this.continuation;
        interleaveExp.exp2.visit(this);
        Expression expression4 = this.content;
        if (expression4 == expression2) {
            this.content = expression;
            this.continuation = this.pool.createInterleave(expression3, interleaveExp.exp2);
        } else {
            this.content = this.pool.createChoice(expression4, expression);
            this.continuation = this.pool.createInterleave(expression3, interleaveExp.exp2);
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onList(ListExp listExp) {
        Expression expression = Expression.nullSet;
        this.continuation = expression;
        this.content = expression;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onMixed(MixedExp mixedExp) {
        mixedExp.exp.visit(this);
        this.continuation = this.pool.createMixed(this.continuation);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onNullSet() {
        Expression expression = Expression.nullSet;
        this.continuation = expression;
        this.content = expression;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onOneOrMore(OneOrMoreExp oneOrMoreExp) {
        oneOrMoreExp.exp.visit(this);
        ExpressionPool expressionPool = this.pool;
        this.continuation = expressionPool.createSequence(this.continuation, expressionPool.createZeroOrMore(oneOrMoreExp.exp));
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onOther(OtherExp otherExp) {
        otherExp.exp.visit(this);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onRef(ReferenceExp referenceExp) {
        referenceExp.exp.visit(this);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onSequence(SequenceExp sequenceExp) {
        sequenceExp.exp1.visit(this);
        this.continuation = this.pool.createSequence(this.continuation, sequenceExp.exp2);
        if (sequenceExp.exp1.isEpsilonReducible()) {
            Expression expression = this.content;
            Expression expression2 = this.continuation;
            sequenceExp.exp2.visit(this);
            Expression expression3 = this.content;
            Expression expression4 = Expression.nullSet;
            if (expression3 == expression4) {
                this.content = expression;
                this.continuation = expression2;
            } else {
                if (expression == expression4) {
                    return;
                }
                this.content = this.pool.createChoice(expression3, expression);
                this.continuation = this.pool.createChoice(expression2, this.continuation);
            }
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onValue(ValueExp valueExp) {
        Expression expression = Expression.nullSet;
        this.continuation = expression;
        this.content = expression;
    }
}
