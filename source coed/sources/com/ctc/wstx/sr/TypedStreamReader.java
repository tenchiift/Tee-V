package com.ctc.wstx.sr;

import a0.g;
import a9.b;
import androidx.appcompat.widget.p;
import com.ctc.wstx.api.ReaderConfig;
import com.ctc.wstx.cfg.ErrorConsts;
import com.ctc.wstx.io.BranchingReaderSource;
import com.ctc.wstx.io.InputBootstrapper;
import com.ctc.wstx.io.WstxInputData;
import java.math.BigDecimal;
import java.math.BigInteger;
import javax.xml.namespace.QName;
import javax.xml.stream.XMLStreamException;
import org.codehaus.stax2.ri.Stax2Util;
import org.codehaus.stax2.ri.typed.CharArrayBase64Decoder;
import org.codehaus.stax2.ri.typed.ValueDecoderFactory;
import org.codehaus.stax2.typed.Base64Variant;
import org.codehaus.stax2.typed.Base64Variants;
import org.codehaus.stax2.typed.TypedArrayDecoder;
import org.codehaus.stax2.typed.TypedValueDecoder;
import org.codehaus.stax2.typed.TypedXMLStreamException;

/* JADX INFO: loaded from: classes.dex */
public class TypedStreamReader extends BasicStreamReader {
    protected static final int MASK_TYPED_ACCESS_ARRAY = 4182;
    protected static final int MASK_TYPED_ACCESS_BINARY = 4178;
    static final int MIN_BINARY_CHUNK = 2000;
    protected CharArrayBase64Decoder _base64Decoder;
    protected ValueDecoderFactory _decoderFactory;

    public TypedStreamReader(InputBootstrapper inputBootstrapper, BranchingReaderSource branchingReaderSource, ReaderCreator readerCreator, ReaderConfig readerConfig, InputElementStack inputElementStack, boolean z10) throws XMLStreamException {
        super(inputBootstrapper, branchingReaderSource, readerCreator, readerConfig, inputElementStack, z10);
        this._base64Decoder = null;
    }

    private void _handleEmptyValue(TypedValueDecoder typedValueDecoder) throws XMLStreamException {
        try {
            typedValueDecoder.handleEmptyValue();
        } catch (IllegalArgumentException e10) {
            throw _constructTypeException(e10, "");
        }
    }

    private final void _initBinaryChunks(Base64Variant base64Variant, CharArrayBase64Decoder charArrayBase64Decoder, int i10, boolean z10) throws XMLStreamException {
        if (i10 == 4) {
            if (this.mTokenState < this.mStTextThreshold) {
                this.mTokenState = readTextSecondary(2000, false) ? 3 : 2;
            }
        } else {
            if (i10 != 12) {
                throw _constructUnexpectedInTyped(i10);
            }
            if (this.mTokenState < this.mStTextThreshold) {
                this.mTokenState = readCDataSecondary(2000) ? 3 : 2;
            }
        }
        this.mTextBuffer.initBinaryChunks(base64Variant, charArrayBase64Decoder, z10);
    }

    public static TypedStreamReader createStreamReader(BranchingReaderSource branchingReaderSource, ReaderCreator readerCreator, ReaderConfig readerConfig, InputBootstrapper inputBootstrapper, boolean z10) throws XMLStreamException {
        return new TypedStreamReader(inputBootstrapper, branchingReaderSource, readerCreator, readerConfig, BasicStreamReader.createElementStack(readerConfig), z10);
    }

    public CharArrayBase64Decoder _base64Decoder() {
        if (this._base64Decoder == null) {
            this._base64Decoder = new CharArrayBase64Decoder();
        }
        return this._base64Decoder;
    }

    public TypedXMLStreamException _constructTypeException(IllegalArgumentException illegalArgumentException, String str) {
        return new TypedXMLStreamException(str, illegalArgumentException.getMessage(), getStartLocation(), illegalArgumentException);
    }

    public ValueDecoderFactory _decoderFactory() {
        if (this._decoderFactory == null) {
            this._decoderFactory = new ValueDecoderFactory();
        }
        return this._decoderFactory;
    }

