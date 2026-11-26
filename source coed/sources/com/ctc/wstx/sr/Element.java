package com.ctc.wstx.sr;

/* JADX INFO: loaded from: classes.dex */
final class Element {
    protected int mChildCount;
    protected String mDefaultNsURI;
    protected String mLocalName;
    protected String mNamespaceURI;
    protected int mNsOffset;
    protected Element mParent;
    protected String mPrefix;

    public Element(Element element, int i10, String str, String str2) {
        this.mParent = element;
        this.mNsOffset = i10;
        this.mPrefix = str;
        this.mLocalName = str2;
    }

    public void relink(Element element) {
        this.mParent = element;
    }

    public void reset(Element element, int i10, String str, String str2) {
        this.mParent = element;
        this.mNsOffset = i10;
        this.mPrefix = str;
        this.mLocalName = str2;
        this.mChildCount = 0;
    }
}
