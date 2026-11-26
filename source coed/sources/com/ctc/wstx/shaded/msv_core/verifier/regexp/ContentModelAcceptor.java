package com.ctc.wstx.shaded.msv_core.verifier.regexp;

import com.ctc.wstx.shaded.msv_core.driver.textui.Debug;
import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.util.StringRef;
import com.ctc.wstx.shaded.msv_core.verifier.Acceptor;

/* JADX INFO: loaded from: classes.dex */
public abstract class ContentModelAcceptor extends ExpressionAcceptor {
    public ContentModelAcceptor(REDocumentDeclaration rEDocumentDeclaration, Expression expression, boolean z10) {
        super(rEDocumentDeclaration, expression, z10);
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.regexp.ExpressionAcceptor
    public Acceptor createAcceptor(Expression expression, Expression expression2, ElementExp[] elementExpArr, int i10) {
        if (elementExpArr == null || i10 <= 1) {
            return new SimpleAcceptor(this.docDecl, expression, elementExpArr == null ? null : elementExpArr[0], expression2);
        }
        if (Debug.debug) {
            System.out.println("ComplexAcceptor is used");
        }
        ElementExp[] elementExpArr2 = new ElementExp[i10];
        System.arraycopy(elementExpArr, 0, elementExpArr2, 0, i10);
        return new ComplexAcceptor(this.docDecl, expression, elementExpArr2);
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.Acceptor
    public Object getOwnerType() {
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.Acceptor
    public boolean stepForward(Acceptor acceptor, StringRef stringRef) {
        if (acceptor instanceof SimpleAcceptor) {
            SimpleAcceptor simpleAcceptor = (SimpleAcceptor) acceptor;
            Expression expression = simpleAcceptor.continuation;
            return expression != null ? stepForwardByContinuation(expression, stringRef) : stepForward(new ElementToken(new ElementExp[]{simpleAcceptor.owner}), stringRef);
        }
        if (!(acceptor instanceof ComplexAcceptor)) {
            throw new Error();
        }
        ComplexAcceptor complexAcceptor = (ComplexAcceptor) acceptor;
        return stepForward(new ElementToken(stringRef != null ? complexAcceptor.owners : complexAcceptor.getSatisfiedOwners()), stringRef);
    }
}
