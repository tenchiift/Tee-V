package com.ctc.wstx.sw;

import com.ctc.wstx.util.BijectiveNsMap;
import java.util.HashSet;
import javax.xml.namespace.NamespaceContext;
import javax.xml.namespace.QName;
import javax.xml.stream.XMLStreamException;

/* JADX INFO: loaded from: classes.dex */
public final class SimpleOutputElement extends OutputElementBase {
    protected HashSet<AttrName> mAttrSet;
    protected String mLocalName;
    protected SimpleOutputElement mParent;
    protected String mPrefix;
    protected String mURI;

    public static final class AttrName implements Comparable<AttrName> {
        final int mHashCode;
        final String mLocalName;
        final String mNsURI;

        public AttrName(String str, String str2) {
            str = str == null ? "" : str;
            this.mNsURI = str;
            this.mLocalName = str2;
            this.mHashCode = (str.hashCode() * 31) ^ str2.hashCode();
        }

        @Override // java.lang.Comparable
        public int compareTo(AttrName attrName) {
            int iCompareTo = this.mNsURI.compareTo(attrName.mNsURI);
            return iCompareTo == 0 ? this.mLocalName.compareTo(attrName.mLocalName) : iCompareTo;
        }

        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            if (!(obj instanceof AttrName)) {
                return false;
            }
            AttrName attrName = (AttrName) obj;
            String str = attrName.mLocalName;
            String str2 = this.mLocalName;
            if (str != str2 && !str.equals(str2)) {
                return false;
            }
            String str3 = attrName.mNsURI;
            String str4 = this.mNsURI;
            return str3 == str4 || str3.equals(str4);
        }

        public int hashCode() {
            return this.mHashCode;
        }

        public String toString() {
            if (this.mNsURI.length() <= 0) {
                return this.mLocalName;
            }
            return "{" + this.mNsURI + "} " + this.mLocalName;
        }
    }

    private SimpleOutputElement() {
        this.mAttrSet = null;
        this.mParent = null;
        this.mPrefix = null;
        this.mLocalName = "";
        this.mURI = null;
    }

    private SimpleOutputElement(SimpleOutputElement simpleOutputElement, String str, String str2, String str3, BijectiveNsMap bijectiveNsMap) {
        super(simpleOutputElement, bijectiveNsMap);
        this.mAttrSet = null;
        this.mParent = simpleOutputElement;
        this.mPrefix = str;
        this.mLocalName = str2;
        this.mURI = str3;
    }

    public static SimpleOutputElement createRoot() {
        return new SimpleOutputElement();
    }

    private void relink(SimpleOutputElement simpleOutputElement, String str, String str2, String str3) {
        super.relink(simpleOutputElement);
        this.mParent = simpleOutputElement;
        this.mPrefix = str;
        this.mLocalName = str2;
        this.mURI = str3;
        BijectiveNsMap bijectiveNsMap = simpleOutputElement.mNsMapping;
        this.mNsMapping = bijectiveNsMap;
        this.mNsMapShared = bijectiveNsMap != null;
        this.mDefaultNsURI = simpleOutputElement.mDefaultNsURI;
        this.mRootNsContext = simpleOutputElement.mRootNsContext;
    }

    public void addToPool(SimpleOutputElement simpleOutputElement) {
        this.mParent = simpleOutputElement;
    }

    public void checkAttrWrite(String str, String str2) throws XMLStreamException {
        AttrName attrName = new AttrName(str, str2);
        if (this.mAttrSet == null) {
            this.mAttrSet = new HashSet<>();
        }
        if (this.mAttrSet.add(attrName)) {
            return;
        }
        throw new XMLStreamException("Duplicate attribute write for attribute '" + attrName + "'");
    }

    public SimpleOutputElement createChild(String str) {
        this.mAttrSet = null;
        return new SimpleOutputElement(this, null, str, this.mDefaultNsURI, this.mNsMapping);
    }

    public SimpleOutputElement createChild(String str, String str2, String str3) {
        this.mAttrSet = null;
        return new SimpleOutputElement(this, str, str2, str3, this.mNsMapping);
    }

    public String getLocalName() {
        return this.mLocalName;
    }

    public QName getName() {
        return this.mPrefix == null ? new QName(this.mURI, this.mLocalName) : new QName(this.mURI, this.mLocalName, this.mPrefix);
    }

    @Override // com.ctc.wstx.sw.OutputElementBase
    public String getNameDesc() {
        String str = this.mPrefix;
        if (str == null || str.length() <= 0) {
            String str2 = this.mLocalName;
            return (str2 == null || str2.length() <= 0) ? "#error" : this.mLocalName;
        }
        return this.mPrefix + ":" + this.mLocalName;
    }

    public String getNamespaceURI() {
        return this.mURI;
    }

    public SimpleOutputElement getParent() {
        return this.mParent;
    }

    public String getPrefix() {
        return this.mPrefix;
    }

    @Override // com.ctc.wstx.sw.OutputElementBase
    public boolean isRoot() {
        return this.mParent == null;
    }

    public SimpleOutputElement reuseAsChild(SimpleOutputElement simpleOutputElement, String str) {
        this.mAttrSet = null;
        SimpleOutputElement simpleOutputElement2 = this.mParent;
        relink(simpleOutputElement, null, str, this.mDefaultNsURI);
        return simpleOutputElement2;
    }

    public SimpleOutputElement reuseAsChild(SimpleOutputElement simpleOutputElement, String str, String str2, String str3) {
        this.mAttrSet = null;
        SimpleOutputElement simpleOutputElement2 = this.mParent;
        relink(simpleOutputElement, str, str2, str3);
        return simpleOutputElement2;
    }

    @Override // com.ctc.wstx.sw.OutputElementBase
    public void setDefaultNsUri(String str) {
        this.mDefaultNsURI = str;
    }

    public void setPrefix(String str) {
        this.mPrefix = str;
    }

    @Override // com.ctc.wstx.sw.OutputElementBase
    public final void setRootNsContext(NamespaceContext namespaceContext) {
        this.mRootNsContext = namespaceContext;
        String namespaceURI = namespaceContext.getNamespaceURI("");
        if (namespaceURI == null || namespaceURI.length() <= 0) {
            return;
        }
        this.mDefaultNsURI = namespaceURI;
    }
}
