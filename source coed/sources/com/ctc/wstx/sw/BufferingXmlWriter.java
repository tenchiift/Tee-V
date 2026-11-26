package com.ctc.wstx.sw;

import com.ctc.wstx.api.WriterConfig;
import com.ctc.wstx.io.CharsetNames;
import com.ctc.wstx.io.CompletelyCloseable;
import java.io.IOException;
import java.io.OutputStream;
import java.io.Writer;
import java.util.Arrays;
import javax.xml.stream.XMLStreamConstants;
import javax.xml.stream.XMLStreamException;
import org.codehaus.stax2.ri.typed.AsciiValueEncoder;
import org.codehaus.stax2.validation.XMLValidator;

/* JADX INFO: loaded from: classes.dex */
public final class BufferingXmlWriter extends XmlWriter implements XMLStreamConstants {
    static final int DEFAULT_BUFFER_SIZE = 1000;
    static final int DEFAULT_SMALL_SIZE = 256;
    protected static final int HIGHEST_ENCODABLE_ATTR_CHAR = 60;
    protected static final int HIGHEST_ENCODABLE_TEXT_CHAR = 62;
    protected static final int[] QUOTABLE_TEXT_CHARS;
    private final int mEncHighChar;
    final char mEncQuoteChar;
    final String mEncQuoteEntity;
    protected final Writer mOut;
    protected int mOutputBufLen;
    protected char[] mOutputBuffer;
    protected int mOutputPtr;
    protected final int mSmallWriteSize;
    protected final OutputStream mUnderlyingStream;

    static {
        int[] iArr = new int[4096];
        Arrays.fill(iArr, 0, 32, 1);
        Arrays.fill(iArr, 127, 160, 1);
        iArr[9] = 0;
        iArr[10] = 0;
        iArr[60] = 1;
        iArr[62] = 1;
        iArr[38] = 1;
        QUOTABLE_TEXT_CHARS = iArr;
    }

    public BufferingXmlWriter(Writer writer, WriterConfig writerConfig, String str, boolean z10, OutputStream outputStream, int i10) throws IOException {
        super(writerConfig, str, z10);
        this.mOut = writer;
        char[] cArrAllocFullCBuffer = writerConfig.allocFullCBuffer(1000);
        this.mOutputBuffer = cArrAllocFullCBuffer;
        this.mOutputBufLen = cArrAllocFullCBuffer.length;
        this.mSmallWriteSize = 256;
        this.mOutputPtr = 0;
        this.mUnderlyingStream = outputStream;
        this.mEncQuoteChar = '\"';
        this.mEncQuoteEntity = "&quot;";
        i10 = i10 < 1 ? guessEncodingBitSize(str) : i10;
        this.mEncHighChar = i10 < 16 ? 1 << i10 : 65534;
    }

    private final void fastWriteRaw(char c10) throws IOException {
        if (this.mOutputPtr >= this.mOutputBufLen) {
            if (this.mOut == null) {
                return;
            } else {
                flushBuffer();
            }
        }
        char[] cArr = this.mOutputBuffer;
        int i10 = this.mOutputPtr;
        this.mOutputPtr = i10 + 1;
        cArr[i10] = c10;
    }

    private final void fastWriteRaw(char c10, char c11) throws IOException {
        if (this.mOutputPtr + 1 >= this.mOutputBufLen) {
            if (this.mOut == null) {
                return;
            } else {
                flushBuffer();
            }
        }
        char[] cArr = this.mOutputBuffer;
        int i10 = this.mOutputPtr;
        int i11 = i10 + 1;
        this.mOutputPtr = i11;
        cArr[i10] = c10;
        this.mOutputPtr = i10 + 2;
        cArr[i11] = c11;
    }

    private final void fastWriteRaw(String str) throws IOException {
        int length = str.length();
        int i10 = this.mOutputPtr;
        int i11 = i10 + length;
        int i12 = this.mOutputBufLen;
        if (i11 >= i12) {
            if (this.mOut == null) {
                return;
            }
            if (length > i12) {
                writeRaw(str);
                return;
            } else {
                flushBuffer();
                i10 = this.mOutputPtr;
            }
        }
        str.getChars(0, length, this.mOutputBuffer, i10);
        this.mOutputPtr = i10 + length;
    }

    private final void flushBuffer() throws IOException {
        char[] cArr;
        int i10 = this.mOutputPtr;
        if (i10 <= 0 || (cArr = this.mOutputBuffer) == null) {
            return;
        }
        this.mLocPastChars += i10;
        this.mLocRowStartOffset -= i10;
        this.mOutputPtr = 0;
        this.mOut.write(cArr, 0, i10);
    }

    public static int guessEncodingBitSize(String str) {
        String strNormalize;
        if (str == null || str.length() == 0 || (strNormalize = CharsetNames.normalize(str)) == "UTF-8") {
            return 16;
        }
        if (strNormalize == CharsetNames.CS_ISO_LATIN1) {
            return 8;
        }
        if (strNormalize == CharsetNames.CS_US_ASCII) {
            return 7;
        }
        return (strNormalize == CharsetNames.CS_UTF16 || strNormalize == CharsetNames.CS_UTF16BE || strNormalize == CharsetNames.CS_UTF16LE || strNormalize == CharsetNames.CS_UTF32BE || strNormalize == CharsetNames.CS_UTF32LE) ? 16 : 8;
    }

