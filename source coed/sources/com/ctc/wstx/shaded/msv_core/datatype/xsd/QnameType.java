package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import a9.b;
import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;
import com.ctc.wstx.shaded.msv_core.datatype.SerializationContext;

/* JADX INFO: loaded from: classes.dex */
public class QnameType extends BuiltinAtomicType implements Discrete {
    private static final long serialVersionUID = 1;
    public static final QnameType theInstance = new QnameType();

    private QnameType() {
        super("QName");
    }

    private String serialize(String str, String str2, SerializationContext serializationContext) {
        String namespacePrefix = serializationContext.getNamespacePrefix(str);
        return namespacePrefix == null ? str2 : b.c(namespacePrefix, ":", str2);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.ConcreteType, com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public Object _createJavaObject(String str, ValidationContext validationContext) {
        QnameValueType qnameValueType = (QnameValueType) createValue(str, validationContext);
        if (qnameValueType == null) {
            return null;
        }
        return new String[]{qnameValueType.namespaceURI, qnameValueType.localPart};
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public Object _createValue(String str, ValidationContext validationContext) {
        String strResolveNamespacePrefix;
        int iIndexOf = str.indexOf(58);
        if (iIndexOf <= 0) {
            if (!XmlNames.isUnqualifiedName(str)) {
                return null;
            }
            strResolveNamespacePrefix = validationContext.resolveNamespacePrefix("");
        } else {
            if (str.lastIndexOf(58) != iIndexOf) {
                return null;
            }
            String strSubstring = str.substring(0, iIndexOf);
            str = str.substring(iIndexOf + 1);
            if (!XmlNames.isUnqualifiedName(strSubstring) || !XmlNames.isUnqualifiedName(str)) {
                return null;
            }
            strResolveNamespacePrefix = validationContext.resolveNamespacePrefix(strSubstring);
        }
        if (strResolveNamespacePrefix == null) {
            return null;
        }
        return new QnameValueType(strResolveNamespacePrefix, str);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public boolean checkFormat(String str, ValidationContext validationContext) {
        int iIndexOf = str.indexOf(58);
        if (iIndexOf <= 0) {
            return XmlNames.isUnqualifiedName(str);
        }
        if (str.lastIndexOf(58) != iIndexOf) {
            return false;
        }
        String strSubstring = str.substring(0, iIndexOf);
        return XmlNames.isUnqualifiedName(strSubstring) && XmlNames.isUnqualifiedName(str.substring(iIndexOf + 1)) && validationContext.resolveNamespacePrefix(strSubstring) != null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public String convertToLexicalValue(Object obj, SerializationContext serializationContext) {
        if (!(obj instanceof QnameValueType)) {
            throw new UnsupportedOperationException();
        }
        QnameValueType qnameValueType = (QnameValueType) obj;
        return serialize(qnameValueType.namespaceURI, qnameValueType.localPart, serializationContext);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.Discrete
    public final int countLength(Object obj) {
        QnameValueType qnameValueType = (QnameValueType) obj;
        return UnicodeUtil.countLength(qnameValueType.localPart) + UnicodeUtil.countLength(qnameValueType.namespaceURI);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public final XSDatatype getBaseType() {
        return SimpleURType.theInstance;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.DatabindableDatatype
    public Class getJavaObjectType() {
        return String[].class;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl, com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype
    public boolean isContextDependent() {
        return true;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public final int isFacetApplicable(String str) {
        return (str.equals(XSDatatype.FACET_PATTERN) || str.equals(XSDatatype.FACET_ENUMERATION) || str.equals(XSDatatype.FACET_WHITESPACE) || str.equals(XSDatatype.FACET_LENGTH) || str.equals(XSDatatype.FACET_MAXLENGTH) || str.equals(XSDatatype.FACET_MINLENGTH)) ? 0 : -2;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.ConcreteType, com.ctc.wstx.shaded.msv_core.datatype.DatabindableDatatype
    public String serializeJavaObject(Object obj, SerializationContext serializationContext) {
        if (!(obj instanceof String[])) {
            throw new IllegalArgumentException();
        }
        String[] strArr = (String[]) obj;
        if (strArr.length == 2) {
            return serialize(strArr[0], strArr[1], serializationContext);
        }
        throw new IllegalArgumentException();
    }
}
