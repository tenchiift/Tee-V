package com.ctc.wstx.sw;

import a9.b;
import com.ctc.wstx.api.WriterConfig;
import com.ctc.wstx.cfg.ErrorConsts;
import com.ctc.wstx.exc.WstxIOException;
import java.io.IOException;
import java.math.BigDecimal;
import java.math.BigInteger;
import javax.xml.namespace.QName;
import javax.xml.stream.XMLStreamException;
import org.codehaus.stax2.ri.typed.AsciiValueEncoder;
import org.codehaus.stax2.ri.typed.ValueEncoderFactory;
import org.codehaus.stax2.typed.Base64Variant;
import org.codehaus.stax2.typed.Base64Variants;
import org.codehaus.stax2.validation.XMLValidator;

/* JADX INFO: loaded from: classes.dex */
public abstract class TypedStreamWriter extends BaseStreamWriter {
    protected ValueEncoderFactory mValueEncoderFactory;

    public TypedStreamWriter(XmlWriter xmlWriter, String str, WriterConfig writerConfig) {
        super(xmlWriter, str, writerConfig);
    }

    private String serializeQName(QName qName) throws XMLStreamException {
        String strValidateQNamePrefix = validateQNamePrefix(qName);
        String localPart = qName.getLocalPart();
        return (strValidateQNamePrefix == null || strValidateQNamePrefix.length() == 0) ? localPart : b.c(strValidateQNamePrefix, ":", localPart);
    }

