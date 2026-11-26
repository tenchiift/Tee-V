package com.ctc.wstx.io;

import androidx.mediarouter.media.x;
import com.ctc.wstx.api.ReaderConfig;
import com.ctc.wstx.cfg.ParsingErrorMsgs;
import com.ctc.wstx.cfg.XmlConsts;
import com.ctc.wstx.exc.WstxEOFException;
import com.ctc.wstx.exc.WstxException;
import com.ctc.wstx.exc.WstxIOException;
import java.io.ByteArrayInputStream;
import java.io.CharConversionException;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;
import java.io.UnsupportedEncodingException;
import javax.xml.stream.Location;
import javax.xml.stream.XMLStreamException;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class StreamBootstrapper extends InputBootstrapper {
    static final int MIN_BUF_SIZE = 128;
    boolean mBigEndian;
    private byte[] mByteBuffer;
    boolean mByteSizeFound;
    int mBytesPerChar;
    boolean mEBCDIC;
    boolean mHadBOM;
    final InputStream mIn;
    String mInputEncoding;
    private int mInputEnd;
    private int mInputPtr;
    private final boolean mRecycleBuffer;
    int[] mSingleByteTranslation;

    private StreamBootstrapper(String str, SystemId systemId, InputStream inputStream) {
        super(str, systemId);
        this.mBigEndian = true;
        this.mHadBOM = false;
        this.mByteSizeFound = false;
        this.mEBCDIC = false;
        this.mInputEncoding = null;
        this.mSingleByteTranslation = null;
        this.mIn = inputStream;
        this.mInputEnd = 0;
        this.mInputPtr = 0;
        this.mRecycleBuffer = true;
    }

    private StreamBootstrapper(String str, SystemId systemId, byte[] bArr, int i10, int i11) {
        super(str, systemId);
        this.mBigEndian = true;
        this.mHadBOM = false;
        this.mByteSizeFound = false;
        this.mEBCDIC = false;
        this.mInputEncoding = null;
        this.mSingleByteTranslation = null;
        this.mIn = null;
        this.mRecycleBuffer = false;
        this.mByteBuffer = bArr;
        this.mInputPtr = i10;
        this.mInputEnd = i11;
    }

    public static StreamBootstrapper getInstance(String str, SystemId systemId, InputStream inputStream) {
        return new StreamBootstrapper(str, systemId, inputStream);
    }

    public static StreamBootstrapper getInstance(String str, SystemId systemId, byte[] bArr, int i10, int i11) {
        return new StreamBootstrapper(str, systemId, bArr, i10, i11);
    }

    private void reportWeirdUCS4(String str) throws IOException {
        throw new CharConversionException(a0.a.b("Unsupported UCS-4 endianness (", str, ") detected"));
    }

    private void verifyEncoding(String str, int i10) throws WstxException {
        if (!this.mByteSizeFound || i10 == this.mBytesPerChar) {
            return;
        }
        if (this.mEBCDIC) {
            reportXmlProblem("Declared encoding '" + str + "' incompatible with auto-detected physical encoding (EBCDIC variant), can not decode input since actual code page not known");
        }
        reportXmlProblem("Declared encoding '" + str + "' uses " + i10 + " bytes per character; but physical encoding appeared to use " + this.mBytesPerChar + "; cannot decode");
    }

    private void verifyEncoding(String str, int i10, boolean z10) throws WstxException {
        if (this.mByteSizeFound) {
            verifyEncoding(str, i10);
            if (z10 != this.mBigEndian) {
                reportXmlProblem(x.d("Declared encoding '", str, "' has different endianness (", z10 ? "big" : "little", " endian) than what physical ordering appeared to be; cannot decode"));
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:20:0x0040  */
    /* JADX WARN: Code duplicated, block: B:22:0x0044  */
    /* JADX WARN: Code duplicated, block: B:26:0x004e  */
    /* JADX WARN: Code duplicated, block: B:28:0x0056  */
    /* JADX WARN: Code duplicated, block: B:30:0x005b  */
    /* JADX WARN: Code duplicated, block: B:32:0x005f  */
    /* JADX WARN: Code duplicated, block: B:33:0x0061  */
    /* JADX WARN: Code duplicated, block: B:34:0x0063  */
    /* JADX WARN: Code duplicated, block: B:36:0x0066  */
    /* JADX WARN: Code duplicated, block: B:38:0x006a  */
    /* JADX WARN: Code duplicated, block: B:39:0x006c  */
    /* JADX WARN: Code duplicated, block: B:40:0x006e  */
    /* JADX WARN: Code duplicated, block: B:43:0x0073  */
    /* JADX WARN: Code duplicated, block: B:44:0x0084  */
    /* JADX WARN: Code duplicated, block: B:46:0x0088  */
    /* JADX WARN: Code duplicated, block: B:47:0x0099  */
    /* JADX WARN: Code duplicated, block: B:49:0x009d  */
    /* JADX WARN: Code duplicated, block: B:50:0x00ae  */
    /* JADX WARN: Code duplicated, block: B:52:0x00b6  */
    /* JADX WARN: Code duplicated, block: B:53:0x00b8  */
    /* JADX WARN: Code duplicated, block: B:55:0x00bc  */
    /* JADX WARN: Code duplicated, block: B:60:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:62:0x00d9  */
    /* JADX WARN: Code duplicated, block: B:64:0x00e1 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:65:0x00e3  */
    /* JADX WARN: Code duplicated, block: B:66:0x00f0  */
    /* JADX WARN: Code duplicated, block: B:67:0x00fe A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:68:0x0100  */
    /* JADX WARN: Code duplicated, block: B:71:0x010b  */
    /* JADX WARN: Code duplicated, block: B:73:0x010f  */
    @Override // com.ctc.wstx.io.InputBootstrapper
    public Reader bootstrapInput(ReaderConfig readerConfig, boolean z10, int i10) throws XMLStreamException, IOException {
        String strVerifyXmlEncoding;
        String str;
        String str2;
        InputStream byteArrayInputStream;
        BaseReader uTF32Reader;
        int i11;
        String str3;
        int inputBufferLength = readerConfig.getInputBufferLength();
        if (inputBufferLength < 128) {
            inputBufferLength = 128;
        }
        if (this.mByteBuffer == null) {
            this.mByteBuffer = readerConfig.allocFullBBuffer(inputBufferLength);
        }
        resolveStreamEncoding();
        if (hasXmlDecl()) {
            readXmlDecl(z10, i10);
            String str4 = this.mFoundEncoding;
            strVerifyXmlEncoding = str4 != null ? verifyXmlEncoding(str4) : null;
            str = CharsetNames.CS_UTF32LE;
            str2 = CharsetNames.CS_UTF16LE;
            if (strVerifyXmlEncoding == null) {
                if (this.mEBCDIC) {
                    str3 = this.mFoundEncoding;
                    if (str3 != null || str3.length() == 0) {
                        reportXmlProblem("Missing encoding declaration: underlying encoding looks like an EBCDIC variant, but no xml encoding declaration found");
                    }
                    strVerifyXmlEncoding = this.mFoundEncoding;
                } else {
                    i11 = this.mBytesPerChar;
                    if (i11 == 2) {
                        if (this.mBigEndian) {
                            strVerifyXmlEncoding = CharsetNames.CS_UTF16BE;
                        } else {
                            strVerifyXmlEncoding = CharsetNames.CS_UTF16LE;
                        }
                    } else if (i11 == 4) {
                        strVerifyXmlEncoding = "UTF-8";
                    } else if (this.mBigEndian) {
                        strVerifyXmlEncoding = CharsetNames.CS_UTF32BE;
                    } else {
                        strVerifyXmlEncoding = CharsetNames.CS_UTF32LE;
                    }
                }
            }
            this.mInputEncoding = strVerifyXmlEncoding;
            if (strVerifyXmlEncoding == "UTF-8") {
                uTF32Reader = new UTF8Reader(readerConfig, this.mIn, this.mByteBuffer, this.mInputPtr, this.mInputEnd, this.mRecycleBuffer);
            } else if (strVerifyXmlEncoding == CharsetNames.CS_ISO_LATIN1) {
                uTF32Reader = new ISOLatinReader(readerConfig, this.mIn, this.mByteBuffer, this.mInputPtr, this.mInputEnd, this.mRecycleBuffer);
            } else if (strVerifyXmlEncoding == CharsetNames.CS_US_ASCII) {
                uTF32Reader = new AsciiReader(readerConfig, this.mIn, this.mByteBuffer, this.mInputPtr, this.mInputEnd, this.mRecycleBuffer);
            } else {
                if (strVerifyXmlEncoding.startsWith(CharsetNames.CS_UTF32)) {
                    byteArrayInputStream = this.mIn;
                    if (this.mInputPtr < this.mInputEnd) {
                        if (byteArrayInputStream == null) {
                            byte[] bArr = this.mByteBuffer;
                            int i12 = this.mInputPtr;
                            byteArrayInputStream = new ByteArrayInputStream(bArr, i12, this.mInputEnd - i12);
                        } else {
                            byteArrayInputStream = new MergedStream(readerConfig, byteArrayInputStream, this.mByteBuffer, this.mInputPtr, this.mInputEnd);
                        }
                    } else if (byteArrayInputStream == null) {
                        byteArrayInputStream = new ByteArrayInputStream(this.mByteBuffer, 0, 0);
                    }
                    if (strVerifyXmlEncoding == CharsetNames.CS_UTF16) {
                        if (this.mBigEndian) {
                            str2 = CharsetNames.CS_UTF16BE;
                        }
                        this.mInputEncoding = str2;
                        strVerifyXmlEncoding = str2;
                    }
                    try {
                        return new InputStreamReader(byteArrayInputStream, strVerifyXmlEncoding);
                    } catch (UnsupportedEncodingException e10) {
                        throw new WstxIOException("Unsupported encoding: " + e10.getMessage());
                    }
                }
                if (strVerifyXmlEncoding == CharsetNames.CS_UTF32) {
                    if (this.mBigEndian) {
                        str = CharsetNames.CS_UTF32BE;
                    }
                    this.mInputEncoding = str;
                }
                uTF32Reader = new UTF32Reader(readerConfig, this.mIn, this.mByteBuffer, this.mInputPtr, this.mInputEnd, this.mRecycleBuffer, this.mBigEndian);
            }
            if (this.mXml11Handling) {
                uTF32Reader.setXmlCompliancy(XmlConsts.XML_V_11);
            }
            return uTF32Reader;
        }
        this.mXml11Handling = 272 == i10;
        str = CharsetNames.CS_UTF32LE;
        str2 = CharsetNames.CS_UTF16LE;
        if (strVerifyXmlEncoding == null) {
            if (this.mEBCDIC) {
                str3 = this.mFoundEncoding;
                if (str3 != null) {
                    reportXmlProblem("Missing encoding declaration: underlying encoding looks like an EBCDIC variant, but no xml encoding declaration found");
                } else {
                    reportXmlProblem("Missing encoding declaration: underlying encoding looks like an EBCDIC variant, but no xml encoding declaration found");
                }
                strVerifyXmlEncoding = this.mFoundEncoding;
            } else {
                i11 = this.mBytesPerChar;
                if (i11 == 2) {
                    if (this.mBigEndian) {
                        strVerifyXmlEncoding = CharsetNames.CS_UTF16BE;
                    } else {
                        strVerifyXmlEncoding = CharsetNames.CS_UTF16LE;
                    }
                } else if (i11 == 4) {
                    strVerifyXmlEncoding = "UTF-8";
                } else if (this.mBigEndian) {
                    strVerifyXmlEncoding = CharsetNames.CS_UTF32BE;
                } else {
                    strVerifyXmlEncoding = CharsetNames.CS_UTF32LE;
                }
            }
        }
        this.mInputEncoding = strVerifyXmlEncoding;
        if (strVerifyXmlEncoding == "UTF-8") {
            uTF32Reader = new UTF8Reader(readerConfig, this.mIn, this.mByteBuffer, this.mInputPtr, this.mInputEnd, this.mRecycleBuffer);
        } else if (strVerifyXmlEncoding == CharsetNames.CS_ISO_LATIN1) {
            uTF32Reader = new ISOLatinReader(readerConfig, this.mIn, this.mByteBuffer, this.mInputPtr, this.mInputEnd, this.mRecycleBuffer);
        } else if (strVerifyXmlEncoding == CharsetNames.CS_US_ASCII) {
            uTF32Reader = new AsciiReader(readerConfig, this.mIn, this.mByteBuffer, this.mInputPtr, this.mInputEnd, this.mRecycleBuffer);
        } else {
            if (strVerifyXmlEncoding.startsWith(CharsetNames.CS_UTF32)) {
                byteArrayInputStream = this.mIn;
                if (this.mInputPtr < this.mInputEnd) {
                    if (byteArrayInputStream == null) {
                        byte[] bArr2 = this.mByteBuffer;
                        int i13 = this.mInputPtr;
                        byteArrayInputStream = new ByteArrayInputStream(bArr2, i13, this.mInputEnd - i13);
                    } else {
                        byteArrayInputStream = new MergedStream(readerConfig, byteArrayInputStream, this.mByteBuffer, this.mInputPtr, this.mInputEnd);
                    }
                } else if (byteArrayInputStream == null) {
                    byteArrayInputStream = new ByteArrayInputStream(this.mByteBuffer, 0, 0);
                }
                if (strVerifyXmlEncoding == CharsetNames.CS_UTF16) {
                    if (this.mBigEndian) {
                        str2 = CharsetNames.CS_UTF16BE;
                    }
                    this.mInputEncoding = str2;
                    strVerifyXmlEncoding = str2;
                }
                return new InputStreamReader(byteArrayInputStream, strVerifyXmlEncoding);
            }
            if (strVerifyXmlEncoding == CharsetNames.CS_UTF32) {
                if (this.mBigEndian) {
                    str = CharsetNames.CS_UTF32BE;
                }
                this.mInputEncoding = str;
            }
            uTF32Reader = new UTF32Reader(readerConfig, this.mIn, this.mByteBuffer, this.mInputPtr, this.mInputEnd, this.mRecycleBuffer, this.mBigEndian);
        }
        if (this.mXml11Handling) {
            uTF32Reader.setXmlCompliancy(XmlConsts.XML_V_11);
        }
        return uTF32Reader;
    }

    @Override // com.ctc.wstx.io.InputBootstrapper
    public int checkKeyword(String str) throws WstxException, IOException {
        int i10 = this.mBytesPerChar;
        if (i10 != 1) {
            return i10 == -1 ? checkTranslatedKeyword(str) : checkMbKeyword(str);
        }
        return checkSbKeyword(str);
    }

    public int checkMbKeyword(String str) throws WstxException, IOException {
        int length = str.length();
        for (int i10 = 1; i10 < length; i10++) {
            int iNextMultiByte = nextMultiByte();
            if (iNextMultiByte == 0) {
                reportNull();
            }
            if (iNextMultiByte != str.charAt(i10)) {
                return iNextMultiByte;
            }
        }
        return 0;
    }

    public int checkSbKeyword(String str) throws WstxException, IOException {
        byte bNextByte;
        int length = str.length();
        for (int i10 = 1; i10 < length; i10++) {
            int i11 = this.mInputPtr;
            if (i11 < this.mInputEnd) {
                byte[] bArr = this.mByteBuffer;
                this.mInputPtr = i11 + 1;
                bNextByte = bArr[i11];
            } else {
                bNextByte = nextByte();
            }
            if (bNextByte == 0) {
                reportNull();
            }
            int i12 = bNextByte & 255;
            if (i12 != str.charAt(i10)) {
                return i12;
            }
        }
        return 0;
    }

    public int checkTranslatedKeyword(String str) throws WstxException, IOException {
        int length = str.length();
        for (int i10 = 1; i10 < length; i10++) {
            int iNextTranslated = nextTranslated();
            if (iNextTranslated == 0) {
                reportNull();
            }
            if (iNextTranslated != str.charAt(i10)) {
                return iNextTranslated;
            }
        }
        return 0;
    }

    public boolean ensureLoaded(int i10) throws IOException {
        int i11;
        int i12 = this.mInputEnd - this.mInputPtr;
        while (i12 < i10) {
            InputStream inputStream = this.mIn;
            if (inputStream == null) {
                i11 = -1;
            } else {
                byte[] bArr = this.mByteBuffer;
                int i13 = this.mInputEnd;
                i11 = inputStream.read(bArr, i13, bArr.length - i13);
            }
            if (i11 < 1) {
                return false;
            }
            this.mInputEnd += i11;
            i12 += i11;
        }
        return true;
    }

    @Override // com.ctc.wstx.io.InputBootstrapper
    public int getInputColumn() {
        int i10 = this.mInputPtr - this.mInputRowStart;
        int i11 = this.mBytesPerChar;
        return i11 > 1 ? i10 / i11 : i10;
    }

    @Override // com.ctc.wstx.io.InputBootstrapper
    public String getInputEncoding() {
        return this.mInputEncoding;
    }

    @Override // com.ctc.wstx.io.InputBootstrapper
    public int getInputTotal() {
        int i10 = this.mInputProcessed + this.mInputPtr;
        int i11 = this.mBytesPerChar;
        return i11 > 1 ? i10 / i11 : i10;
    }

    @Override // com.ctc.wstx.io.InputBootstrapper
    public Location getLocation() {
        int i10 = this.mInputProcessed;
        int i11 = this.mInputPtr;
        int i12 = i10 + i11;
        int i13 = i11 - this.mInputRowStart;
        int i14 = this.mBytesPerChar;
        if (i14 > 1) {
            i12 /= i14;
            i13 /= i14;
        }
        return new WstxInputLocation((WstxInputLocation) null, this.mPublicId, this.mSystemId, i12 - 1, this.mInputRow, i13);
    }

    @Override // com.ctc.wstx.io.InputBootstrapper
    public int getNext() throws WstxException, IOException {
        byte bNextByte;
        int i10 = this.mBytesPerChar;
        if (i10 != 1) {
            return i10 == -1 ? nextTranslated() : nextMultiByte();
        }
        int i11 = this.mInputPtr;
        if (i11 < this.mInputEnd) {
            byte[] bArr = this.mByteBuffer;
            this.mInputPtr = i11 + 1;
            bNextByte = bArr[i11];
        } else {
            bNextByte = nextByte();
        }
        return bNextByte & 255;
    }

    @Override // com.ctc.wstx.io.InputBootstrapper
    public int getNextAfterWs(boolean z10) throws WstxException, IOException {
        int iSkipTranslatedWs;
        byte bNextByte;
        int i10 = this.mBytesPerChar;
        if (i10 == 1) {
            iSkipTranslatedWs = skipSbWs();
        } else {
            iSkipTranslatedWs = i10 == -1 ? skipTranslatedWs() : skipMbWs();
        }
        if (z10 && iSkipTranslatedWs == 0) {
            reportUnexpectedChar(getNext(), "; expected a white space");
        }
        int i11 = this.mBytesPerChar;
        if (i11 != 1) {
            return i11 == -1 ? nextTranslated() : nextMultiByte();
        }
        int i12 = this.mInputPtr;
        if (i12 < this.mInputEnd) {
            byte[] bArr = this.mByteBuffer;
            this.mInputPtr = i12 + 1;
            bNextByte = bArr[i12];
        } else {
            bNextByte = nextByte();
        }
        return bNextByte & 255;
    }

    public boolean hasXmlDecl() throws WstxException, IOException {
        int i10 = this.mBytesPerChar;
        if (i10 == 1) {
            if (!ensureLoaded(6)) {
                return false;
            }
            byte[] bArr = this.mByteBuffer;
            int i11 = this.mInputPtr;
            if (bArr[i11] != 60 || bArr[i11 + 1] != 63 || bArr[i11 + 2] != 120 || bArr[i11 + 3] != 109 || bArr[i11 + 4] != 108 || (bArr[i11 + 5] & 255) > 32) {
                return false;
            }
            this.mInputPtr = i11 + 6;
            return true;
        }
        if (i10 == -1) {
            if (!ensureLoaded(6)) {
                return false;
            }
            int i12 = this.mInputPtr;
            if (nextTranslated() == 60 && nextTranslated() == 63 && nextTranslated() == 120 && nextTranslated() == 109 && nextTranslated() == 108 && nextTranslated() <= 32) {
                return true;
            }
            this.mInputPtr = i12;
            return false;
        }
        if (!ensureLoaded(i10 * 6)) {
            return false;
        }
        int i13 = this.mInputPtr;
        if (nextMultiByte() == 60 && nextMultiByte() == 63 && nextMultiByte() == 120 && nextMultiByte() == 109 && nextMultiByte() == 108 && nextMultiByte() <= 32) {
            return true;
        }
        this.mInputPtr = i13;
        return false;
    }

    public void loadMore() throws WstxException, IOException {
        int i10;
        int i11 = this.mInputProcessed;
        int i12 = this.mInputEnd;
        this.mInputProcessed = i11 + i12;
        this.mInputRowStart -= i12;
        this.mInputPtr = 0;
        InputStream inputStream = this.mIn;
        if (inputStream == null) {
            i10 = -1;
        } else {
            byte[] bArr = this.mByteBuffer;
            i10 = inputStream.read(bArr, 0, bArr.length);
        }
        this.mInputEnd = i10;
        if (i10 < 1) {
            throw new WstxEOFException(ParsingErrorMsgs.SUFFIX_IN_XML_DECL, getLocation());
        }
    }

    public byte nextByte() throws WstxException, IOException {
        if (this.mInputPtr >= this.mInputEnd) {
            loadMore();
        }
        byte[] bArr = this.mByteBuffer;
        int i10 = this.mInputPtr;
        this.mInputPtr = i10 + 1;
        return bArr[i10];
    }

    /* JADX WARN: Code duplicated, block: B:30:0x0088  */
    public int nextMultiByte() throws WstxException, IOException {
        byte bNextByte;
        byte bNextByte2;
        byte bNextByte3;
        byte bNextByte4;
        int i10;
        int i11;
        int i12;
        int i13 = this.mInputPtr;
        if (i13 < this.mInputEnd) {
            byte[] bArr = this.mByteBuffer;
            this.mInputPtr = i13 + 1;
            bNextByte = bArr[i13];
        } else {
            bNextByte = nextByte();
        }
        int i14 = this.mInputPtr;
        if (i14 < this.mInputEnd) {
            byte[] bArr2 = this.mByteBuffer;
            this.mInputPtr = i14 + 1;
            bNextByte2 = bArr2[i14];
        } else {
            bNextByte2 = nextByte();
        }
        if (this.mBytesPerChar != 2) {
            int i15 = this.mInputPtr;
            if (i15 < this.mInputEnd) {
                byte[] bArr3 = this.mByteBuffer;
                this.mInputPtr = i15 + 1;
                bNextByte3 = bArr3[i15];
            } else {
                bNextByte3 = nextByte();
            }
            int i16 = this.mInputPtr;
            if (i16 < this.mInputEnd) {
                byte[] bArr4 = this.mByteBuffer;
                this.mInputPtr = i16 + 1;
                bNextByte4 = bArr4[i16];
            } else {
                bNextByte4 = nextByte();
            }
            if (this.mBigEndian) {
                i11 = (bNextByte << 24) | ((bNextByte2 & 255) << 16) | ((bNextByte3 & 255) << 8);
                i12 = bNextByte4 & 255;
            } else {
                int i17 = (bNextByte2 & 255) << 8;
                int i18 = bNextByte & 255;
                i10 = i18 | i17 | ((bNextByte3 & 255) << 16) | (bNextByte4 << 24);
            }
            if (i10 == 0) {
                reportNull();
            }
            return i10;
        }
        if (this.mBigEndian) {
            i11 = (bNextByte & 255) << 8;
            i12 = bNextByte2 & 255;
        } else {
            i11 = bNextByte & 255;
            i12 = (bNextByte2 & 255) << 8;
        }
        i10 = i11 | i12;
        if (i10 == 0) {
            reportNull();
        }
        return i10;
    }

    public int nextTranslated() throws WstxException, IOException {
        byte bNextByte;
        int i10 = this.mInputPtr;
        if (i10 < this.mInputEnd) {
            byte[] bArr = this.mByteBuffer;
            this.mInputPtr = i10 + 1;
            bNextByte = bArr[i10];
        } else {
            bNextByte = nextByte();
        }
        int i11 = this.mSingleByteTranslation[bNextByte & 255];
        return i11 < 0 ? -i11 : i11;
    }

    @Override // com.ctc.wstx.io.InputBootstrapper
    public void pushback() {
        int i10 = this.mBytesPerChar;
        if (i10 < 0) {
            this.mInputPtr += i10;
        } else {
            this.mInputPtr -= i10;
        }
    }

    /* JADX WARN: Code duplicated, block: B:30:0x0048 A[PHI: r6
      0x0048: PHI (r6v1 int) = (r6v0 int), (r6v2 int) binds: [B:34:0x0054, B:28:0x0045] A[DONT_GENERATE, DONT_INLINE]] */
    @Override // com.ctc.wstx.io.InputBootstrapper
    public int readQuotedValue(char[] cArr, int i10) throws WstxException, IOException {
        int iNextTranslated;
        byte bNextByte;
        int length = cArr.length;
        int i11 = this.mBytesPerChar;
        boolean z10 = i11 == 1;
        boolean z11 = !z10 && i11 > 1;
        for (int i12 = 0; i12 < length; i12++) {
            int i13 = 10;
            if (z10) {
                int i14 = this.mInputPtr;
                if (i14 < this.mInputEnd) {
                    byte[] bArr = this.mByteBuffer;
                    this.mInputPtr = i14 + 1;
                    bNextByte = bArr[i14];
                } else {
                    bNextByte = nextByte();
                }
                if (bNextByte == 0) {
                    reportNull();
                }
                if (bNextByte == 13 || bNextByte == 10) {
                    skipSbLF(bNextByte);
                } else {
                    i13 = bNextByte;
                }
                i13 &= SnappyFramed.STREAM_IDENTIFIER_FLAG;
            } else if (z11) {
                iNextTranslated = nextMultiByte();
                if (iNextTranslated == 13 || iNextTranslated == 10) {
                    skipMbLF(iNextTranslated);
                } else {
                    i13 = iNextTranslated;
                }
            } else {
                iNextTranslated = nextTranslated();
                if (iNextTranslated == 13 || iNextTranslated == 10) {
                    skipTranslatedLF(iNextTranslated);
                } else {
                    i13 = iNextTranslated;
                }
            }
            if (i13 == i10) {
                return i12;
            }
            cArr[i12] = (char) i13;
        }
        return -1;
    }

    public void resolveStreamEncoding() throws WstxException, IOException {
        this.mBytesPerChar = 0;
        this.mBigEndian = true;
        if (ensureLoaded(4)) {
            byte[] bArr = this.mByteBuffer;
            int i10 = (bArr[3] & 255) | (bArr[0] << 24) | ((bArr[1] & 255) << 16) | ((bArr[2] & 255) << 8);
            if (i10 == -16842752) {
                reportWeirdUCS4("3412");
            } else if (i10 == -131072) {
                this.mBytesPerChar = 4;
                this.mInputPtr = 4;
                this.mBigEndian = false;
            } else if (i10 == 65279) {
                this.mBigEndian = true;
                this.mBytesPerChar = 4;
                this.mInputPtr = 4;
            } else if (i10 != 65534) {
                int i11 = i10 >>> 16;
                if (i11 != 65279) {
                    if (i11 != 65534) {
                        if ((i10 >>> 8) != 15711167) {
                            switch (i10) {
                                case 60:
                                    this.mBigEndian = true;
                                    this.mBytesPerChar = 4;
                                    break;
                                case 15360:
                                    reportWeirdUCS4("2143");
                                    break;
                                case 3932160:
                                    reportWeirdUCS4("3412");
                                    break;
                                case 3932223:
                                    this.mBytesPerChar = 2;
                                    this.mBigEndian = true;
                                    break;
                                case 1006632960:
                                    this.mBytesPerChar = 4;
                                    this.mBigEndian = false;
                                    break;
                                case 1006649088:
                                    this.mBytesPerChar = 2;
                                    this.mBigEndian = false;
                                    break;
                                case 1010792557:
                                    this.mBytesPerChar = 1;
                                    this.mBigEndian = true;
                                    break;
                                case 1282385812:
                                    this.mBytesPerChar = -1;
                                    this.mEBCDIC = true;
                                    this.mSingleByteTranslation = EBCDICCodec.getCp037Mapping();
                                    break;
                            }
                        } else {
                            this.mInputPtr = 3;
                            this.mBytesPerChar = 1;
                            this.mBigEndian = true;
                        }
                    } else {
                        this.mBytesPerChar = 2;
                        this.mInputPtr = 2;
                        this.mBigEndian = false;
                    }
                } else {
                    this.mBytesPerChar = 2;
                    this.mInputPtr = 2;
                    this.mBigEndian = true;
                }
            } else {
                reportWeirdUCS4("2143");
            }
            int i12 = this.mInputPtr;
            this.mHadBOM = i12 > 0;
            this.mInputProcessed = -i12;
            this.mInputRowStart = i12;
        }
        boolean z10 = this.mBytesPerChar != 0;
        this.mByteSizeFound = z10;
        if (z10) {
            return;
        }
        this.mBytesPerChar = 1;
        this.mBigEndian = true;
    }

    public void skipMbLF(int i10) throws WstxException, IOException {
        if (i10 == 13 && nextMultiByte() != 10) {
            this.mInputPtr -= this.mBytesPerChar;
        }
        this.mInputRow++;
        this.mInputRowStart = this.mInputPtr;
    }

    public int skipMbWs() throws WstxException, IOException {
        int i10 = 0;
        while (true) {
            int iNextMultiByte = nextMultiByte();
            if (iNextMultiByte > 32) {
                this.mInputPtr -= this.mBytesPerChar;
                return i10;
            }
            if (iNextMultiByte == 13 || iNextMultiByte == 10) {
                skipMbLF(iNextMultiByte);
            } else if (iNextMultiByte == 0) {
                reportNull();
            }
            i10++;
        }
    }

    public void skipSbLF(byte b10) throws WstxException, IOException {
        byte bNextByte;
        if (b10 == 13) {
            int i10 = this.mInputPtr;
            if (i10 < this.mInputEnd) {
                byte[] bArr = this.mByteBuffer;
                this.mInputPtr = i10 + 1;
                bNextByte = bArr[i10];
            } else {
                bNextByte = nextByte();
            }
            if (bNextByte != 10) {
                this.mInputPtr--;
            }
        }
        this.mInputRow++;
        this.mInputRowStart = this.mInputPtr;
    }

    public int skipSbWs() throws WstxException, IOException {
        byte bNextByte;
        int i10 = 0;
        while (true) {
            int i11 = this.mInputPtr;
            if (i11 < this.mInputEnd) {
                byte[] bArr = this.mByteBuffer;
                this.mInputPtr = i11 + 1;
                bNextByte = bArr[i11];
            } else {
                bNextByte = nextByte();
            }
            if ((bNextByte & 255) > 32) {
                this.mInputPtr--;
                return i10;
            }
            if (bNextByte == 13 || bNextByte == 10) {
                skipSbLF(bNextByte);
            } else if (bNextByte == 0) {
                reportNull();
            }
            i10++;
        }
    }

    public void skipTranslatedLF(int i10) throws WstxException, IOException {
        if (i10 == 13 && nextTranslated() != 10) {
            this.mInputPtr--;
        }
        this.mInputRow++;
        this.mInputRowStart = this.mInputPtr;
    }

    public int skipTranslatedWs() throws WstxException, IOException {
        int i10 = 0;
        while (true) {
            int iNextTranslated = nextTranslated();
            if (iNextTranslated > 32 && iNextTranslated != 133) {
                this.mInputPtr--;
                return i10;
            }
            if (iNextTranslated == 13 || iNextTranslated == 10) {
                skipTranslatedLF(iNextTranslated);
            } else if (iNextTranslated == 0) {
                reportNull();
            }
            i10++;
        }
    }

    public String verifyXmlEncoding(String str) throws WstxException {
        String strNormalize = CharsetNames.normalize(str);
        if (strNormalize == "UTF-8") {
            verifyEncoding(strNormalize, 1);
            return strNormalize;
        }
        if (strNormalize == CharsetNames.CS_ISO_LATIN1) {
            verifyEncoding(strNormalize, 1);
            return strNormalize;
        }
        if (strNormalize == CharsetNames.CS_US_ASCII) {
            verifyEncoding(strNormalize, 1);
            return strNormalize;
        }
        if (strNormalize == CharsetNames.CS_UTF16) {
            verifyEncoding(strNormalize, 2);
            return strNormalize;
        }
        if (strNormalize == CharsetNames.CS_UTF16LE) {
            verifyEncoding(strNormalize, 2, false);
            return strNormalize;
        }
        if (strNormalize == CharsetNames.CS_UTF16BE) {
            verifyEncoding(strNormalize, 2, true);
            return strNormalize;
        }
        if (strNormalize == CharsetNames.CS_UTF32) {
            verifyEncoding(strNormalize, 4);
            return strNormalize;
        }
        if (strNormalize == CharsetNames.CS_UTF32LE) {
            verifyEncoding(strNormalize, 4, false);
            return strNormalize;
        }
        if (strNormalize == CharsetNames.CS_UTF32BE) {
            verifyEncoding(strNormalize, 4, true);
        }
        return strNormalize;
    }
}
