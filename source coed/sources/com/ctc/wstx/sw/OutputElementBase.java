package com.ctc.wstx.sw;

import com.ctc.wstx.util.BijectiveNsMap;
import com.ctc.wstx.util.DataUtil;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.xml.namespace.NamespaceContext;
import javax.xml.stream.XMLStreamException;

/* JADX INFO: loaded from: classes.dex */
public abstract class OutputElementBase implements NamespaceContext {
    protected static final BijectiveNsMap DEFAULT_XML_BINDINGS = BijectiveNsMap.createEmpty();
    public static final int PREFIX_MISBOUND = 2;
    public static final int PREFIX_OK = 1;
    public static final int PREFIX_UNBOUND = 0;
    protected static final String sXmlNsPrefix = "xml";
    protected static final String sXmlNsURI = "http://www.w3.org/XML/1998/namespace";
    protected String mDefaultNsURI;
    protected boolean mNsMapShared;
    protected BijectiveNsMap mNsMapping;
    protected NamespaceContext mRootNsContext;

    public OutputElementBase() {
        this.mNsMapping = null;
        this.mNsMapShared = false;
        this.mDefaultNsURI = "";
        this.mRootNsContext = null;
    }

    public OutputElementBase(OutputElementBase outputElementBase, BijectiveNsMap bijectiveNsMap) {
        this.mNsMapping = bijectiveNsMap;
        this.mNsMapShared = bijectiveNsMap != null;
        this.mDefaultNsURI = outputElementBase.mDefaultNsURI;
        this.mRootNsContext = outputElementBase.mRootNsContext;
    }

    public final void addPrefix(String str, String str2) {
        BijectiveNsMap bijectiveNsMap = this.mNsMapping;
        if (bijectiveNsMap == null) {
            this.mNsMapping = BijectiveNsMap.createEmpty();
        } else if (this.mNsMapShared) {
            this.mNsMapping = bijectiveNsMap.createChild();
            this.mNsMapShared = false;
        }
        this.mNsMapping.addMapping(str, str2);
    }

    public final String generateMapping(String str, String str2, int[] iArr) {
        BijectiveNsMap bijectiveNsMap = this.mNsMapping;
        if (bijectiveNsMap == null) {
            this.mNsMapping = BijectiveNsMap.createEmpty();
        } else if (this.mNsMapShared) {
            this.mNsMapping = bijectiveNsMap.createChild();
            this.mNsMapShared = false;
        }
        return this.mNsMapping.addGeneratedMapping(str, this.mRootNsContext, str2, iArr);
    }

    public final String getDefaultNsUri() {
        return this.mDefaultNsURI;
    }

    public final String getExplicitPrefix(String str) {
        String prefix;
        BijectiveNsMap bijectiveNsMap = this.mNsMapping;
        if (bijectiveNsMap == null) {
            bijectiveNsMap = DEFAULT_XML_BINDINGS;
        }
        String strFindPrefixByUri = bijectiveNsMap.findPrefixByUri(str);
        if (strFindPrefixByUri != null) {
            return strFindPrefixByUri;
        }
        NamespaceContext namespaceContext = this.mRootNsContext;
        if (namespaceContext == null || (prefix = namespaceContext.getPrefix(str)) == null || prefix.length() <= 0) {
            return null;
        }
        return prefix;
    }

    public abstract String getNameDesc();

    @Override // javax.xml.namespace.NamespaceContext
    public final String getNamespaceURI(String str) {
        if (str.length() == 0) {
            return this.mDefaultNsURI;
        }
        BijectiveNsMap bijectiveNsMap = this.mNsMapping;
        if (bijectiveNsMap == null) {
            bijectiveNsMap = DEFAULT_XML_BINDINGS;
        }
        String strFindUriByPrefix = bijectiveNsMap.findUriByPrefix(str);
        if (strFindUriByPrefix != null) {
            return strFindUriByPrefix;
        }
        NamespaceContext namespaceContext = this.mRootNsContext;
        if (namespaceContext != null) {
            return namespaceContext.getNamespaceURI(str);
        }
        return null;
    }

