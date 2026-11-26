package com.ctc.wstx.shaded.msv_core.verifier.regexp;

import com.ctc.wstx.shaded.msv_core.grammar.AttributeExp;
import com.ctc.wstx.shaded.msv_core.grammar.IDContextProvider2;
import com.ctc.wstx.shaded.msv_core.util.DatatypeRef;

/* JADX INFO: loaded from: classes.dex */
public class AttributeToken extends Token {
    protected REDocumentDeclaration docDecl;
    public String localName;
    public AttributeExp matchedExp;
    public String namespaceURI;
    public String qName;
    private boolean saturated;
    public StringToken value;

    public AttributeToken(REDocumentDeclaration rEDocumentDeclaration) {
        this.matchedExp = null;
        this.saturated = false;
        this.docDecl = rEDocumentDeclaration;
    }

    public AttributeToken(REDocumentDeclaration rEDocumentDeclaration, String str, String str2, String str3, StringToken stringToken) {
        this(rEDocumentDeclaration);
        reinit(str, str2, str3, stringToken);
    }

    public AttributeToken(REDocumentDeclaration rEDocumentDeclaration, String str, String str2, String str3, String str4, IDContextProvider2 iDContextProvider2) {
        this(rEDocumentDeclaration, str, str2, str3, new StringToken(rEDocumentDeclaration, str4, iDContextProvider2, new DatatypeRef()));
    }

    public final AttributeRecoveryToken createRecoveryAttToken() {
        return new AttributeRecoveryToken(this.docDecl, this.namespaceURI, this.localName, this.qName, this.value);
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.regexp.Token
    public boolean match(AttributeExp attributeExp) {
        if (!attributeExp.nameClass.accepts(this.namespaceURI, this.localName)) {
            return false;
        }
        if ((this.value.literal.trim().length() != 0 || !attributeExp.exp.isEpsilonReducible()) && !this.docDecl.resCalc.calcResidual(attributeExp.exp, this.value).isEpsilonReducible()) {
            return false;
        }
        if (!this.saturated || attributeExp == this.matchedExp) {
            this.matchedExp = attributeExp;
        } else {
            this.matchedExp = null;
        }
        this.saturated = true;
        return true;
    }

    public void reinit(String str, String str2, String str3, StringToken stringToken) {
        this.namespaceURI = str;
        this.localName = str2;
        this.qName = str3;
        this.value = stringToken;
        this.matchedExp = null;
        this.saturated = false;
    }
}