    /* JADX WARN: Code duplicated, block: B:30:0x0045  */
    /* JADX WARN: Code duplicated, block: B:32:0x0048  */
    /* JADX WARN: Code duplicated, block: B:33:0x004c  */
    /* JADX WARN: Code duplicated, block: B:36:0x005a  */
    private final void writeAttrValue(String str, int i10) throws IOException {
        String str2;
        char c10 = this.mEncQuoteChar;
        int i11 = this.mEncHighChar;
        int i12 = 0;
        while (i12 < i10) {
            int i13 = i12 + 1;
            char cCharAt = str.charAt(i12);
            if (cCharAt <= '<') {
                if (cCharAt >= ' ') {
                    if (cCharAt == c10) {
                        str2 = this.mEncQuoteEntity;
                    } else if (cCharAt == '<') {
                        str2 = "&lt;";
                    } else if (cCharAt == '&') {
                        str2 = "&amp;";
                    }
                    if (str2 != null) {
                        writeRaw(str2);
                    } else {
                        writeAsEntity(str.charAt(i12));
                    }
                } else if (cCharAt != '\r') {
                    if (cCharAt != '\n' && cCharAt != '\t' && (!this.mXml11 || cCharAt == 0)) {
                        cCharAt = handleInvalidChar(cCharAt);
                    }
                    str2 = null;
                    if (str2 != null) {
                        writeRaw(str2);
                    } else {
                        writeAsEntity(str.charAt(i12));
                    }
                } else if (this.mEscapeCR) {
                    str2 = null;
                    if (str2 != null) {
                        writeRaw(str2);
                    } else {
                        writeAsEntity(str.charAt(i12));
                    }
                }
                if (this.mOutputPtr >= this.mOutputBufLen) {
                    flushBuffer();
                }
                char[] cArr = this.mOutputBuffer;
                int i14 = this.mOutputPtr;
                this.mOutputPtr = i14 + 1;
                cArr[i14] = cCharAt;
            } else if (cCharAt >= i11) {
                str2 = null;
                if (str2 != null) {
                    writeRaw(str2);
                } else {
                    writeAsEntity(str.charAt(i12));
                }
            } else {
                if (this.mOutputPtr >= this.mOutputBufLen) {
                    flushBuffer();
                }
                char[] cArr2 = this.mOutputBuffer;
                int i15 = this.mOutputPtr;
                this.mOutputPtr = i15 + 1;
                cArr2[i15] = cCharAt;
            }
            i12 = i13;
        }
    }