    public QName _verifyQName(QName qName) throws TypedXMLStreamException {
        String localPart = qName.getLocalPart();
        int iFindIllegalNameChar = WstxInputData.findIllegalNameChar(localPart, this.mCfgNsEnabled, this.mXml11);
        if (iFindIllegalNameChar < 0) {
            return qName;
        }
        String prefix = qName.getPrefix();
        throw _constructTypeException("Invalid local name \"" + localPart + "\" (character at #" + iFindIllegalNameChar + " is invalid)", (prefix == null || prefix.length() <= 0) ? localPart : b.c(prefix, ":", localPart));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public void getAttributeAs(int i10, TypedValueDecoder typedValueDecoder) throws XMLStreamException {
        if (this.mCurrToken != 1) {
            throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_STELEM);
        }
        try {
            this.mAttrCollector.decodeValue(i10, typedValueDecoder);
        } catch (IllegalArgumentException e10) {
            throw _constructTypeException(e10, this.mAttrCollector.getValue(i10));
        }
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public int getAttributeAsArray(int i10, TypedArrayDecoder typedArrayDecoder) throws XMLStreamException {
        if (this.mCurrToken == 1) {
            return this.mAttrCollector.decodeValues(i10, typedArrayDecoder, this);
        }
        throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_STELEM);
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public byte[] getAttributeAsBinary(int i10) throws XMLStreamException {
        return getAttributeAsBinary(i10, Base64Variants.getDefaultVariant());
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public byte[] getAttributeAsBinary(int i10, Base64Variant base64Variant) throws XMLStreamException {
        return this.mAttrCollector.decodeBinary(i10, base64Variant, _base64Decoder(), this);
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public boolean getAttributeAsBoolean(int i10) throws XMLStreamException {
        ValueDecoderFactory.BooleanDecoder booleanDecoder = _decoderFactory().getBooleanDecoder();
        getAttributeAs(i10, booleanDecoder);
        return booleanDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public BigDecimal getAttributeAsDecimal(int i10) throws XMLStreamException {
        ValueDecoderFactory.DecimalDecoder decimalDecoder = _decoderFactory().getDecimalDecoder();
        getAttributeAs(i10, decimalDecoder);
        return decimalDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public double getAttributeAsDouble(int i10) throws XMLStreamException {
        ValueDecoderFactory.DoubleDecoder doubleDecoder = _decoderFactory().getDoubleDecoder();
        getAttributeAs(i10, doubleDecoder);
        return doubleDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public double[] getAttributeAsDoubleArray(int i10) throws XMLStreamException {
        ValueDecoderFactory.DoubleArrayDecoder doubleArrayDecoder = _decoderFactory().getDoubleArrayDecoder();
        getAttributeAsArray(i10, doubleArrayDecoder);
        return doubleArrayDecoder.getValues();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public float getAttributeAsFloat(int i10) throws XMLStreamException {
        ValueDecoderFactory.FloatDecoder floatDecoder = _decoderFactory().getFloatDecoder();
        getAttributeAs(i10, floatDecoder);
        return floatDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public float[] getAttributeAsFloatArray(int i10) throws XMLStreamException {
        ValueDecoderFactory.FloatArrayDecoder floatArrayDecoder = _decoderFactory().getFloatArrayDecoder();
        getAttributeAsArray(i10, floatArrayDecoder);
        return floatArrayDecoder.getValues();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public int getAttributeAsInt(int i10) throws XMLStreamException {
        ValueDecoderFactory.IntDecoder intDecoder = _decoderFactory().getIntDecoder();
        getAttributeAs(i10, intDecoder);
        return intDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public int[] getAttributeAsIntArray(int i10) throws XMLStreamException {
        ValueDecoderFactory.IntArrayDecoder intArrayDecoder = _decoderFactory().getIntArrayDecoder();
        getAttributeAsArray(i10, intArrayDecoder);
        return intArrayDecoder.getValues();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public BigInteger getAttributeAsInteger(int i10) throws XMLStreamException {
        ValueDecoderFactory.IntegerDecoder integerDecoder = _decoderFactory().getIntegerDecoder();
        getAttributeAs(i10, integerDecoder);
        return integerDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public long getAttributeAsLong(int i10) throws XMLStreamException {
        ValueDecoderFactory.LongDecoder longDecoder = _decoderFactory().getLongDecoder();
        getAttributeAs(i10, longDecoder);
        return longDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public long[] getAttributeAsLongArray(int i10) throws XMLStreamException {
        ValueDecoderFactory.LongArrayDecoder longArrayDecoder = _decoderFactory().getLongArrayDecoder();
        getAttributeAsArray(i10, longArrayDecoder);
        return longArrayDecoder.getValues();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public QName getAttributeAsQName(int i10) throws XMLStreamException {
        ValueDecoderFactory.QNameDecoder qNameDecoder = _decoderFactory().getQNameDecoder(getNamespaceContext());
        getAttributeAs(i10, qNameDecoder);
        return _verifyQName(qNameDecoder.getValue());
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public int getAttributeIndex(String str, String str2) {
        if (this.mCurrToken == 1) {
            return this.mElementStack.findAttributeIndex(str, str2);
        }
        throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_STELEM);
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public void getElementAs(TypedValueDecoder typedValueDecoder) throws XMLStreamException {
        if (this.mCurrToken != 1) {
            throwParseError(ErrorConsts.ERR_STATE_NOT_STELEM);
        }
        if (this.mStEmptyElem) {
            this.mStEmptyElem = false;
            this.mCurrToken = 2;
            _handleEmptyValue(typedValueDecoder);
            return;
        }
        while (true) {
            int next = next();
            if (next == 2) {
                _handleEmptyValue(typedValueDecoder);
                return;
            }
            if (next != 5 && next != 3) {
                if (((1 << next) & 4688) == 0) {
                    throwParseError("Expected a text token, got " + tokenTypeDesc(next) + ".");
                }
                if (this.mTokenState < 3) {
                    readCoalescedText(this.mCurrToken, false);
                }
                int i10 = this.mInputPtr;
                if (i10 + 1 < this.mInputEnd) {
                    char[] cArr = this.mInputBuffer;
                    if (cArr[i10] == '<' && cArr[i10 + 1] == '/') {
                        this.mInputPtr = i10 + 2;
                        this.mCurrToken = 2;
                        try {
                            this.mTextBuffer.decode(typedValueDecoder);
                            readEndElem();
                            return;
                        } catch (IllegalArgumentException e10) {
                            throw _constructTypeException(e10, this.mTextBuffer.contentsAsString());
                        }
                    }
                }
                StringBuilder sbContentsAsStringBuilder = this.mTextBuffer.contentsAsStringBuilder((this.mTextBuffer.size() >> 1) + 1);
                while (true) {
                    int next2 = next();
                    if (next2 == 2) {
                        break;
                    }
                    if (((1 << next2) & 4688) != 0) {
                        if (this.mTokenState < 3) {
                            readCoalescedText(next2, false);
                        }
                        this.mTextBuffer.contentsToStringBuilder(sbContentsAsStringBuilder);
                    } else if (next2 != 5 && next2 != 3) {
                        throwParseError("Expected a text token, got " + tokenTypeDesc(next2) + ".");
                    }
                }
                String string = sbContentsAsStringBuilder.toString();
                String strTrimSpaces = Stax2Util.trimSpaces(string);
                if (strTrimSpaces == null) {
                    _handleEmptyValue(typedValueDecoder);
                    return;
                }
                try {
                    typedValueDecoder.decode(strTrimSpaces);
                    return;
                } catch (IllegalArgumentException e11) {
                    throw _constructTypeException(e11, string);
                }
            }
        }
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public final byte[] getElementAsBinary() throws XMLStreamException {
        return getElementAsBinary(Base64Variants.getDefaultVariant());
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public byte[] getElementAsBinary(Base64Variant base64Variant) throws XMLStreamException {
        Stax2Util.ByteAggregator byteAggregator = _base64Decoder().getByteAggregator();
        byte[] bArrStartAggregation = byteAggregator.startAggregation();
        while (true) {
            int length = bArrStartAggregation.length;
            int i10 = 0;
            do {
                int elementAsBinary = readElementAsBinary(bArrStartAggregation, i10, length, base64Variant);
                if (elementAsBinary < 1) {
                    return byteAggregator.aggregateAll(bArrStartAggregation, i10);
                }
                i10 += elementAsBinary;
                length -= elementAsBinary;
            } while (length > 0);
            bArrStartAggregation = byteAggregator.addFullBlock(bArrStartAggregation);
        }
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public boolean getElementAsBoolean() throws XMLStreamException {
        ValueDecoderFactory.BooleanDecoder booleanDecoder = _decoderFactory().getBooleanDecoder();
        getElementAs(booleanDecoder);
        return booleanDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public BigDecimal getElementAsDecimal() throws XMLStreamException {
        ValueDecoderFactory.DecimalDecoder decimalDecoder = _decoderFactory().getDecimalDecoder();
        getElementAs(decimalDecoder);
        return decimalDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public double getElementAsDouble() throws XMLStreamException {
        ValueDecoderFactory.DoubleDecoder doubleDecoder = _decoderFactory().getDoubleDecoder();
        getElementAs(doubleDecoder);
        return doubleDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public float getElementAsFloat() throws XMLStreamException {
        ValueDecoderFactory.FloatDecoder floatDecoder = _decoderFactory().getFloatDecoder();
        getElementAs(floatDecoder);
        return floatDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public int getElementAsInt() throws XMLStreamException {
        ValueDecoderFactory.IntDecoder intDecoder = _decoderFactory().getIntDecoder();
        getElementAs(intDecoder);
        return intDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public BigInteger getElementAsInteger() throws XMLStreamException {
        ValueDecoderFactory.IntegerDecoder integerDecoder = _decoderFactory().getIntegerDecoder();
        getElementAs(integerDecoder);
        return integerDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public long getElementAsLong() throws XMLStreamException {
        ValueDecoderFactory.LongDecoder longDecoder = _decoderFactory().getLongDecoder();
        getElementAs(longDecoder);
        return longDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public QName getElementAsQName() throws XMLStreamException {
        ValueDecoderFactory.QNameDecoder qNameDecoder = _decoderFactory().getQNameDecoder(getNamespaceContext());
        getElementAs(qNameDecoder);
        return _verifyQName(qNameDecoder.getValue());
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public final int readElementAsArray(TypedArrayDecoder typedArrayDecoder) throws XMLStreamException {
        int next = this.mCurrToken;
        if (((1 << next) & MASK_TYPED_ACCESS_ARRAY) == 0) {
            throwNotTextualOrElem(next);
        }
        if (next == 1) {
            if (!this.mStEmptyElem) {
                while (true) {
                    next = next();
                    if (next != 2) {
                        if (next != 5 && next != 3) {
                            if (next != 4 && next != 12) {
                                throw _constructUnexpectedInTyped(next);
                            }
                            break;
                            break;
                        }
                    } else {
                        return -1;
                    }
                }
            } else {
                this.mStEmptyElem = false;
                this.mCurrToken = 2;
                return -1;
            }
        }
        int iDecodeElements = 0;
        while (next != 2) {
            if (next == 4 || next == 12 || next == 6) {
                if (this.mTokenState < 3) {
                    readCoalescedText(next, false);
                }
                iDecodeElements += this.mTextBuffer.decodeElements(typedArrayDecoder, this);
                if (!typedArrayDecoder.hasRoom()) {
                    break;
                }
                next = next();
            } else {
                if (next != 5 && next != 3) {
                    throw _constructUnexpectedInTyped(next);
                }
                next = next();
            }
        }
        if (iDecodeElements > 0) {
            return iDecodeElements;
        }
        return -1;
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public final int readElementAsBinary(byte[] bArr, int i10, int i11) throws XMLStreamException {
        return readElementAsBinary(bArr, i10, i11, Base64Variants.getDefaultVariant());
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public int readElementAsBinary(byte[] bArr, int i10, int i11, Base64Variant base64Variant) throws XMLStreamException {
        int next;
        int i12 = i10;
        int i13 = i11;
        if (bArr == null) {
            throw new IllegalArgumentException("resultBuffer is null");
        }
        if (i12 < 0) {
            throw new IllegalArgumentException(g.c(p.b(i12, "Illegal offset (", "), must be [0, "), bArr.length, "["));
        }
        int i14 = 1;
        if (i13 < 1 || i12 + i13 > bArr.length) {
            if (i13 == 0) {
                return 0;
            }
            StringBuilder sbB = p.b(i13, "Illegal maxLength (", "), has to be positive number, and offset+maxLength can not exceed");
            sbB.append(bArr.length);
            throw new IllegalArgumentException(sbB.toString());
        }
        CharArrayBase64Decoder charArrayBase64Decoder_base64Decoder = _base64Decoder();
        int i15 = this.mCurrToken;
        if (((1 << i15) & MASK_TYPED_ACCESS_BINARY) != 0) {
            if (i15 == 1) {
                if (!this.mStEmptyElem) {
                    while (true) {
                        int next2 = next();
                        if (next2 != 2) {
                            if (next2 != 5 && next2 != 3) {
                                if (this.mTokenState < this.mStTextThreshold) {
                                    finishToken(false);
                                }
                                _initBinaryChunks(base64Variant, charArrayBase64Decoder_base64Decoder, next2, true);
                                break;
                            }
                        } else {
                            return -1;
                        }
                    }
                } else {
                    this.mStEmptyElem = false;
                    this.mCurrToken = 2;
                    return -1;
                }
            }
        } else if (i15 != 2) {
            throwNotTextualOrElem(i15);
        } else if (!charArrayBase64Decoder_base64Decoder.hasData()) {
            return -1;
        }
        int i16 = 0;
        while (true) {
            try {
                int iDecode = charArrayBase64Decoder_base64Decoder.decode(bArr, i12, i13);
                i12 += iDecode;
                i16 += iDecode;
                i13 -= iDecode;
                if (i13 < i14 || this.mCurrToken == 2) {
                    break;
                }
                while (true) {
                    next = next();
                    if (next != 5 && next != 3 && next != 6) {
                        break;
                    }
                }
                if (next == 2) {
                    int iEndOfContent = charArrayBase64Decoder_base64Decoder.endOfContent();
                    if (iEndOfContent < 0) {
                        throw _constructTypeException("Incomplete base64 triplet at the end of decoded content", "");
                    }
                    if (iEndOfContent <= 0) {
                        break;
                    }
                } else {
                    if (this.mTokenState < this.mStTextThreshold) {
                        finishToken(false);
                    }
                    _initBinaryChunks(base64Variant, charArrayBase64Decoder_base64Decoder, next, false);
                }
                i14 = 1;
            } catch (IllegalArgumentException e10) {
                throw _constructTypeException(e10.getMessage(), "");
            }
        }
        if (i16 > 0) {
            return i16;
        }
        return -1;
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public int readElementAsDoubleArray(double[] dArr, int i10, int i11) throws XMLStreamException {
        return readElementAsArray(_decoderFactory().getDoubleArrayDecoder(dArr, i10, i11));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public int readElementAsFloatArray(float[] fArr, int i10, int i11) throws XMLStreamException {
        return readElementAsArray(_decoderFactory().getFloatArrayDecoder(fArr, i10, i11));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public int readElementAsIntArray(int[] iArr, int i10, int i11) throws XMLStreamException {
        return readElementAsArray(_decoderFactory().getIntArrayDecoder(iArr, i10, i11));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public int readElementAsLongArray(long[] jArr, int i10, int i11) throws XMLStreamException {
        return readElementAsArray(_decoderFactory().getLongArrayDecoder(jArr, i10, i11));
    }
}
