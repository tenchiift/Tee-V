package org.codehaus.stax2.validation;

import javax.xml.namespace.QName;
import javax.xml.stream.Location;
import javax.xml.stream.XMLStreamException;

/* JADX INFO: loaded from: classes.dex */
public interface ValidationContext {
    int addDefaultAttribute(String str, String str2, String str3, String str4) throws XMLStreamException;

    int findAttributeIndex(String str, String str2);

    int getAttributeCount();

    String getAttributeLocalName(int i10);

    String getAttributeNamespace(int i10);

    String getAttributePrefix(int i10);

    String getAttributeType(int i10);

    String getAttributeValue(int i10);

    String getAttributeValue(String str, String str2);

    String getBaseUri();

    QName getCurrentElementName();

    String getNamespaceURI(String str);

    Location getValidationLocation();

    String getXmlVersion();

    boolean isNotationDeclared(String str);

    boolean isUnparsedEntityDeclared(String str);

    void reportProblem(XMLValidationProblem xMLValidationProblem) throws XMLStreamException;
}
