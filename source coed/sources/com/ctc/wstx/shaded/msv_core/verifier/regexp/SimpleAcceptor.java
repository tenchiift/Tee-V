package com.ctc.wstx.shaded.msv_core.verifier.regexp;

import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.verifier.Acceptor;

/* JADX INFO: loaded from: classes.dex */
public class SimpleAcceptor extends ContentModelAcceptor {
    public final Expression continuation;
    public final ElementExp owner;

    public SimpleAcceptor(REDocumentDeclaration rEDocumentDeclaration, Expression expression, ElementExp elementExp, Expression expression2) {
        super(rEDocumentDeclaration, expression, elementExp == null ? true : elementExp.ignoreUndeclaredAttributes);
        this.continuation = expression2;
        this.owner = elementExp;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.Acceptor
    public Acceptor createClone() {
        return new SimpleAcceptor(this.docDecl, getExpression(), this.owner, this.continuation);
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.regexp.ContentModelAcceptor, com.ctc.wstx.shaded.msv_core.verifier.Acceptor
    public final Object getOwnerType() {
        return this.owner;
    }
}
