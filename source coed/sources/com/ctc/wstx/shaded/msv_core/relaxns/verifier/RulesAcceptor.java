package com.ctc.wstx.shaded.msv_core.relaxns.verifier;

import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.ElementDecl;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool;
import com.ctc.wstx.shaded.msv_core.relaxns.grammar.DeclImpl;
import com.ctc.wstx.shaded.msv_core.verifier.Acceptor;
import com.ctc.wstx.shaded.msv_core.verifier.regexp.ComplexAcceptorBaseImpl;
import com.ctc.wstx.shaded.msv_core.verifier.regexp.REDocumentDeclaration;

/* JADX INFO: loaded from: classes.dex */
public class RulesAcceptor extends ComplexAcceptorBaseImpl {
    protected final DeclImpl[] owners;

    private RulesAcceptor(REDocumentDeclaration rEDocumentDeclaration, Expression expression, Expression[] expressionArr, DeclImpl[] declImplArr) {
        super(rEDocumentDeclaration, expression, expressionArr, false);
        this.owners = declImplArr;
    }

    public RulesAcceptor(REDocumentDeclaration rEDocumentDeclaration, DeclImpl[] declImplArr) {
        this(rEDocumentDeclaration, createCombined(rEDocumentDeclaration.pool, declImplArr), getContents(declImplArr), declImplArr);
    }

    private static Expression createCombined(ExpressionPool expressionPool, DeclImpl[] declImplArr) {
        Expression expressionCreateChoice = Expression.nullSet;
        for (DeclImpl declImpl : declImplArr) {
            expressionCreateChoice = expressionPool.createChoice(expressionCreateChoice, declImpl.exp);
        }
        return expressionCreateChoice;
    }

    private static Expression[] getContents(DeclImpl[] declImplArr) {
        Expression[] expressionArr = new Expression[declImplArr.length];
        for (int i10 = 0; i10 < declImplArr.length; i10++) {
            expressionArr[i10] = declImplArr[i10].exp;
        }
        return expressionArr;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.Acceptor
    public Acceptor createClone() {
        Expression[] expressionArr = this.contents;
        Expression[] expressionArr2 = new Expression[expressionArr.length];
        System.arraycopy(expressionArr, 0, expressionArr2, 0, expressionArr.length);
        return new RulesAcceptor(this.docDecl, getExpression(), expressionArr2, this.owners);
    }

    public ElementDecl[] getSatisfiedElementDecls() {
        int i10 = 0;
        for (int i11 = 0; i11 < this.owners.length; i11++) {
            if (this.contents[i11].isEpsilonReducible()) {
                i10++;
            }
        }
        DeclImpl[] declImplArr = new DeclImpl[i10];
        int i12 = 0;
        for (int i13 = 0; i13 < this.owners.length; i13++) {
            if (this.contents[i13].isEpsilonReducible()) {
                declImplArr[i12] = this.owners[i13];
                i12++;
            }
        }
        return declImplArr;
    }
}