    @Override // javax.xml.namespace.NamespaceContext
    public final String getPrefix(String str) {
        if (this.mDefaultNsURI.equals(str)) {
            return "";
        }
        BijectiveNsMap bijectiveNsMap = this.mNsMapping;
        if (bijectiveNsMap == null) {
            bijectiveNsMap = DEFAULT_XML_BINDINGS;
        }
        String strFindPrefixByUri = bijectiveNsMap.findPrefixByUri(str);
        if (strFindPrefixByUri != null) {
            return strFindPrefixByUri;
        }
        NamespaceContext namespaceContext = this.mRootNsContext;
        if (namespaceContext != null) {
            return namespaceContext.getPrefix(str);
        }
        return null;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // javax.xml.namespace.NamespaceContext
    public final Iterator<String> getPrefixes(String str) {
        ArrayList arrayList;
        if (this.mDefaultNsURI.equals(str)) {
            ArrayList arrayList2 = new ArrayList();
            arrayList2.add("");
            arrayList = arrayList2;
        } else {
            arrayList = null;
        }
        BijectiveNsMap bijectiveNsMap = this.mNsMapping;
        List arrayList3 = arrayList;
        if (bijectiveNsMap != null) {
            arrayList3 = bijectiveNsMap.getPrefixesBoundToUri(str, arrayList);
        }
        NamespaceContext namespaceContext = this.mRootNsContext;
        if (namespaceContext != null) {
            Iterator prefixes = namespaceContext.getPrefixes(str);
            while (prefixes.hasNext()) {
                String str2 = (String) prefixes.next();
                if (str2.length() != 0) {
                    if (arrayList3 == null) {
                        arrayList3 = new ArrayList();
                    } else if (arrayList3.contains(str2)) {
                    }
                    arrayList3.add(str2);
                }
            }
        }
        return arrayList3 == null ? DataUtil.emptyIterator() : arrayList3.iterator();
    }

    public final int isPrefixValid(String str, String str2, boolean z10) throws XMLStreamException {
        NamespaceContext namespaceContext;
        if (str2 == null) {
            str2 = "";
        }
        if (str == null || str.length() == 0) {
            if (z10) {
                String str3 = this.mDefaultNsURI;
                if (str2 == str3 || str2.equals(str3)) {
                    return 1;
                }
            } else if (str2.length() == 0) {
                return 1;
            }
            return 2;
        }
        if (str.equals(sXmlNsPrefix)) {
            if (!str2.equals("http://www.w3.org/XML/1998/namespace")) {
                throwOutputError("Namespace prefix 'xml' can not be bound to non-default namespace ('" + str2 + "'); has to be the default 'http://www.w3.org/XML/1998/namespace'");
            }
            return 1;
        }
        BijectiveNsMap bijectiveNsMap = this.mNsMapping;
        String strFindUriByPrefix = bijectiveNsMap != null ? bijectiveNsMap.findUriByPrefix(str) : null;
        if (strFindUriByPrefix == null && (namespaceContext = this.mRootNsContext) != null) {
            strFindUriByPrefix = namespaceContext.getNamespaceURI(str);
        }
        if (strFindUriByPrefix == null) {
            return 0;
        }
        return (strFindUriByPrefix == str2 || strFindUriByPrefix.equals(str2)) ? 1 : 2;
    }

    public abstract boolean isRoot();

    public void relink(OutputElementBase outputElementBase) {
        BijectiveNsMap bijectiveNsMap = outputElementBase.mNsMapping;
        this.mNsMapping = bijectiveNsMap;
        this.mNsMapShared = bijectiveNsMap != null;
        this.mDefaultNsURI = outputElementBase.mDefaultNsURI;
        this.mRootNsContext = outputElementBase.mRootNsContext;
    }

    public abstract void setDefaultNsUri(String str);

    public abstract void setRootNsContext(NamespaceContext namespaceContext);

    public final void throwOutputError(String str) throws XMLStreamException {
        throw new XMLStreamException(str);
    }
}
