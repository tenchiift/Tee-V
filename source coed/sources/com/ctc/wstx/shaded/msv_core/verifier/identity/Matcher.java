package com.ctc.wstx.shaded.msv_core.verifier.identity;

import com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype;
import org.xml.sax.SAXException;

/* JADX INFO: loaded from: classes.dex */
public abstract class Matcher {
    protected final IDConstraintChecker owner;

    public Matcher(IDConstraintChecker iDConstraintChecker) {
        this.owner = iDConstraintChecker;
    }

    public void characters(char[] cArr, int i10, int i11) throws SAXException {
    }

    public abstract void endElement(Datatype datatype) throws SAXException;

    public abstract void onAttribute(String str, String str2, String str3, Datatype datatype) throws SAXException;

    public abstract void startElement(String str, String str2) throws SAXException;
}
