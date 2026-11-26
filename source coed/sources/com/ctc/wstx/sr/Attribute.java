package com.ctc.wstx.sr;

import javax.xml.namespace.QName;

/* JADX INFO: loaded from: classes.dex */
final class Attribute {
    protected String mLocalName;
    protected String mNamespaceURI;
    protected String mPrefix;
    protected String mReusableValue;
    protected int mValueStartOffset;

    public Attribute(String str, String str2, int i10) {
        this.mLocalName = str2;
        this.mPrefix = str;
        this.mValueStartOffset = i10;
    }

    public QName getQName() {
        if (this.mPrefix == null) {
            return this.mNamespaceURI == null ? new QName(this.mLocalName) : new QName(this.mNamespaceURI, this.mLocalName);
        }
        String str = this.mNamespaceURI;
        if (str == null) {
            str = "";
        }
        return new QName(str, this.mLocalName, this.mPrefix);
    }

    public String getValue(String str) {
        if (this.mReusableValue == null) {
            int i10 = this.mValueStartOffset;
            if (i10 != 0) {
                str = str.substring(i10);
            }
            this.mReusableValue = str;
        }
        return this.mReusableValue;
    }

    public String getValue(String str, int i10) {
        if (this.mReusableValue == null) {
            this.mReusableValue = str.substring(this.mValueStartOffset, i10);
        }
        return this.mReusableValue;
    }

    public boolean hasLocalName(String str) {
        String str2 = this.mLocalName;
        return str == str2 || str.equals(str2);
    }

    public boolean hasQName(String str, String str2) {
        String str3 = this.mLocalName;
        if (str2 != str3 && !str2.equals(str3)) {
            return false;
        }
        String str4 = this.mNamespaceURI;
        if (str4 == str) {
            return true;
        }
        if (str == null) {
            return str4 == null || str4.length() == 0;
        }
        return str4 != null && str.equals(str4);
    }

    public void reset(String str, String str2, int i10) {
        this.mLocalName = str2;
        this.mPrefix = str;
        this.mValueStartOffset = i10;
        this.mNamespaceURI = null;
        this.mReusableValue = null;
    }

    public void setValue(String str) {
        this.mReusableValue = str;
    }
}
