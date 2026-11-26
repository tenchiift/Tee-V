package com.ctc.wstx.shaded.msv_core.verifier.identity;

import com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype;
import com.ctc.wstx.shaded.msv_core.driver.textui.Debug;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.IdentityConstraint;
import org.xml.sax.SAXException;

/* JADX INFO: loaded from: classes.dex */
public class SelectorMatcher extends PathMatcher {
    protected IdentityConstraint idConst;

    public SelectorMatcher(IDConstraintChecker iDConstraintChecker, IdentityConstraint identityConstraint, String str, String str2) throws SAXException {
        super(iDConstraintChecker, identityConstraint.selectors);
        this.idConst = identityConstraint;
        iDConstraintChecker.pushActiveScope(identityConstraint, this);
        if (Debug.debug) {
            System.out.println("new id scope is available for {" + identityConstraint.localName + "}");
        }
        super.start(str, str2);
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.identity.PathMatcher
    public void onAttributeMatched(String str, String str2, String str3, Datatype datatype) {
        throw new Error();
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.identity.PathMatcher
    public void onElementMatched(String str, String str2) throws SAXException {
        if (Debug.debug) {
            System.out.println("find a match for a selector: " + this.idConst.localName);
        }
        this.owner.add(new FieldsMatcher(this, str, str2));
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.identity.MatcherBundle
    public void onRemoved() throws SAXException {
        super.onRemoved();
        this.owner.popActiveScope(this.idConst, this);
    }
}