    public final ValueEncoderFactory valueEncoderFactory() {
        if (this.mValueEncoderFactory == null) {
            this.mValueEncoderFactory = new ValueEncoderFactory();
        }
        return this.mValueEncoderFactory;
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeBinary(Base64Variant base64Variant, byte[] bArr, int i10, int i11) throws XMLStreamException {
        writeTypedElement(valueEncoderFactory().getEncoder(base64Variant, bArr, i10, i11));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeBinary(byte[] bArr, int i10, int i11) throws XMLStreamException {
        writeTypedElement(valueEncoderFactory().getEncoder(Base64Variants.getDefaultVariant(), bArr, i10, i11));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeBinaryAttribute(String str, String str2, String str3, byte[] bArr) throws XMLStreamException {
        writeTypedAttribute(str, str2, str3, valueEncoderFactory().getEncoder(Base64Variants.getDefaultVariant(), bArr, 0, bArr.length));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeBinaryAttribute(Base64Variant base64Variant, String str, String str2, String str3, byte[] bArr) throws XMLStreamException {
        writeTypedAttribute(str, str2, str3, valueEncoderFactory().getEncoder(base64Variant, bArr, 0, bArr.length));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeBoolean(boolean z10) throws XMLStreamException {
        writeTypedElement(valueEncoderFactory().getEncoder(z10));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeBooleanAttribute(String str, String str2, String str3, boolean z10) throws XMLStreamException {
        writeTypedAttribute(str, str2, str3, valueEncoderFactory().getEncoder(z10));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeDecimal(BigDecimal bigDecimal) throws XMLStreamException {
        writeTypedElement(valueEncoderFactory().getScalarEncoder(bigDecimal.toString()));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeDecimalAttribute(String str, String str2, String str3, BigDecimal bigDecimal) throws XMLStreamException {
        writeTypedAttribute(str, str2, str3, valueEncoderFactory().getScalarEncoder(bigDecimal.toString()));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeDouble(double d10) throws XMLStreamException {
        writeTypedElement(valueEncoderFactory().getEncoder(d10));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeDoubleArray(double[] dArr, int i10, int i11) throws XMLStreamException {
        writeTypedElement(valueEncoderFactory().getEncoder(dArr, i10, i11));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeDoubleArrayAttribute(String str, String str2, String str3, double[] dArr) throws XMLStreamException {
        writeTypedAttribute(str, str2, str3, valueEncoderFactory().getEncoder(dArr, 0, dArr.length));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeDoubleAttribute(String str, String str2, String str3, double d10) throws XMLStreamException {
        writeTypedAttribute(str, str2, str3, valueEncoderFactory().getEncoder(d10));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeFloat(float f10) throws XMLStreamException {
        writeTypedElement(valueEncoderFactory().getEncoder(f10));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeFloatArray(float[] fArr, int i10, int i11) throws XMLStreamException {
        writeTypedElement(valueEncoderFactory().getEncoder(fArr, i10, i11));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeFloatArrayAttribute(String str, String str2, String str3, float[] fArr) throws XMLStreamException {
        writeTypedAttribute(str, str2, str3, valueEncoderFactory().getEncoder(fArr, 0, fArr.length));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeFloatAttribute(String str, String str2, String str3, float f10) throws XMLStreamException {
        writeTypedAttribute(str, str2, str3, valueEncoderFactory().getEncoder(f10));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeInt(int i10) throws XMLStreamException {
        writeTypedElement(valueEncoderFactory().getEncoder(i10));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public final void writeIntArray(int[] iArr, int i10, int i11) throws XMLStreamException {
        writeTypedElement(valueEncoderFactory().getEncoder(iArr, i10, i11));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeIntArrayAttribute(String str, String str2, String str3, int[] iArr) throws XMLStreamException {
        writeTypedAttribute(str, str2, str3, valueEncoderFactory().getEncoder(iArr, 0, iArr.length));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeIntAttribute(String str, String str2, String str3, int i10) throws XMLStreamException {
        writeTypedAttribute(str, str2, str3, valueEncoderFactory().getEncoder(i10));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeInteger(BigInteger bigInteger) throws XMLStreamException {
        writeTypedElement(valueEncoderFactory().getScalarEncoder(bigInteger.toString()));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeIntegerAttribute(String str, String str2, String str3, BigInteger bigInteger) throws XMLStreamException {
        writeTypedAttribute(str, str2, str3, valueEncoderFactory().getScalarEncoder(bigInteger.toString()));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeLong(long j) throws XMLStreamException {
        writeTypedElement(valueEncoderFactory().getEncoder(j));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeLongArray(long[] jArr, int i10, int i11) throws XMLStreamException {
        writeTypedElement(valueEncoderFactory().getEncoder(jArr, i10, i11));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeLongArrayAttribute(String str, String str2, String str3, long[] jArr) throws XMLStreamException {
        writeTypedAttribute(str, str2, str3, valueEncoderFactory().getEncoder(jArr, 0, jArr.length));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeLongAttribute(String str, String str2, String str3, long j) throws XMLStreamException {
        writeTypedAttribute(str, str2, str3, valueEncoderFactory().getEncoder(j));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeQName(QName qName) throws XMLStreamException {
        writeCharacters(serializeQName(qName));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamWriter
    public void writeQNameAttribute(String str, String str2, String str3, QName qName) throws XMLStreamException {
        writeAttribute(str, str2, str3, serializeQName(qName));
    }

    public abstract void writeTypedAttribute(String str, String str2, String str3, AsciiValueEncoder asciiValueEncoder) throws XMLStreamException;

    public final void writeTypedElement(AsciiValueEncoder asciiValueEncoder) throws XMLStreamException {
        if (this.mStartElementOpen) {
            closeStartElement(this.mEmptyElement);
        }
        if (this.mCheckStructure && inPrologOrEpilog()) {
            BaseStreamWriter.reportNwfStructure(ErrorConsts.WERR_PROLOG_NONWS_TEXT);
        }
        if (this.mVldContent <= 1) {
            reportInvalidContent(4);
        }
        try {
            XMLValidator xMLValidator = this.mVldContent == 3 ? this.mValidator : null;
            if (xMLValidator == null) {
                this.mWriter.writeTypedElement(asciiValueEncoder);
            } else {
                this.mWriter.writeTypedElement(asciiValueEncoder, xMLValidator, getCopyBuffer());
            }
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }
}
