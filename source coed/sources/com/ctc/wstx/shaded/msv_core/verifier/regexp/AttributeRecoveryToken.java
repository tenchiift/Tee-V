package com.ctc.wstx.shaded.msv_core.verifier.regexp;

import com.ctc.wstx.shaded.msv_core.grammar.AttributeExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;

/* JADX INFO: loaded from: classes.dex */
final class AttributeRecoveryToken extends AttributeToken {
    private Expression failedExp;

    public AttributeRecoveryToken(REDocumentDeclaration rEDocumentDeclaration, String str, String str2, String str3, StringToken stringToken) {
        super(rEDocumentDeclaration, str, str2, str3, stringToken);
        this.failedExp = Expression.nullSet;
    }

    public Expression getFailedExp() {
        return this.failedExp;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.regexp.AttributeToken, com.ctc.wstx.shaded.msv_core.verifier.regexp.Token
    public boolean match(AttributeExp attributeExp) {
        if (!attributeExp.nameClass.accepts(this.namespaceURI, this.localName)) {
            return false;
        }
        if (this.docDecl.resCalc.calcResidual(attributeExp.exp, this.value).isEpsilonReducible()) {
            return true;
        }
        this.failedExp = this.docDecl.pool.createChoice(this.failedExp, attributeExp.exp);
        return true;
    }
}
