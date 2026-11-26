package com.ctc.wstx.shaded.msv_core.verifier.regexp;

import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.IDContextProvider2;
import com.ctc.wstx.shaded.msv_core.util.DatatypeRef;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import com.ctc.wstx.shaded.msv_core.util.StringRef;
import com.ctc.wstx.shaded.msv_core.verifier.Acceptor;

/* JADX INFO: loaded from: classes.dex */
public abstract class ComplexAcceptorBaseImpl extends ContentModelAcceptor {
    protected final Expression[] contents;

    public ComplexAcceptorBaseImpl(REDocumentDeclaration rEDocumentDeclaration, Expression expression, Expression[] expressionArr, boolean z10) {
        super(rEDocumentDeclaration, expression, z10);
        this.contents = expressionArr;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.regexp.ExpressionAcceptor
    public boolean onAttribute(AttributeToken attributeToken, StringRef stringRef) {
        int i10 = 0;
        if (!super.onAttribute(attributeToken, stringRef)) {
            return false;
        }
        while (true) {
            Expression[] expressionArr = this.contents;
            if (i10 >= expressionArr.length) {
                return true;
            }
            expressionArr[i10] = this.docDecl.attFeeder.feed(expressionArr[i10], attributeToken, this.ignoreUndeclaredAttributes);
            i10++;
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.regexp.ExpressionAcceptor, com.ctc.wstx.shaded.msv_core.verifier.Acceptor
    public boolean onEndAttributes(StartTagInfo startTagInfo, StringRef stringRef) {
        boolean zOnEndAttributes = super.onEndAttributes(startTagInfo, stringRef);
        int i10 = 0;
        if (!zOnEndAttributes) {
            return false;
        }
        while (true) {
            Expression[] expressionArr = this.contents;
            if (i10 >= expressionArr.length) {
                return true;
            }
            expressionArr[i10] = this.docDecl.attPruner.prune(expressionArr[i10]);
            i10++;
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.regexp.ExpressionAcceptor, com.ctc.wstx.shaded.msv_core.verifier.Acceptor
    public final boolean onText2(String str, IDContextProvider2 iDContextProvider2, StringRef stringRef, DatatypeRef datatypeRef) {
        boolean zOnText2 = super.onText2(str, iDContextProvider2, stringRef, datatypeRef);
        int i10 = 0;
        if (!zOnText2) {
            return false;
        }
        StringToken stringToken = new StringToken(this.docDecl, str, iDContextProvider2);
        ResidualCalculator residualCalculator = this.docDecl.resCalc;
        while (true) {
            Expression[] expressionArr = this.contents;
            if (i10 >= expressionArr.length) {
                return true;
            }
            expressionArr[i10] = residualCalculator.calcResidual(expressionArr[i10], stringToken);
            i10++;
        }
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0042 A[LOOP:0: B:15:0x003d->B:17:0x0042, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:19:0x004d A[SYNTHETIC] */
    @Override // com.ctc.wstx.shaded.msv_core.verifier.regexp.ContentModelAcceptor, com.ctc.wstx.shaded.msv_core.verifier.Acceptor
    public final boolean stepForward(Acceptor acceptor, StringRef stringRef) {
        ElementToken elementToken;
        Token token;
        Expression[] expressionArr;
        int i10 = 0;
        if (!super.stepForward(acceptor, stringRef)) {
            return false;
        }
        ResidualCalculator residualCalculator = this.docDecl.resCalc;
        if (acceptor instanceof SimpleAcceptor) {
            ElementExp elementExp = ((SimpleAcceptor) acceptor).owner;
            if (elementExp == null) {
                token = AnyElementToken.theInstance;
            } else {
                elementToken = new ElementToken(new ElementExp[]{elementExp});
            }
            while (true) {
                expressionArr = this.contents;
                if (i10 < expressionArr.length) {
                    return true;
                }
                expressionArr[i10] = residualCalculator.calcResidual(expressionArr[i10], token);
                i10++;
            }
        } else {
            elementToken = stringRef != null ? new ElementToken(((ComplexAcceptor) acceptor).owners) : new ElementToken(((ComplexAcceptor) acceptor).getSatisfiedOwners());
        }
        token = elementToken;
        while (true) {
            expressionArr = this.contents;
            if (i10 < expressionArr.length) {
                return true;
            }
            expressionArr[i10] = residualCalculator.calcResidual(expressionArr[i10], token);
            i10++;
        }
    }
}
