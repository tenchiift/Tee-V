package com.ctc.wstx.shaded.msv_core.verifier.regexp;

import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool;
import com.ctc.wstx.shaded.msv_core.verifier.Acceptor;

/* JADX INFO: loaded from: classes.dex */
public final class ComplexAcceptor extends ComplexAcceptorBaseImpl {
    public final ElementExp[] owners;

    public ComplexAcceptor(REDocumentDeclaration rEDocumentDeclaration, Expression expression, ElementExp[] elementExpArr) {
        this(rEDocumentDeclaration, expression, createDefaultContentModels(elementExpArr, rEDocumentDeclaration.pool), elementExpArr);
    }

    public ComplexAcceptor(REDocumentDeclaration rEDocumentDeclaration, Expression expression, Expression[] expressionArr, ElementExp[] elementExpArr) {
        super(rEDocumentDeclaration, expression, expressionArr, elementExpArr[0].ignoreUndeclaredAttributes);
        this.owners = elementExpArr;
    }

    private static Expression[] createDefaultContentModels(ElementExp[] elementExpArr, ExpressionPool expressionPool) {
        Expression[] expressionArr = new Expression[elementExpArr.length];
        for (int i10 = 0; i10 < elementExpArr.length; i10++) {
            expressionArr[i10] = elementExpArr[i10].contentModel.getExpandedExp(expressionPool);
        }
        return expressionArr;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.Acceptor
    public Acceptor createClone() {
        Expression[] expressionArr = this.contents;
        Expression[] expressionArr2 = new Expression[expressionArr.length];
        System.arraycopy(expressionArr, 0, expressionArr2, 0, expressionArr.length);
        return new ComplexAcceptor(this.docDecl, getExpression(), expressionArr2, this.owners);
    }

    public final ElementExp[] getSatisfiedOwners() {
        int i10 = 0;
        int i11 = 0;
        int i12 = 0;
        while (true) {
            Expression[] expressionArr = this.contents;
            if (i11 >= expressionArr.length) {
                break;
            }
            if (expressionArr[i11].isEpsilonReducible()) {
                i12++;
            }
            i11++;
        }
        if (i12 == 0) {
            return new ElementExp[0];
        }
        ElementExp[] elementExpArr = new ElementExp[i12];
        int i13 = 0;
        while (true) {
            Expression[] expressionArr2 = this.contents;
            if (i10 >= expressionArr2.length) {
                return elementExpArr;
            }
            if (expressionArr2[i10].isEpsilonReducible()) {
                elementExpArr[i13] = this.owners[i10];
                i13++;
            }
            i10++;
        }
    }
}
