package com.ctc.wstx.shaded.msv_core.verifier.identity;

import com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype;
import org.xml.sax.SAXException;

/* JADX INFO: loaded from: classes.dex */
class MatcherBundle extends Matcher {
    protected Matcher[] children;
    private int depth;

    public MatcherBundle(IDConstraintChecker iDConstraintChecker) {
        super(iDConstraintChecker);
        this.depth = 0;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.identity.Matcher
    public void characters(char[] cArr, int i10, int i11) throws SAXException {
        int i12 = 0;
        while (true) {
            Matcher[] matcherArr = this.children;
            if (i12 >= matcherArr.length) {
                return;
            }
            matcherArr[i12].characters(cArr, i10, i11);
            i12++;
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.identity.Matcher
    public void endElement(Datatype datatype) throws SAXException {
        int i10 = 0;
        while (true) {
            Matcher[] matcherArr = this.children;
            if (i10 >= matcherArr.length) {
                break;
            }
            matcherArr[i10].endElement(datatype);
            i10++;
        }
        int i11 = this.depth;
        this.depth = i11 - 1;
        if (i11 == 0) {
            this.owner.remove(this);
            onRemoved();
        }
    }

    public final int getDepth() {
        return this.depth;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.identity.Matcher
    public void onAttribute(String str, String str2, String str3, Datatype datatype) throws SAXException {
        int i10 = 0;
        while (true) {
            Matcher[] matcherArr = this.children;
            if (i10 >= matcherArr.length) {
                return;
            }
            matcherArr[i10].onAttribute(str, str2, str3, datatype);
            i10++;
        }
    }

    public void onRemoved() throws SAXException {
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.identity.Matcher
    public void startElement(String str, String str2) throws SAXException {
        this.depth++;
        int i10 = 0;
        while (true) {
            Matcher[] matcherArr = this.children;
            if (i10 >= matcherArr.length) {
                return;
            }
            matcherArr[i10].startElement(str, str2);
            i10++;
        }
    }
}
