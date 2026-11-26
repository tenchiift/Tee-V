package com.ctc.wstx.sw;

import com.ctc.wstx.api.WriterConfig;
import com.ctc.wstx.io.CharsetNames;
import java.io.IOException;
import java.io.OutputStream;
import javax.xml.stream.XMLStreamException;

/* JADX INFO: loaded from: classes.dex */
public final class ISOLatin1XmlWriter extends EncodingXmlWriter {
    public ISOLatin1XmlWriter(OutputStream outputStream, WriterConfig writerConfig, boolean z10) throws IOException {
        super(outputStream, writerConfig, CharsetNames.CS_ISO_LATIN1, z10);
    }

    public void handleInvalidLatinChar(int i10) throws IOException {
        flush();
        throw new IOException("Invalid XML character (0x" + Integer.toHexString(i10) + "); can only be output using character entity when using ISO-8859-1 encoding");
    }

    @Override // com.ctc.wstx.sw.EncodingXmlWriter
    public void writeAttrValue(String str) throws IOException {
        int i10;
        int length = str.length();
        int iWriteAsEntity = this.mOutputPtr;
        int i11 = 0;
        while (length > 0) {
            int length2 = this.mOutputBuffer.length - iWriteAsEntity;
            if (length2 < 1) {
                this.mOutputPtr = iWriteAsEntity;
                flushBuffer();
                length2 = this.mOutputBuffer.length;
                iWriteAsEntity = 0;
            }
            if (this.mSurrogate != 0) {
                int i12 = i11 + 1;
                int iCalcSurrogate = calcSurrogate(str.charAt(i11));
                this.mOutputPtr = iWriteAsEntity;
                iWriteAsEntity = writeAsEntity(iCalcSurrogate);
                length--;
                i11 = i12;
            } else {
                if (length2 > length) {
                    length2 = length;
                }
                int i13 = i11 + length2;
                while (true) {
                    if (i11 < i13) {
                        int i14 = i11 + 1;
                        int iCharAt = str.charAt(i11);
                        if (iCharAt < 32) {
                            if (iCharAt == 13) {
                                if (this.mEscapeCR) {
                                    i11 = i14;
                                } else {
                                    i10 = iWriteAsEntity + 1;
                                    this.mOutputBuffer[iWriteAsEntity] = (byte) iCharAt;
                                    i11 = i14;
                                    iWriteAsEntity = i10;
                                }
                            } else if (iCharAt == 10 || iCharAt == 9 || !this.mCheckContent || (this.mXml11 && iCharAt != 0)) {
                                i11 = i14;
                            } else {
                                i10 = iWriteAsEntity + 1;
                                this.mOutputBuffer[iWriteAsEntity] = (byte) handleInvalidChar(iCharAt);
                                i11 = i14;
                                iWriteAsEntity = i10;
                            }
                        } else if (iCharAt < 127) {
                            if (iCharAt == 60 || iCharAt == 38 || iCharAt == 34) {
                                i11 = i14;
                            } else {
                                i10 = iWriteAsEntity + 1;
                                this.mOutputBuffer[iWriteAsEntity] = (byte) iCharAt;
                                i11 = i14;
                                iWriteAsEntity = i10;
                            }
                        } else if (iCharAt > 159 && iCharAt <= 255) {
                            i10 = iWriteAsEntity + 1;
                            this.mOutputBuffer[iWriteAsEntity] = (byte) iCharAt;
                            i11 = i14;
                            iWriteAsEntity = i10;
                        } else if (iCharAt < 55296 || iCharAt > 57343) {
                            i11 = i14;
                        } else {
                            this.mSurrogate = iCharAt;
                            if (i14 == i13) {
                                i11 = i14;
                            } else {
                                i11 += 2;
                                iCharAt = calcSurrogate(str.charAt(i14));
                            }
                        }
                        this.mOutputPtr = iWriteAsEntity;
                        iWriteAsEntity = writeAsEntity(iCharAt);
                        length = str.length() - i11;
                    }
                    length -= length2;
                }
            }
        }
        this.mOutputPtr = iWriteAsEntity;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.ctc.wstx.sw.EncodingXmlWriter
    public void writeAttrValue(char[] cArr, int i10, int i11) throws IOException {
        int i12;
        int iWriteAsEntity = this.mOutputPtr;
        while (i11 > 0) {
            int length = this.mOutputBuffer.length - iWriteAsEntity;
            if (length < 1) {
                this.mOutputPtr = iWriteAsEntity;
                flushBuffer();
                length = this.mOutputBuffer.length;
                iWriteAsEntity = 0;
            }
            if (this.mSurrogate != 0) {
                int i13 = i10 + 1;
                int iCalcSurrogate = calcSurrogate(cArr[i10]);
                this.mOutputPtr = iWriteAsEntity;
                iWriteAsEntity = writeAsEntity(iCalcSurrogate);
                i11--;
                i10 = i13;
            } else {
                if (length > i11) {
                    length = i11;
                }
                int i14 = i10 + length;
                while (true) {
                    if (i10 < i14) {
                        int i15 = i10 + 1;
                        char cCalcSurrogate = cArr[i10];
                        if (cCalcSurrogate < 32) {
                            if (cCalcSurrogate == 13) {
                                if (this.mEscapeCR) {
                                    this.mOutputPtr = iWriteAsEntity;
                                    length -= i14 - i15;
                                    iWriteAsEntity = writeAsEntity(cCalcSurrogate);
                                } else {
                                    i12 = iWriteAsEntity + 1;
                                    this.mOutputBuffer[iWriteAsEntity] = (byte) cCalcSurrogate;
                                    i10 = i15;
                                    iWriteAsEntity = i12;
                                }
                            } else if (cCalcSurrogate == 10 || cCalcSurrogate == 9 || !this.mCheckContent || (this.mXml11 && cCalcSurrogate != 0)) {
                                this.mOutputPtr = iWriteAsEntity;
                                length -= i14 - i15;
                                iWriteAsEntity = writeAsEntity(cCalcSurrogate);
                            } else {
                                i12 = iWriteAsEntity + 1;
                                this.mOutputBuffer[iWriteAsEntity] = (byte) handleInvalidChar(cCalcSurrogate);
                                i10 = i15;
                                iWriteAsEntity = i12;
                            }
                        } else if (cCalcSurrogate < 127) {
                            if (cCalcSurrogate == 60 || cCalcSurrogate == 38 || cCalcSurrogate == 34) {
                                this.mOutputPtr = iWriteAsEntity;
                                length -= i14 - i15;
                                iWriteAsEntity = writeAsEntity(cCalcSurrogate);
                            } else {
                                i12 = iWriteAsEntity + 1;
                                this.mOutputBuffer[iWriteAsEntity] = (byte) cCalcSurrogate;
                                i10 = i15;
                                iWriteAsEntity = i12;
                            }
                        } else if (cCalcSurrogate > 159 && cCalcSurrogate <= 255) {
                            i12 = iWriteAsEntity + 1;
                            this.mOutputBuffer[iWriteAsEntity] = (byte) cCalcSurrogate;
                            i10 = i15;
                            iWriteAsEntity = i12;
                        } else if (cCalcSurrogate < 55296 || cCalcSurrogate > 57343) {
                            this.mOutputPtr = iWriteAsEntity;
                            length -= i14 - i15;
                            iWriteAsEntity = writeAsEntity(cCalcSurrogate);
                        } else {
                            this.mSurrogate = cCalcSurrogate;
                            if (i15 != i14) {
                                cCalcSurrogate = calcSurrogate(cArr[i15]);
                                i15 = i10 + 2;
                                this.mOutputPtr = iWriteAsEntity;
                                length -= i14 - i15;
                                iWriteAsEntity = writeAsEntity(cCalcSurrogate);
                            }
                        }
                        i10 = i15;
                    }
                    i11 -= length;
                }
            }
        }
        this.mOutputPtr = iWriteAsEntity;
    }

    @Override // com.ctc.wstx.sw.EncodingXmlWriter
    public int writeCDataContent(String str) throws IOException {
        int length = str.length();
        if (!this.mCheckContent) {
            writeRaw(str, 0, length);
            return -1;
        }
        int i10 = this.mOutputPtr;
        int i11 = 0;
        while (length > 0) {
            int length2 = this.mOutputBuffer.length - i10;
            if (length2 < 1) {
                this.mOutputPtr = i10;
                flushBuffer();
                length2 = this.mOutputBuffer.length;
                i10 = 0;
            }
            if (length2 > length) {
                length2 = length;
            }
            int i12 = i11 + length2;
            while (true) {
                if (i11 >= i12) {
                    length -= length2;
                    break;
                }
                int i13 = i11 + 1;
                char cCharAt = str.charAt(i11);
                if (cCharAt < ' ') {
                    if (cCharAt != '\n' && cCharAt != '\r' && cCharAt != '\t') {
                        this.mOutputPtr = i10;
                        cCharAt = handleInvalidChar(cCharAt);
                    }
                } else if (cCharAt > '~') {
                    if (cCharAt > 255) {
                        this.mOutputPtr = i10;
                        handleInvalidLatinChar(cCharAt);
                    } else if (this.mXml11 && cCharAt < 159 && cCharAt != 133) {
                        this.mOutputPtr = i10;
                        cCharAt = handleInvalidChar(cCharAt);
                    }
                } else if (cCharAt == '>' && i13 > 2 && str.charAt(i11 - 1) == ']') {
                    int i14 = i11 - 2;
                    if (str.charAt(i14) == ']') {
                        if (!this.mFixContent) {
                            return i14;
                        }
                        this.mOutputPtr = i10;
                        writeCDataEnd();
                        writeCDataStart();
                        writeAscii((byte) 62);
                        i10 = this.mOutputPtr;
                        length = str.length() - i13;
                        i11 = i13;
                        break;
                    }
                }
                this.mOutputBuffer[i10] = (byte) cCharAt;
                i11 = i13;
                i10++;
            }
        }
        this.mOutputPtr = i10;
        return -1;
    }

    @Override // com.ctc.wstx.sw.EncodingXmlWriter
    public int writeCDataContent(char[] cArr, int i10, int i11) throws IOException {
        if (!this.mCheckContent) {
            writeRaw(cArr, i10, i11);
            return -1;
        }
        int i12 = this.mOutputPtr;
        int i13 = i10;
        while (i11 > 0) {
            int length = this.mOutputBuffer.length - i12;
            if (length < 1) {
                this.mOutputPtr = i12;
                flushBuffer();
                length = this.mOutputBuffer.length;
                i12 = 0;
            }
            if (length > i11) {
                length = i11;
            }
            int i14 = i13 + length;
            while (i13 < i14) {
                int i15 = i13 + 1;
                char cHandleInvalidChar = cArr[i13];
                if (cHandleInvalidChar < ' ') {
                    if (cHandleInvalidChar != '\n' && cHandleInvalidChar != '\r' && cHandleInvalidChar != '\t') {
                        this.mOutputPtr = i12;
                        cHandleInvalidChar = handleInvalidChar(cHandleInvalidChar);
                    }
                } else if (cHandleInvalidChar > '~') {
                    if (cHandleInvalidChar > 255) {
                        this.mOutputPtr = i12;
                        handleInvalidLatinChar(cHandleInvalidChar);
                    } else if (this.mXml11 && cHandleInvalidChar < 159 && cHandleInvalidChar != 133) {
                        this.mOutputPtr = i12;
                        cHandleInvalidChar = handleInvalidChar(cHandleInvalidChar);
                    }
                } else if (cHandleInvalidChar == '>' && i15 >= i10 + 3 && cArr[i13 - 1] == ']') {
                    int i16 = i13 - 2;
                    if (cArr[i16] == ']') {
                        if (!this.mFixContent) {
                            return i16;
                        }
                        this.mOutputPtr = i12;
                        writeCDataEnd();
                        writeCDataStart();
                        writeAscii((byte) 62);
                        i12 = this.mOutputPtr;
                        length -= i14 - i15;
                        i13 = i15;
                        break;
                    }
                }
                this.mOutputBuffer[i12] = (byte) cHandleInvalidChar;
                i13 = i15;
                i12++;
            }
            i11 -= length;
        }
        this.mOutputPtr = i12;
        return -1;
    }

    @Override // com.ctc.wstx.sw.EncodingXmlWriter
    public int writeCommentContent(String str) throws IOException {
        int length = str.length();
        if (!this.mCheckContent) {
            writeRaw(str, 0, length);
            return -1;
        }
        int i10 = this.mOutputPtr;
        int i11 = 0;
        while (length > 0) {
            int length2 = this.mOutputBuffer.length - i10;
            if (length2 < 1) {
                this.mOutputPtr = i10;
                flushBuffer();
                length2 = this.mOutputBuffer.length;
                i10 = 0;
            }
            if (length2 > length) {
                length2 = length;
            }
            int i12 = i11 + length2;
            while (i11 < i12) {
                int i13 = i11 + 1;
                char cCharAt = str.charAt(i11);
                if (cCharAt < ' ') {
                    if (cCharAt != '\n' && cCharAt != '\r' && cCharAt != '\t') {
                        this.mOutputPtr = i10;
                        cCharAt = handleInvalidChar(cCharAt);
                    }
                } else if (cCharAt > '~') {
                    if (cCharAt > 255) {
                        this.mOutputPtr = i10;
                        handleInvalidLatinChar(cCharAt);
                    } else if (this.mXml11 && cCharAt < 159 && cCharAt != 133) {
                        this.mOutputPtr = i10;
                        cCharAt = handleInvalidChar(cCharAt);
                    }
                } else if (cCharAt == '-' && i13 > 1) {
                    int i14 = i11 - 1;
                    if (str.charAt(i14) == '-') {
                        if (!this.mFixContent) {
                            return i14;
                        }
                        byte[] bArr = this.mOutputBuffer;
                        int i15 = i10 + 1;
                        bArr[i10] = 32;
                        if (i15 >= bArr.length) {
                            this.mOutputPtr = i15;
                            flushBuffer();
                            i15 = 0;
                        }
                        this.mOutputBuffer[i15] = 45;
                        length2 -= i12 - i13;
                        i10 = i15 + 1;
                        i11 = i13;
                        break;
                    }
                }
                this.mOutputBuffer[i10] = (byte) cCharAt;
                i11 = i13;
                i10++;
            }
            length -= length2;
        }
        this.mOutputPtr = i10;
        return -1;
    }

    @Override // com.ctc.wstx.sw.EncodingXmlWriter
    public int writePIData(String str) throws XMLStreamException, IOException {
        int length = str.length();
        if (!this.mCheckContent) {
            writeRaw(str, 0, length);
            return -1;
        }
        int i10 = this.mOutputPtr;
        int i11 = 0;
        while (length > 0) {
            int length2 = this.mOutputBuffer.length - i10;
            if (length2 < 1) {
                this.mOutputPtr = i10;
                flushBuffer();
                length2 = this.mOutputBuffer.length;
                i10 = 0;
            }
            if (length2 > length) {
                length2 = length;
            }
            int i12 = i11 + length2;
            while (i11 < i12) {
                char cCharAt = str.charAt(i11);
                if (cCharAt < ' ') {
                    if (cCharAt != '\n' && cCharAt != '\r' && cCharAt != '\t') {
                        this.mOutputPtr = i10;
                        cCharAt = handleInvalidChar(cCharAt);
                    }
                } else if (cCharAt > '~') {
                    if (cCharAt > 255) {
                        this.mOutputPtr = i10;
                        handleInvalidLatinChar(cCharAt);
                    } else if (this.mXml11 && cCharAt < 159 && cCharAt != 133) {
                        this.mOutputPtr = i10;
                        cCharAt = handleInvalidChar(cCharAt);
                    }
                } else if (cCharAt == '>' && i11 > 0 && str.charAt(i11 - 1) == '?') {
                    return i11 - 2;
                }
                this.mOutputBuffer[i10] = (byte) cCharAt;
                i11++;
                i10++;
            }
            length -= length2;
        }
        this.mOutputPtr = i10;
        return -1;
    }

    @Override // com.ctc.wstx.sw.EncodingXmlWriter, com.ctc.wstx.sw.XmlWriter
    public void writeRaw(String str, int i10, int i11) throws IOException {
        if (this.mSurrogate != 0) {
            throwUnpairedSurrogate();
        }
        int i12 = this.mOutputPtr;
        while (i11 > 0) {
            int length = this.mOutputBuffer.length - i12;
            if (length < 1) {
                this.mOutputPtr = i12;
                flushBuffer();
                length = this.mOutputBuffer.length;
                i12 = 0;
            }
            if (length > i11) {
                length = i11;
            }
            if (this.mCheckContent) {
                int i13 = i10 + length;
                while (i10 < i13) {
                    char cCharAt = str.charAt(i10);
                    if (cCharAt < ' ') {
                        if (cCharAt != '\n' && cCharAt != '\r' && cCharAt != '\t') {
                            this.mOutputPtr = i12;
                            cCharAt = handleInvalidChar(cCharAt);
                        }
                    } else if (cCharAt > '~') {
                        if (cCharAt > 255) {
                            this.mOutputPtr = i12;
                            handleInvalidLatinChar(cCharAt);
                        } else if (this.mXml11 && cCharAt < 159 && cCharAt != 133) {
                            this.mOutputPtr = i12;
                            cCharAt = handleInvalidChar(cCharAt);
                        }
                    }
                    this.mOutputBuffer[i12] = (byte) cCharAt;
                    i10++;
                    i12++;
                }
            } else {
                int i14 = i10 + length;
                while (i10 < i14) {
                    this.mOutputBuffer[i12] = (byte) str.charAt(i10);
                    i10++;
                    i12++;
                }
            }
            i11 -= length;
        }
        this.mOutputPtr = i12;
    }

    @Override // com.ctc.wstx.sw.EncodingXmlWriter, com.ctc.wstx.sw.XmlWriter
    public void writeRaw(char[] cArr, int i10, int i11) throws IOException {
        if (this.mSurrogate != 0) {
            throwUnpairedSurrogate();
        }
        int i12 = this.mOutputPtr;
        while (i11 > 0) {
            int length = this.mOutputBuffer.length - i12;
            if (length < 1) {
                this.mOutputPtr = i12;
                flushBuffer();
                length = this.mOutputBuffer.length;
                i12 = 0;
            }
            if (length > i11) {
                length = i11;
            }
            if (this.mCheckContent) {
                int i13 = i10 + length;
                while (i10 < i13) {
                    char cHandleInvalidChar = cArr[i10];
                    if (cHandleInvalidChar < ' ') {
                        if (cHandleInvalidChar != '\n' && cHandleInvalidChar != '\r' && cHandleInvalidChar != '\t') {
                            this.mOutputPtr = i12;
                            cHandleInvalidChar = handleInvalidChar(cHandleInvalidChar);
                        }
                    } else if (cHandleInvalidChar > '~') {
                        if (cHandleInvalidChar > 255) {
                            this.mOutputPtr = i12;
                            handleInvalidLatinChar(cHandleInvalidChar);
                        } else if (this.mXml11 && cHandleInvalidChar < 159 && cHandleInvalidChar != 133) {
                            this.mOutputPtr = i12;
                            cHandleInvalidChar = handleInvalidChar(cHandleInvalidChar);
                        }
                    }
                    this.mOutputBuffer[i12] = (byte) cHandleInvalidChar;
                    i10++;
                    i12++;
                }
            } else {
                int i14 = i10 + length;
                while (i10 < i14) {
                    this.mOutputBuffer[i12] = (byte) cArr[i10];
                    i10++;
                    i12++;
                }
            }
            i11 -= length;
        }
        this.mOutputPtr = i12;
    }

    @Override // com.ctc.wstx.sw.EncodingXmlWriter
    public void writeTextContent(String str) throws IOException {
        int length = str.length();
        int i10 = 0;
        while (length > 0) {
            int length2 = this.mOutputBuffer.length - this.mOutputPtr;
            if (length2 < 1) {
                flushBuffer();
                length2 = this.mOutputBuffer.length;
            }
            if (this.mSurrogate != 0) {
                writeAsEntity(calcSurrogate(str.charAt(i10)));
                length--;
                i10++;
            } else {
                if (length2 > length) {
                    length2 = length;
                }
                int i11 = i10 + length2;
                while (true) {
                    if (i10 < i11) {
                        int i12 = i10 + 1;
                        int iCharAt = str.charAt(i10);
                        if (iCharAt < 32) {
                            if (iCharAt == 10 || iCharAt == 9) {
                                byte[] bArr = this.mOutputBuffer;
                                int i13 = this.mOutputPtr;
                                this.mOutputPtr = i13 + 1;
                                bArr[i13] = (byte) iCharAt;
                            } else if (iCharAt == 13) {
                                if (this.mEscapeCR) {
                                    i10 = i12;
                                } else {
                                    byte[] bArr2 = this.mOutputBuffer;
                                    int i14 = this.mOutputPtr;
                                    this.mOutputPtr = i14 + 1;
                                    bArr2[i14] = (byte) iCharAt;
                                }
                            } else if ((!this.mXml11 || iCharAt == 0) && this.mCheckContent) {
                                char cHandleInvalidChar = handleInvalidChar(iCharAt);
                                byte[] bArr3 = this.mOutputBuffer;
                                int i15 = this.mOutputPtr;
                                this.mOutputPtr = i15 + 1;
                                bArr3[i15] = (byte) cHandleInvalidChar;
                            } else {
                                i10 = i12;
                            }
                            i10 = i12;
                        } else if (iCharAt < 127) {
                            if (iCharAt == 60 || iCharAt == 38 || (iCharAt == 62 && (i12 <= 1 || str.charAt(i10 - 1) == ']'))) {
                                i10 = i12;
                            } else {
                                byte[] bArr4 = this.mOutputBuffer;
                                int i16 = this.mOutputPtr;
                                this.mOutputPtr = i16 + 1;
                                bArr4[i16] = (byte) iCharAt;
                                i10 = i12;
                            }
                        } else if (iCharAt > 159 && iCharAt <= 255) {
                            byte[] bArr5 = this.mOutputBuffer;
                            int i17 = this.mOutputPtr;
                            this.mOutputPtr = i17 + 1;
                            bArr5[i17] = (byte) iCharAt;
                            i10 = i12;
                        } else if (iCharAt < 55296 || iCharAt > 57343) {
                            i10 = i12;
                        } else {
                            this.mSurrogate = iCharAt;
                            if (i12 == i11) {
                                i10 = i12;
                            } else {
                                i10 += 2;
                                iCharAt = calcSurrogate(str.charAt(i12));
                            }
                        }
                        writeAsEntity(iCharAt);
                        length = str.length() - i10;
                    }
                    length -= length2;
                }
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.ctc.wstx.sw.EncodingXmlWriter
    public void writeTextContent(char[] cArr, int i10, int i11) throws IOException {
        while (i11 > 0) {
            int length = this.mOutputBuffer.length - this.mOutputPtr;
            if (length < 1) {
                flushBuffer();
                length = this.mOutputBuffer.length;
            }
            if (this.mSurrogate != 0) {
                writeAsEntity(calcSurrogate(cArr[i10]));
                i11--;
                i10++;
            } else {
                if (length > i11) {
                    length = i11;
                }
                int i12 = i10 + length;
                while (true) {
                    if (i10 < i12) {
                        int i13 = i10 + 1;
                        char cCalcSurrogate = cArr[i10];
                        if (cCalcSurrogate < 32) {
                            if (cCalcSurrogate == 10 || cCalcSurrogate == 9) {
                                byte[] bArr = this.mOutputBuffer;
                                int i14 = this.mOutputPtr;
                                this.mOutputPtr = i14 + 1;
                                bArr[i14] = (byte) cCalcSurrogate;
                            } else if (cCalcSurrogate == 13) {
                                if (this.mEscapeCR) {
                                    writeAsEntity(cCalcSurrogate);
                                    length -= i12 - i13;
                                } else {
                                    byte[] bArr2 = this.mOutputBuffer;
                                    int i15 = this.mOutputPtr;
                                    this.mOutputPtr = i15 + 1;
                                    bArr2[i15] = (byte) cCalcSurrogate;
                                }
                            } else if ((!this.mXml11 || cCalcSurrogate == 0) && this.mCheckContent) {
                                char cHandleInvalidChar = handleInvalidChar(cCalcSurrogate);
                                byte[] bArr3 = this.mOutputBuffer;
                                int i16 = this.mOutputPtr;
                                this.mOutputPtr = i16 + 1;
                                bArr3[i16] = (byte) cHandleInvalidChar;
                            } else {
                                writeAsEntity(cCalcSurrogate);
                                length -= i12 - i13;
                            }
                            i10 = i13;
                        } else if (cCalcSurrogate < 127) {
                            if (cCalcSurrogate == 60 || cCalcSurrogate == 38 || (cCalcSurrogate == 62 && (i13 <= 1 || cArr[i10 - 1] == ']'))) {
                                writeAsEntity(cCalcSurrogate);
                                length -= i12 - i13;
                            } else {
                                byte[] bArr4 = this.mOutputBuffer;
                                int i17 = this.mOutputPtr;
                                this.mOutputPtr = i17 + 1;
                                bArr4[i17] = (byte) cCalcSurrogate;
                                i10 = i13;
                            }
                        } else if (cCalcSurrogate > 159 && cCalcSurrogate <= 255) {
                            byte[] bArr5 = this.mOutputBuffer;
                            int i18 = this.mOutputPtr;
                            this.mOutputPtr = i18 + 1;
                            bArr5[i18] = (byte) cCalcSurrogate;
                            i10 = i13;
                        } else if (cCalcSurrogate < 55296 || cCalcSurrogate > 57343) {
                            writeAsEntity(cCalcSurrogate);
                            length -= i12 - i13;
                        } else {
                            this.mSurrogate = cCalcSurrogate;
                            if (i13 != i12) {
                                cCalcSurrogate = calcSurrogate(cArr[i13]);
                                i13 = i10 + 2;
                                writeAsEntity(cCalcSurrogate);
                                length -= i12 - i13;
                            }
                        }
                        i10 = i13;
                    }
                    i11 -= length;
                }
            }
        }
    }
}