    /* JADX WARN: Code duplicated, block: B:30:0x0043  */
    /* JADX WARN: Code duplicated, block: B:32:0x0046  */
    /* JADX WARN: Code duplicated, block: B:33:0x004a  */
    /* JADX WARN: Code duplicated, block: B:36:0x0056  */
    private final void writeAttrValue(char[] cArr, int i10, int i11) throws IOException {
        String str;
        int i12 = i11 + i10;
        char c10 = this.mEncQuoteChar;
        int i13 = this.mEncHighChar;
        while (i10 < i12) {
            int i14 = i10 + 1;
            char cHandleInvalidChar = cArr[i10];
            if (cHandleInvalidChar <= '<') {
                if (cHandleInvalidChar >= ' ') {
                    if (cHandleInvalidChar == c10) {
                        str = this.mEncQuoteEntity;
                    } else if (cHandleInvalidChar == '<') {
                        str = "&lt;";
                    } else if (cHandleInvalidChar == '&') {
                        str = "&amp;";
                    }
                    if (str != null) {
                        writeRaw(str);
                    } else {
                        writeAsEntity(cArr[i10]);
                    }
                } else if (cHandleInvalidChar != '\r') {
                    if (cHandleInvalidChar != '\n' && cHandleInvalidChar != '\t' && (!this.mXml11 || cHandleInvalidChar == 0)) {
                        cHandleInvalidChar = handleInvalidChar(cHandleInvalidChar);
                    }
                    str = null;
                    if (str != null) {
                        writeRaw(str);
                    } else {
                        writeAsEntity(cArr[i10]);
                    }
                } else if (this.mEscapeCR) {
                    str = null;
                    if (str != null) {
                        writeRaw(str);
                    } else {
                        writeAsEntity(cArr[i10]);
                    }
                }
                if (this.mOutputPtr >= this.mOutputBufLen) {
                    flushBuffer();
                }
                char[] cArr2 = this.mOutputBuffer;
                int i15 = this.mOutputPtr;
                this.mOutputPtr = i15 + 1;
                cArr2[i15] = cHandleInvalidChar;
            } else if (cHandleInvalidChar >= i13) {
                str = null;
                if (str != null) {
                    writeRaw(str);
                } else {
                    writeAsEntity(cArr[i10]);
                }
            } else {
                if (this.mOutputPtr >= this.mOutputBufLen) {
                    flushBuffer();
                }
                char[] cArr3 = this.mOutputBuffer;
                int i16 = this.mOutputPtr;
                this.mOutputPtr = i16 + 1;
                cArr3[i16] = cHandleInvalidChar;
            }
            i10 = i14;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.ctc.wstx.sw.XmlWriter
    public void close(boolean z10) throws IOException {
        flush();
        this.mTextWriter = null;
        this.mAttrValueWriter = null;
        char[] cArr = this.mOutputBuffer;
        if (cArr != null) {
            this.mOutputBuffer = null;
            this.mConfig.freeFullCBuffer(cArr);
        }
        if (z10 || this.mAutoCloseOutput) {
            Writer writer = this.mOut;
            if (writer instanceof CompletelyCloseable) {
                ((CompletelyCloseable) writer).closeCompletely();
            } else {
                writer.close();
            }
        }
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public final void flush() throws IOException {
        flushBuffer();
        this.mOut.flush();
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public int getOutputPtr() {
        return this.mOutputPtr;
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public final OutputStream getOutputStream() {
        return this.mUnderlyingStream;
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public final Writer getWriter() {
        return this.mOut;
    }

    public int verifyCDataContent(String str) {
        int iIndexOf;
        if (str == null || str.length() < 3 || (iIndexOf = str.indexOf(93)) < 0) {
            return -1;
        }
        return str.indexOf("]]>", iIndexOf);
    }

    public int verifyCDataContent(char[] cArr, int i10, int i11) {
        char c10;
        if (cArr == null) {
            return -1;
        }
        while (true) {
            i10 += 2;
            while (true) {
                if (i10 >= i11) {
                    return -1;
                }
                c10 = cArr[i10];
                if (c10 == ']') {
                    i10++;
                }
            }
            if (c10 == '>' && cArr[i10 - 1] == ']') {
                int i12 = i10 - 2;
                if (cArr[i12] == ']') {
                    return i12;
                }
            }
        }
    }

    public int verifyCommentContent(String str) {
        int iIndexOf = str.indexOf(45);
        return (iIndexOf < 0 || iIndexOf >= str.length() + (-1)) ? iIndexOf : str.indexOf("--", iIndexOf);
    }

    public final void writeAsEntity(int i10) throws IOException {
        int i11;
        char[] cArr = this.mOutputBuffer;
        int i12 = this.mOutputPtr;
        if (i12 + 10 >= cArr.length) {
            flushBuffer();
            i12 = this.mOutputPtr;
        }
        int i13 = i12 + 1;
        cArr[i12] = '&';
        if (i10 >= 256) {
            int i14 = i12 + 2;
            cArr[i13] = '#';
            int i15 = i12 + 3;
            cArr[i14] = 'x';
            int i16 = 20;
            int i17 = i15;
            do {
                int i18 = (i10 >> i16) & 15;
                if (i18 > 0 || i17 != i15) {
                    int i19 = i17 + 1;
                    cArr[i17] = (char) (i18 < 10 ? i18 + 48 : i18 + 87);
                    i17 = i19;
                }
                i16 -= 4;
            } while (i16 > 0);
            int i20 = i10 & 15;
            i11 = i17 + 1;
            cArr[i17] = (char) (i20 < 10 ? i20 + 48 : i20 + 87);
        } else if (i10 == 38) {
            cArr[i13] = 'a';
            int i21 = i12 + 3;
            cArr[i12 + 2] = 'm';
            i11 = i12 + 4;
            cArr[i21] = 'p';
        } else if (i10 == 60) {
            int i22 = i12 + 2;
            cArr[i13] = 'l';
            i11 = i12 + 3;
            cArr[i22] = 't';
        } else if (i10 == 62) {
            int i23 = i12 + 2;
            cArr[i13] = 'g';
            i11 = i12 + 3;
            cArr[i23] = 't';
        } else if (i10 == 39) {
            cArr[i13] = 'a';
            cArr[i12 + 2] = 'p';
            int i24 = i12 + 4;
            cArr[i12 + 3] = 'o';
            i11 = i12 + 5;
            cArr[i24] = 's';
        } else if (i10 == 34) {
            cArr[i13] = 'q';
            cArr[i12 + 2] = 'u';
            int i25 = i12 + 4;
            cArr[i12 + 3] = 'o';
            i11 = i12 + 5;
            cArr[i25] = 't';
        } else {
            cArr[i13] = '#';
            int i26 = i12 + 3;
            cArr[i12 + 2] = 'x';
            if (i10 >= 16) {
                int i27 = i10 >> 4;
                int i28 = i12 + 4;
                cArr[i26] = (char) (i27 < 10 ? i27 + 48 : i27 + 87);
                i10 &= 15;
                i26 = i28;
            }
            i11 = i26 + 1;
            cArr[i26] = (char) (i10 < 10 ? i10 + 48 : i10 + 87);
        }
        cArr[i11] = ';';
        this.mOutputPtr = i11 + 1;
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public void writeAttribute(String str, String str2) throws XMLStreamException, IOException {
        if (this.mOut == null) {
            return;
        }
        if (this.mCheckNames) {
            verifyNameValidity(str, this.mNsAware);
        }
        int length = str.length();
        int i10 = this.mOutputBufLen;
        int i11 = this.mOutputPtr;
        if ((i10 - i11) - (length + 3) < 0) {
            fastWriteRaw(' ');
            fastWriteRaw(str);
            fastWriteRaw('=', '\"');
        } else {
            char[] cArr = this.mOutputBuffer;
            int i12 = i11 + 1;
            cArr[i11] = ' ';
            str.getChars(0, length, cArr, i12);
            int i13 = i12 + length;
            cArr[i13] = '=';
            cArr[i13 + 1] = '\"';
            this.mOutputPtr = i13 + 2;
        }
        int length2 = str2 == null ? 0 : str2.length();
        if (length2 > 0) {
            Writer writer = this.mAttrValueWriter;
            if (writer != null) {
                writer.write(str2, 0, length2);
            } else {
                writeAttrValue(str2, length2);
            }
        }
        fastWriteRaw('\"');
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public void writeAttribute(String str, String str2, String str3) throws XMLStreamException, IOException {
        if (this.mOut == null) {
            return;
        }
        if (this.mCheckNames) {
            verifyNameValidity(str, this.mNsAware);
            verifyNameValidity(str2, this.mNsAware);
        }
        int length = str.length();
        if ((this.mOutputBufLen - this.mOutputPtr) - ((str2.length() + 4) + length) < 0) {
            fastWriteRaw(' ');
            if (length > 0) {
                fastWriteRaw(str);
                fastWriteRaw(':');
            }
            fastWriteRaw(str2);
            fastWriteRaw('=', '\"');
        } else {
            int i10 = this.mOutputPtr;
            char[] cArr = this.mOutputBuffer;
            int i11 = i10 + 1;
            cArr[i10] = ' ';
            str.getChars(0, length, cArr, i11);
            int i12 = i11 + length;
            int i13 = i12 + 1;
            cArr[i12] = ':';
            int length2 = str2.length();
            str2.getChars(0, length2, cArr, i13);
            int i14 = length2 + i13;
            cArr[i14] = '=';
            cArr[i14 + 1] = '\"';
            this.mOutputPtr = i14 + 2;
        }
        int length3 = str3 == null ? 0 : str3.length();
        if (length3 > 0) {
            Writer writer = this.mAttrValueWriter;
            if (writer != null) {
                writer.write(str3, 0, length3);
            } else {
                writeAttrValue(str3, length3);
            }
        }
        fastWriteRaw('\"');
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public void writeAttribute(String str, String str2, char[] cArr, int i10, int i11) throws XMLStreamException, IOException {
        if (this.mOut == null) {
            return;
        }
        if (this.mCheckNames) {
            verifyNameValidity(str, this.mNsAware);
            verifyNameValidity(str2, this.mNsAware);
        }
        int length = str.length();
        if ((this.mOutputBufLen - this.mOutputPtr) - ((str2.length() + 4) + length) < 0) {
            fastWriteRaw(' ');
            if (length > 0) {
                fastWriteRaw(str);
                fastWriteRaw(':');
            }
            fastWriteRaw(str2);
            fastWriteRaw('=', '\"');
        } else {
            int i12 = this.mOutputPtr;
            char[] cArr2 = this.mOutputBuffer;
            int i13 = i12 + 1;
            cArr2[i12] = ' ';
            str.getChars(0, length, cArr2, i13);
            int i14 = i13 + length;
            int i15 = i14 + 1;
            cArr2[i14] = ':';
            int length2 = str2.length();
            str2.getChars(0, length2, cArr2, i15);
            int i16 = length2 + i15;
            cArr2[i16] = '=';
            cArr2[i16 + 1] = '\"';
            this.mOutputPtr = i16 + 2;
        }
        if (i11 > 0) {
            Writer writer = this.mAttrValueWriter;
            if (writer != null) {
                writer.write(cArr, i10, i11);
            } else {
                writeAttrValue(cArr, i10, i11);
            }
        }
        fastWriteRaw('\"');
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public void writeAttribute(String str, char[] cArr, int i10, int i11) throws XMLStreamException, IOException {
        if (this.mOut == null) {
            return;
        }
        if (this.mCheckNames) {
            verifyNameValidity(str, this.mNsAware);
        }
        int length = str.length();
        int i12 = this.mOutputBufLen;
        int i13 = this.mOutputPtr;
        if ((i12 - i13) - (length + 3) < 0) {
            fastWriteRaw(' ');
            fastWriteRaw(str);
            fastWriteRaw('=', '\"');
        } else {
            char[] cArr2 = this.mOutputBuffer;
            int i14 = i13 + 1;
            cArr2[i13] = ' ';
            str.getChars(0, length, cArr2, i14);
            int i15 = i14 + length;
            cArr2[i15] = '=';
            cArr2[i15 + 1] = '\"';
            this.mOutputPtr = i15 + 2;
        }
        if (i11 > 0) {
            Writer writer = this.mAttrValueWriter;
            if (writer != null) {
                writer.write(cArr, i10, i11);
            } else {
                writeAttrValue(cArr, i10, i11);
            }
        }
        fastWriteRaw('\"');
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public int writeCData(String str) throws IOException {
        int iVerifyCDataContent;
        if (!this.mCheckContent || (iVerifyCDataContent = verifyCDataContent(str)) < 0) {
            fastWriteRaw("<![CDATA[");
            writeRaw(str, 0, str.length());
            fastWriteRaw("]]>");
            return -1;
        }
        if (!this.mFixContent) {
            return iVerifyCDataContent;
        }
        writeSegmentedCData(str, iVerifyCDataContent);
        return -1;
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public int writeCData(char[] cArr, int i10, int i11) throws IOException {
        int iVerifyCDataContent;
        if (!this.mCheckContent || (iVerifyCDataContent = verifyCDataContent(cArr, i10, i11)) < 0) {
            fastWriteRaw("<![CDATA[");
            writeRaw(cArr, i10, i11);
            fastWriteRaw("]]>");
            return -1;
        }
        if (!this.mFixContent) {
            return iVerifyCDataContent;
        }
        writeSegmentedCData(cArr, i10, i11, iVerifyCDataContent);
        return -1;
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public final void writeCDataEnd() throws IOException {
        fastWriteRaw("]]>");
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public final void writeCDataStart() throws IOException {
        fastWriteRaw("<![CDATA[");
    }

    /* JADX WARN: Code duplicated, block: B:50:0x007b  */
    /* JADX WARN: Code duplicated, block: B:51:0x007f  */
    /* JADX WARN: Code duplicated, block: B:55:0x008e  */
    /* JADX WARN: Code duplicated, block: B:69:0x0091 A[SYNTHETIC] */
    @Override // com.ctc.wstx.sw.XmlWriter
    public void writeCharacters(String str) throws IOException {
        if (this.mOut == null) {
            return;
        }
        Writer writer = this.mTextWriter;
        if (writer != null) {
            writer.write(str);
            return;
        }
        int length = str.length();
        int[] iArr = QUOTABLE_TEXT_CHARS;
        int i10 = this.mEncHighChar;
        int iMin = Math.min(iArr.length, i10);
        int i11 = 0;
        while (true) {
            String strValueOf = null;
            while (i11 < length) {
                int i12 = i11 + 1;
                char cCharAt = str.charAt(i11);
                if (cCharAt < iMin) {
                    if (iArr[cCharAt] != 0) {
                        if (cCharAt >= ' ') {
                            if (cCharAt == '<') {
                                strValueOf = "&lt;";
                            } else if (cCharAt == '&') {
                                strValueOf = "&amp;";
                            } else if (cCharAt == '>') {
                                if (i12 < 2 || str.charAt(i11 - 1) == ']') {
                                    strValueOf = "&gt;";
                                }
                            } else if (cCharAt >= 127) {
                            }
                            if (strValueOf != null) {
                                writeRaw(strValueOf);
                            } else {
                                writeAsEntity(str.charAt(i11));
                            }
                            i11 = i12;
                        } else if (cCharAt != '\n' && cCharAt != '\t') {
                            if (cCharAt == '\r') {
                                if (this.mEscapeCR) {
                                    if (strValueOf != null) {
                                        writeRaw(strValueOf);
                                    } else {
                                        writeAsEntity(str.charAt(i11));
                                    }
                                    i11 = i12;
                                }
                            } else if (!this.mXml11 || cCharAt == 0) {
                                cCharAt = handleInvalidChar(cCharAt);
                                strValueOf = String.valueOf(cCharAt);
                            } else {
                                if (strValueOf != null) {
                                    writeRaw(strValueOf);
                                } else {
                                    writeAsEntity(str.charAt(i11));
                                }
                                i11 = i12;
                            }
                        }
                    }
                    if (this.mOutputPtr >= this.mOutputBufLen) {
                        flushBuffer();
                    }
                    char[] cArr = this.mOutputBuffer;
                    int i13 = this.mOutputPtr;
                    this.mOutputPtr = i13 + 1;
                    cArr[i13] = cCharAt;
                    i11 = i12;
                } else {
                    if (cCharAt >= i10) {
                        if (strValueOf != null) {
                            writeRaw(strValueOf);
                        } else {
                            writeAsEntity(str.charAt(i11));
                        }
                        i11 = i12;
                    }
                    if (this.mOutputPtr >= this.mOutputBufLen) {
                        flushBuffer();
                    }
                    char[] cArr2 = this.mOutputBuffer;
                    int i14 = this.mOutputPtr;
                    this.mOutputPtr = i14 + 1;
                    cArr2[i14] = cCharAt;
                    i11 = i12;
                }
            }
            return;
        }
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public void writeCharacters(char[] cArr, int i10, int i11) throws IOException {
        String strValueOf;
        if (this.mOut == null) {
            return;
        }
        Writer writer = this.mTextWriter;
        if (writer != null) {
            writer.write(cArr, i10, i11);
            return;
        }
        int[] iArr = QUOTABLE_TEXT_CHARS;
        int i12 = this.mEncHighChar;
        int iMin = Math.min(iArr.length, i12);
        int i13 = i11 + i10;
        do {
            char cHandleInvalidChar = 0;
            int i14 = i10;
            while (true) {
                strValueOf = null;
                if (i14 >= i13) {
                    break;
                }
                cHandleInvalidChar = cArr[i14];
                if (cHandleInvalidChar < iMin) {
                    if (iArr[cHandleInvalidChar] == 0) {
                        continue;
                    } else {
                        if (cHandleInvalidChar == '<') {
                            strValueOf = "&lt;";
                            break;
                        }
                        if (cHandleInvalidChar == '&') {
                            strValueOf = "&amp;";
                            break;
                        }
                        if (cHandleInvalidChar == '>') {
                            if (i14 == i10 || cArr[i14 - 1] == ']') {
                                strValueOf = "&gt;";
                                break;
                            }
                        } else if (cHandleInvalidChar < ' ') {
                            if (cHandleInvalidChar != '\n' && cHandleInvalidChar != '\t') {
                                if (cHandleInvalidChar != '\r') {
                                    if (this.mXml11 && cHandleInvalidChar != 0) {
                                        break;
                                    }
                                    cHandleInvalidChar = handleInvalidChar(cHandleInvalidChar);
                                    strValueOf = String.valueOf(cHandleInvalidChar);
                                    break;
                                }
                                if (this.mEscapeCR) {
                                    break;
                                }
                            }
                        } else if (cHandleInvalidChar >= 127) {
                            break;
                        }
                    }
                    i14++;
                } else if (cHandleInvalidChar >= i12) {
                    break;
                } else {
                    i14++;
                }
            }
            int i15 = i14 - i10;
            if (i15 > 0) {
                writeRaw(cArr, i10, i15);
            }
            if (strValueOf != null) {
                writeRaw(strValueOf);
            } else if (i14 < i13) {
                writeAsEntity(cHandleInvalidChar);
            }
            i10 = i14 + 1;
        } while (i10 < i13);
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public int writeComment(String str) throws IOException {
        int iVerifyCommentContent;
        if (!this.mCheckContent || (iVerifyCommentContent = verifyCommentContent(str)) < 0) {
            fastWriteRaw("<!--");
            writeRaw(str);
            fastWriteRaw("-->");
            return -1;
        }
        if (!this.mFixContent) {
            return iVerifyCommentContent;
        }
        writeSegmentedComment(str, iVerifyCommentContent);
        return -1;
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public final void writeCommentEnd() throws IOException {
        fastWriteRaw("-->");
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public final void writeCommentStart() throws IOException {
        fastWriteRaw("<!--");
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public void writeDTD(String str) throws IOException {
        writeRaw(str);
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public void writeDTD(String str, String str2, String str3, String str4) throws XMLStreamException, IOException {
        fastWriteRaw("<!DOCTYPE ");
        if (this.mCheckNames) {
            verifyNameValidity(str, false);
        }
        fastWriteRaw(str);
        if (str2 != null) {
            if (str3 != null) {
                fastWriteRaw(" PUBLIC \"");
                fastWriteRaw(str3);
                fastWriteRaw("\" \"");
            } else {
                fastWriteRaw(" SYSTEM \"");
            }
            fastWriteRaw(str2);
            fastWriteRaw('\"');
        }
        if (str4 != null && str4.length() > 0) {
            fastWriteRaw(' ', '[');
            fastWriteRaw(str4);
            fastWriteRaw(']');
        }
        fastWriteRaw('>');
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public void writeEndTag(String str) throws IOException {
        int i10 = this.mOutputPtr;
        if ((this.mOutputBufLen - i10) - (str.length() + 3) < 0) {
            fastWriteRaw('<', '/');
            fastWriteRaw(str);
            fastWriteRaw('>');
            return;
        }
        char[] cArr = this.mOutputBuffer;
        int i11 = i10 + 1;
        cArr[i10] = '<';
        int i12 = i10 + 2;
        cArr[i11] = '/';
        int length = str.length();
        str.getChars(0, length, cArr, i12);
        int i13 = length + i12;
        cArr[i13] = '>';
        this.mOutputPtr = i13 + 1;
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public void writeEndTag(String str, String str2) throws IOException {
        if (str == null || str.length() == 0) {
            writeEndTag(str2);
            return;
        }
        int i10 = this.mOutputPtr;
        int length = str.length();
        if ((this.mOutputBufLen - i10) - ((str2.length() + 4) + length) < 0) {
            fastWriteRaw('<', '/');
            fastWriteRaw(str);
            fastWriteRaw(':');
            fastWriteRaw(str2);
            fastWriteRaw('>');
            return;
        }
        char[] cArr = this.mOutputBuffer;
        int i11 = i10 + 1;
        cArr[i10] = '<';
        int i12 = i10 + 2;
        cArr[i11] = '/';
        str.getChars(0, length, cArr, i12);
        int i13 = i12 + length;
        int i14 = i13 + 1;
        cArr[i13] = ':';
        int length2 = str2.length();
        str2.getChars(0, length2, cArr, i14);
        int i15 = length2 + i14;
        cArr[i15] = '>';
        this.mOutputPtr = i15 + 1;
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public void writeEntityReference(String str) throws XMLStreamException, IOException {
        if (this.mCheckNames) {
            verifyNameValidity(str, this.mNsAware);
        }
        fastWriteRaw('&');
        fastWriteRaw(str);
        fastWriteRaw(';');
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public int writePI(String str, String str2) throws XMLStreamException, IOException {
        int iIndexOf;
        int iIndexOf2;
        if (this.mCheckNames) {
            verifyNameValidity(str, this.mNsAware);
        }
        fastWriteRaw('<', '?');
        fastWriteRaw(str);
        if (str2 != null && str2.length() > 0) {
            if (this.mCheckContent && (iIndexOf = str2.indexOf(63)) >= 0 && (iIndexOf2 = str2.indexOf("?>", iIndexOf)) >= 0) {
                return iIndexOf2;
            }
            fastWriteRaw(' ');
            writeRaw(str2);
        }
        fastWriteRaw('?', '>');
        return -1;
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public final void writePIEnd() throws IOException {
        fastWriteRaw('?', '>');
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public final void writePIStart(String str, boolean z10) throws IOException {
        fastWriteRaw('<', '?');
        fastWriteRaw(str);
        if (z10) {
            fastWriteRaw(' ');
        }
    }

    public final void writePrefixedName(String str, String str2) throws IOException {
        fastWriteRaw(' ');
        if (str.length() > 0) {
            fastWriteRaw(str);
            fastWriteRaw(':');
        }
        fastWriteRaw(str2);
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public void writeRaw(String str) throws IOException {
        if (this.mOut == null) {
            return;
        }
        int length = str.length();
        if (length >= this.mSmallWriteSize) {
            writeRaw(str, 0, length);
            return;
        }
        if (this.mOutputPtr + length >= this.mOutputBufLen) {
            flushBuffer();
        }
        str.getChars(0, length, this.mOutputBuffer, this.mOutputPtr);
        this.mOutputPtr += length;
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public void writeRaw(String str, int i10, int i11) throws IOException {
        if (this.mOut == null) {
            return;
        }
        int i12 = this.mSmallWriteSize;
        if (i11 < i12) {
            if (this.mOutputPtr + i11 >= this.mOutputBufLen) {
                flushBuffer();
            }
            str.getChars(i10, i10 + i11, this.mOutputBuffer, this.mOutputPtr);
            this.mOutputPtr += i11;
            return;
        }
        int i13 = this.mOutputPtr;
        if (i13 > 0) {
            if (i13 < i12) {
                int i14 = i12 - i13;
                int i15 = i10 + i14;
                str.getChars(i10, i15, this.mOutputBuffer, i13);
                this.mOutputPtr = i13 + i14;
                i11 -= i14;
                i10 = i15;
            }
            flushBuffer();
        }
        this.mOut.write(str, i10, i11);
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public void writeRaw(char[] cArr, int i10, int i11) throws IOException {
        if (this.mOut == null) {
            return;
        }
        int i12 = this.mSmallWriteSize;
        if (i11 < i12) {
            if (this.mOutputPtr + i11 > this.mOutputBufLen) {
                flushBuffer();
            }
            System.arraycopy(cArr, i10, this.mOutputBuffer, this.mOutputPtr, i11);
            this.mOutputPtr += i11;
            return;
        }
        int i13 = this.mOutputPtr;
        if (i13 > 0) {
            if (i13 < i12) {
                int i14 = i12 - i13;
                System.arraycopy(cArr, i10, this.mOutputBuffer, i13, i14);
                this.mOutputPtr = i13 + i14;
                i11 -= i14;
                i10 += i14;
            }
            flushBuffer();
        }
        this.mOut.write(cArr, i10, i11);
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public final void writeRawAscii(char[] cArr, int i10, int i11) throws IOException {
        writeRaw(cArr, i10, i11);
    }

    public void writeSegmentedCData(String str, int i10) throws IOException {
        int i11 = 0;
        while (i10 >= 0) {
            fastWriteRaw("<![CDATA[");
            int i12 = i10 + 2;
            writeRaw(str, i11, i12 - i11);
            fastWriteRaw("]]>");
            i11 = i12;
            i10 = str.indexOf("]]>", i12);
        }
        fastWriteRaw("<![CDATA[");
        writeRaw(str, i11, str.length() - i11);
        fastWriteRaw("]]>");
    }

    public void writeSegmentedCData(char[] cArr, int i10, int i11, int i12) throws IOException {
        int i13 = i11 + i10;
        while (i12 >= 0) {
            fastWriteRaw("<![CDATA[");
            int i14 = i12 + 2;
            writeRaw(cArr, i10, i14 - i10);
            fastWriteRaw("]]>");
            i12 = verifyCDataContent(cArr, i14, i13);
            i10 = i14;
        }
        fastWriteRaw("<![CDATA[");
        writeRaw(cArr, i10, i13 - i10);
        fastWriteRaw("]]>");
    }

    public void writeSegmentedComment(String str, int i10) throws IOException {
        int length = str.length();
        int i11 = length - 1;
        if (i10 == i11) {
            fastWriteRaw("<!--");
            writeRaw(str);
            fastWriteRaw(" -->");
            return;
        }
        fastWriteRaw("<!--");
        int i12 = 0;
        while (i10 >= 0) {
            int i13 = i10 + 1;
            writeRaw(str, i12, i13 - i12);
            fastWriteRaw(' ');
            i12 = i13;
            i10 = str.indexOf("--", i13);
        }
        writeRaw(str, i12, length - i12);
        if (str.charAt(i11) == '-') {
            fastWriteRaw(' ');
        }
        fastWriteRaw("-->");
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public void writeStartTagEmptyEnd() throws IOException {
        int i10 = this.mOutputPtr;
        if (i10 + 3 >= this.mOutputBufLen) {
            if (this.mOut == null) {
                return;
            }
            flushBuffer();
            i10 = this.mOutputPtr;
        }
        char[] cArr = this.mOutputBuffer;
        if (this.mAddSpaceAfterEmptyElem) {
            cArr[i10] = ' ';
            i10++;
        }
        cArr[i10] = '/';
        cArr[i10 + 1] = '>';
        this.mOutputPtr = i10 + 2;
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public void writeStartTagEnd() throws IOException {
        fastWriteRaw('>');
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public void writeStartTagStart(String str) throws XMLStreamException, IOException {
        if (this.mCheckNames) {
            verifyNameValidity(str, this.mNsAware);
        }
        int i10 = this.mOutputPtr;
        if ((this.mOutputBufLen - i10) - (str.length() + 1) < 0) {
            fastWriteRaw('<');
            fastWriteRaw(str);
            return;
        }
        char[] cArr = this.mOutputBuffer;
        int i11 = i10 + 1;
        cArr[i10] = '<';
        int length = str.length();
        str.getChars(0, length, cArr, i11);
        this.mOutputPtr = length + i11;
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public void writeStartTagStart(String str, String str2) throws XMLStreamException, IOException {
        if (str == null || str.length() == 0) {
            writeStartTagStart(str2);
            return;
        }
        if (this.mCheckNames) {
            verifyNameValidity(str, this.mNsAware);
            verifyNameValidity(str2, this.mNsAware);
        }
        int i10 = this.mOutputPtr;
        int length = str.length();
        if ((this.mOutputBufLen - i10) - ((str2.length() + 2) + length) < 0) {
            fastWriteRaw('<');
            fastWriteRaw(str);
            fastWriteRaw(':');
            fastWriteRaw(str2);
            return;
        }
        char[] cArr = this.mOutputBuffer;
        int i11 = i10 + 1;
        cArr[i10] = '<';
        str.getChars(0, length, cArr, i11);
        int i12 = i11 + length;
        int i13 = i12 + 1;
        cArr[i12] = ':';
        int length2 = str2.length();
        str2.getChars(0, length2, cArr, i13);
        this.mOutputPtr = length2 + i13;
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public void writeTypedAttribute(String str, String str2, String str3, AsciiValueEncoder asciiValueEncoder, XMLValidator xMLValidator, char[] cArr) throws XMLStreamException, IOException {
        if (this.mOut == null) {
            return;
        }
        String str4 = str == null ? "" : str;
        String str5 = str3 == null ? "" : str3;
        int length = str4.length();
        if (this.mCheckNames) {
            if (length > 0) {
                verifyNameValidity(str4, this.mNsAware);
            }
            verifyNameValidity(str2, this.mNsAware);
        }
        if ((this.mOutputBufLen - this.mOutputPtr) - ((str2.length() + 4) + length) < 0) {
            writePrefixedName(str4, str2);
            fastWriteRaw('=', '\"');
        } else {
            int i10 = this.mOutputPtr;
            char[] cArr2 = this.mOutputBuffer;
            int i11 = i10 + 1;
            cArr2[i10] = ' ';
            if (length > 0) {
                str4.getChars(0, length, cArr2, i11);
                int i12 = i11 + length;
                cArr2[i12] = ':';
                i11 = i12 + 1;
            }
            int length2 = str2.length();
            str2.getChars(0, length2, cArr2, i11);
            int i13 = length2 + i11;
            cArr2[i13] = '=';
            cArr2[i13 + 1] = '\"';
            this.mOutputPtr = i13 + 2;
        }
        if (asciiValueEncoder.bufferNeedsFlush(this.mOutputBufLen - this.mOutputPtr)) {
            flush();
        }
        int i14 = this.mOutputPtr;
        this.mOutputPtr = asciiValueEncoder.encodeMore(this.mOutputBuffer, i14, this.mOutputBufLen);
        if (asciiValueEncoder.isCompleted()) {
            xMLValidator.validateAttribute(str2, str5, str4, this.mOutputBuffer, i14, this.mOutputPtr);
            fastWriteRaw('\"');
            return;
        }
        StringBuilder sb2 = new StringBuilder(this.mOutputBuffer.length << 1);
        sb2.append(this.mOutputBuffer, i14, this.mOutputPtr - i14);
        do {
            flush();
            int i15 = this.mOutputPtr;
            int iEncodeMore = asciiValueEncoder.encodeMore(this.mOutputBuffer, i15, this.mOutputBufLen);
            this.mOutputPtr = iEncodeMore;
            sb2.append(this.mOutputBuffer, i15, iEncodeMore - i15);
        } while (!asciiValueEncoder.isCompleted());
        fastWriteRaw('\"');
        xMLValidator.validateAttribute(str2, str5, str4, sb2.toString());
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public void writeTypedAttribute(String str, String str2, AsciiValueEncoder asciiValueEncoder) throws XMLStreamException, IOException {
        if (this.mOut == null) {
            return;
        }
        if (this.mCheckNames) {
            verifyNameValidity(str, this.mNsAware);
            verifyNameValidity(str2, this.mNsAware);
        }
        int length = str.length();
        int length2 = str2.length();
        int i10 = this.mOutputPtr;
        if (i10 + 4 + length + length2 > this.mOutputBufLen) {
            writePrefixedName(str, str2);
            fastWriteRaw('=', '\"');
        } else {
            char[] cArr = this.mOutputBuffer;
            int i11 = i10 + 1;
            cArr[i10] = ' ';
            if (length > 0) {
                str.getChars(0, length, cArr, i11);
                int i12 = i11 + length;
                cArr[i12] = ':';
                i11 = i12 + 1;
            }
            str2.getChars(0, length2, cArr, i11);
            int i13 = i11 + length2;
            cArr[i13] = '=';
            cArr[i13 + 1] = '\"';
            this.mOutputPtr = i13 + 2;
        }
        if (asciiValueEncoder.bufferNeedsFlush(this.mOutputBufLen - this.mOutputPtr)) {
            flush();
        }
        while (true) {
            this.mOutputPtr = asciiValueEncoder.encodeMore(this.mOutputBuffer, this.mOutputPtr, this.mOutputBufLen);
            if (asciiValueEncoder.isCompleted()) {
                fastWriteRaw('\"');
                return;
            }
            flush();
        }
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public void writeTypedAttribute(String str, AsciiValueEncoder asciiValueEncoder) throws XMLStreamException, IOException {
        if (this.mOut == null) {
            return;
        }
        if (this.mCheckNames) {
            verifyNameValidity(str, this.mNsAware);
        }
        int length = str.length();
        int i10 = this.mOutputPtr;
        if (i10 + 3 + length > this.mOutputBufLen) {
            fastWriteRaw(' ');
            fastWriteRaw(str);
            fastWriteRaw('=', '\"');
        } else {
            char[] cArr = this.mOutputBuffer;
            int i11 = i10 + 1;
            cArr[i10] = ' ';
            str.getChars(0, length, cArr, i11);
            int i12 = i11 + length;
            cArr[i12] = '=';
            cArr[i12 + 1] = '\"';
            this.mOutputPtr = i12 + 2;
        }
        if (asciiValueEncoder.bufferNeedsFlush(this.mOutputBufLen - this.mOutputPtr)) {
            flush();
        }
        while (true) {
            this.mOutputPtr = asciiValueEncoder.encodeMore(this.mOutputBuffer, this.mOutputPtr, this.mOutputBufLen);
            if (asciiValueEncoder.isCompleted()) {
                fastWriteRaw('\"');
                return;
            }
            flush();
        }
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public final void writeTypedElement(AsciiValueEncoder asciiValueEncoder) throws IOException {
        if (this.mOut == null) {
            return;
        }
        if (asciiValueEncoder.bufferNeedsFlush(this.mOutputBufLen - this.mOutputPtr)) {
            flush();
        }
        while (true) {
            this.mOutputPtr = asciiValueEncoder.encodeMore(this.mOutputBuffer, this.mOutputPtr, this.mOutputBufLen);
            if (asciiValueEncoder.isCompleted()) {
                return;
            } else {
                flush();
            }
        }
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public final void writeTypedElement(AsciiValueEncoder asciiValueEncoder, XMLValidator xMLValidator, char[] cArr) throws XMLStreamException, IOException {
        if (this.mOut == null) {
            return;
        }
        if (asciiValueEncoder.bufferNeedsFlush(this.mOutputBufLen - this.mOutputPtr)) {
            flush();
        }
        int i10 = this.mOutputPtr;
        while (true) {
            int iEncodeMore = asciiValueEncoder.encodeMore(this.mOutputBuffer, this.mOutputPtr, this.mOutputBufLen);
            this.mOutputPtr = iEncodeMore;
            xMLValidator.validateText(this.mOutputBuffer, i10, iEncodeMore, false);
            if (asciiValueEncoder.isCompleted()) {
                return;
            }
            flush();
            i10 = this.mOutputPtr;
        }
    }

    @Override // com.ctc.wstx.sw.XmlWriter
    public void writeXmlDeclaration(String str, String str2, String str3) throws IOException {
        char c10 = this.mUseDoubleQuotesInXmlDecl ? '\"' : '\'';
        fastWriteRaw("<?xml version=");
        fastWriteRaw(c10);
        fastWriteRaw(str);
        fastWriteRaw(c10);
        if (str2 != null && str2.length() > 0) {
            fastWriteRaw(" encoding=");
            fastWriteRaw(c10);
            fastWriteRaw(str2);
            fastWriteRaw(c10);
        }
        if (str3 != null) {
            fastWriteRaw(" standalone=");
            fastWriteRaw(c10);
            fastWriteRaw(str3);
            fastWriteRaw(c10);
        }
        fastWriteRaw('?', '>');
    }
}
