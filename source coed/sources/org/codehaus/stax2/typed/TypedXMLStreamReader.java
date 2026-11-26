package org.codehaus.stax2.typed;

import java.math.BigDecimal;
import java.math.BigInteger;
import javax.xml.namespace.QName;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.XMLStreamReader;

/* JADX INFO: loaded from: classes.dex */
public interface TypedXMLStreamReader extends XMLStreamReader {
    void getAttributeAs(int i10, TypedValueDecoder typedValueDecoder) throws XMLStreamException;

    int getAttributeAsArray(int i10, TypedArrayDecoder typedArrayDecoder) throws XMLStreamException;

    byte[] getAttributeAsBinary(int i10) throws XMLStreamException;

    byte[] getAttributeAsBinary(int i10, Base64Variant base64Variant) throws XMLStreamException;

    boolean getAttributeAsBoolean(int i10) throws XMLStreamException;

    BigDecimal getAttributeAsDecimal(int i10) throws XMLStreamException;

    double getAttributeAsDouble(int i10) throws XMLStreamException;

    double[] getAttributeAsDoubleArray(int i10) throws XMLStreamException;

    float getAttributeAsFloat(int i10) throws XMLStreamException;

    float[] getAttributeAsFloatArray(int i10) throws XMLStreamException;

    int getAttributeAsInt(int i10) throws XMLStreamException;

    int[] getAttributeAsIntArray(int i10) throws XMLStreamException;

    BigInteger getAttributeAsInteger(int i10) throws XMLStreamException;

    long getAttributeAsLong(int i10) throws XMLStreamException;

    long[] getAttributeAsLongArray(int i10) throws XMLStreamException;

    QName getAttributeAsQName(int i10) throws XMLStreamException;

    int getAttributeIndex(String str, String str2);

    void getElementAs(TypedValueDecoder typedValueDecoder) throws XMLStreamException;

    byte[] getElementAsBinary() throws XMLStreamException;

    byte[] getElementAsBinary(Base64Variant base64Variant) throws XMLStreamException;

    boolean getElementAsBoolean() throws XMLStreamException;

    BigDecimal getElementAsDecimal() throws XMLStreamException;

    double getElementAsDouble() throws XMLStreamException;

    float getElementAsFloat() throws XMLStreamException;

    int getElementAsInt() throws XMLStreamException;

    BigInteger getElementAsInteger() throws XMLStreamException;

    long getElementAsLong() throws XMLStreamException;

    QName getElementAsQName() throws XMLStreamException;

    int readElementAsArray(TypedArrayDecoder typedArrayDecoder) throws XMLStreamException;

    int readElementAsBinary(byte[] bArr, int i10, int i11) throws XMLStreamException;

    int readElementAsBinary(byte[] bArr, int i10, int i11, Base64Variant base64Variant) throws XMLStreamException;

    int readElementAsDoubleArray(double[] dArr, int i10, int i11) throws XMLStreamException;

    int readElementAsFloatArray(float[] fArr, int i10, int i11) throws XMLStreamException;

    int readElementAsIntArray(int[] iArr, int i10, int i11) throws XMLStreamException;

    int readElementAsLongArray(long[] jArr, int i10, int i11) throws XMLStreamException;
}
