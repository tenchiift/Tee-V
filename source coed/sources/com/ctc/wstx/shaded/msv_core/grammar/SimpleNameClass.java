package com.ctc.wstx.shaded.msv_core.grammar;

import com.ctc.wstx.shaded.msv_core.util.StringPair;

/* JADX INFO: loaded from: classes.dex */
public final class SimpleNameClass extends NameClass {
    private static final long serialVersionUID = 1;
    public final String localName;
    public final String namespaceURI;

    public SimpleNameClass(StringPair stringPair) {
        this(stringPair.namespaceURI, stringPair.localName);
    }

    public SimpleNameClass(String str, String str2) {
        this.namespaceURI = str;
        this.localName = str2;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClass
    public boolean accepts(String str, String str2) {
        if (this.namespaceURI.equals(str) || "*" == str) {
            return this.localName.equals(str2) || "*" == str2;
        }
        return false;
    }

    public String toString() {
        return this.namespaceURI.length() == 0 ? this.localName : this.localName;
    }

    public StringPair toStringPair() {
        return new StringPair(this.namespaceURI, this.localName);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClass
    public Object visit(NameClassVisitor nameClassVisitor) {
        return nameClassVisitor.onSimple(this);
    }
}
