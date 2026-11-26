package com.ctc.wstx.io;

import a0.g;
import androidx.appcompat.widget.z;
import com.applovin.shadow.okio.Utf8;
import com.ctc.wstx.api.InvalidCharHandler;
import com.ctc.wstx.api.ReaderConfig;
import java.io.CharConversionException;
import java.io.IOException;
import java.io.InputStream;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class UTF8Reader extends BaseReader {
    int mByteCount;
    int mCharCount;
    char mSurrogate;
    boolean mXml11;

    public UTF8Reader(ReaderConfig readerConfig, InputStream inputStream, byte[] bArr, int i10, int i11, boolean z10) {
        super(readerConfig, inputStream, bArr, i10, i11, z10);
        this.mXml11 = false;
        this.mSurrogate = (char) 0;
        this.mCharCount = 0;
        this.mByteCount = 0;
    }

    private boolean loadMore(int i10) throws IOException {
        int i11;
        this.mByteCount = (this.mByteBufferEnd - i10) + this.mByteCount;
        if (i10 <= 0) {
            int bytes = readBytes();
            if (bytes < 1) {
                if (bytes < 0) {
                    freeBuffers();
                    return false;
                }
                reportStrangeStream();
            }
        } else if (this.mBytePtr > 0 && canModifyBuffer()) {
            for (int i12 = 0; i12 < i10; i12++) {
                byte[] bArr = this.mByteBuffer;
                bArr[i12] = bArr[this.mBytePtr + i12];
            }
            this.mBytePtr = 0;
            this.mByteBufferEnd = i10;
        }
        byte b10 = this.mByteBuffer[this.mBytePtr];
        if (b10 >= 0) {
            return true;
        }
        if ((b10 & 224) == 192) {
            i11 = 2;
        } else if ((b10 & 240) == 224) {
            i11 = 3;
        } else if ((b10 & 248) == 240) {
            i11 = 4;
        } else {
            reportInvalidInitial(b10 & 255, 0);
            i11 = 1;
        }
        while (true) {
            int i13 = this.mBytePtr + i11;
            int i14 = this.mByteBufferEnd;
            if (i13 <= i14) {
                return true;
            }
            int bytesAt = readBytesAt(i14);
            if (bytesAt < 1) {
                if (bytesAt < 0) {
                    freeBuffers();
                    reportUnexpectedEOF(this.mByteBufferEnd, i11);
                }
                reportStrangeStream();
            }
        }
    }

    private void reportInvalid(int i10, int i11, String str) throws IOException {
        int i12 = (this.mByteCount + this.mBytePtr) - 1;
        throw new CharConversionException("Invalid UTF-8 character 0x" + Integer.toHexString(i10) + str + " at char #" + (this.mCharCount + i11) + ", byte #" + i12 + ")");
    }

    private void reportInvalidInitial(int i10, int i11) throws IOException {
        int i12 = (this.mByteCount + this.mBytePtr) - 1;
        int i13 = this.mCharCount + i11 + 1;
        StringBuilder sb2 = new StringBuilder("Invalid UTF-8 start byte 0x");
        sb2.append(Integer.toHexString(i10));
        sb2.append(" (at char #");
        sb2.append(i13);
        sb2.append(", byte #");
        throw new CharConversionException(g.c(sb2, i12, ")"));
    }

    private void reportInvalidOther(int i10, int i11) throws IOException {
        int i12 = (this.mByteCount + this.mBytePtr) - 1;
        int i13 = this.mCharCount + i11;
        StringBuilder sb2 = new StringBuilder("Invalid UTF-8 middle byte 0x");
        sb2.append(Integer.toHexString(i10));
        sb2.append(" (at char #");
        sb2.append(i13);
        sb2.append(", byte #");
        throw new CharConversionException(g.c(sb2, i12, ")"));
    }

    private void reportUnexpectedEOF(int i10, int i11) throws IOException {
        int i12 = this.mByteCount + i10;
        int i13 = this.mCharCount;
        StringBuilder sbF = z.f("Unexpected EOF in the middle of a multi-byte char: got ", i10, ", needed ", i11, ", at char #");
        sbF.append(i13);
        sbF.append(", byte #");
        sbF.append(i12);
        sbF.append(")");
        throw new CharConversionException(sbF.toString());
    }

    @Override // com.ctc.wstx.io.BaseReader, java.io.Reader, java.io.Closeable, java.lang.AutoCloseable
    public /* bridge */ /* synthetic */ void close() throws IOException {
        super.close();
    }

    @Override // com.ctc.wstx.io.BaseReader, java.io.Reader
    public /* bridge */ /* synthetic */ int read() throws IOException {
        return super.read();
    }

    /* JADX WARN: Code duplicated, block: B:106:0x0198  */
    /* JADX WARN: Code duplicated, block: B:112:0x01a6  */
    /* JADX WARN: Code duplicated, block: B:113:0x01a8  */
    /* JADX WARN: Code duplicated, block: B:115:0x01ac  */
    /* JADX WARN: Code duplicated, block: B:120:0x01c3  */
    /* JADX WARN: Code duplicated, block: B:129:0x00d5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:130:0x015a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:131:0x01c1 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:67:0x00d9  */
    /* JADX WARN: Code duplicated, block: B:69:0x00e3  */
    /* JADX WARN: Code duplicated, block: B:72:0x00f3  */
    /* JADX WARN: Code duplicated, block: B:74:0x00fb  */
    /* JADX WARN: Code duplicated, block: B:75:0x0105  */
    /* JADX WARN: Code duplicated, block: B:78:0x0112  */
    /* JADX WARN: Code duplicated, block: B:80:0x011a  */
    /* JADX WARN: Code duplicated, block: B:83:0x012b  */
    /* JADX WARN: Code duplicated, block: B:87:0x0160  */
    /* JADX WARN: Code duplicated, block: B:88:0x0162 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:89:0x0164  */
    /* JADX WARN: Code duplicated, block: B:91:0x0169  */
    /* JADX WARN: Code duplicated, block: B:92:0x0171  */
    /* JADX WARN: Code duplicated, block: B:94:0x0176  */
    /* JADX WARN: Code duplicated, block: B:95:0x017e  */
    /* JADX WARN: Instruction removed from duplicated block: B:83:0x012b, please report this as an issue */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.io.Reader
    public int read(char[] cArr, int i10, int i11) throws IOException {
        int i12;
        int i13;
        int i14;
        byte b10;
        int i15;
        int i16;
        int i17;
        byte b11;
        byte b12;
        int i18;
        int i19;
        if (i10 < 0 || i10 + i11 > cArr.length) {
            reportBounds(cArr, i10, i11);
        }
        byte[] bArr = this.mByteBuffer;
        if (bArr == null) {
            return -1;
        }
        int i20 = 1;
        if (i11 < 1) {
            return 0;
        }
        int i21 = i11 + i10;
        char c10 = this.mSurrogate;
        if (c10 != 0) {
            i12 = i10 + 1;
            cArr[i10] = c10;
            this.mSurrogate = (char) 0;
            if (this.mBytePtr >= this.mByteBufferEnd) {
                this.mCharCount++;
                return 1;
            }
        } else {
            int i22 = this.mByteBufferEnd;
            int i23 = this.mBytePtr;
            int i24 = i22 - i23;
            if (i24 < 4 && ((i24 < 1 || bArr[i23] < 0) && !loadMore(i24))) {
                return -1;
            }
            i12 = i10;
        }
        byte[] bArr2 = this.mByteBuffer;
        int i25 = this.mBytePtr;
        int i26 = this.mByteBufferEnd;
        loop0: while (i12 < i21) {
            int i27 = i25 + 1;
            int i28 = bArr2[i25];
            if (i28 >= 0) {
                if (i28 == 127 && this.mXml11) {
                    reportInvalidXml11(i28, (this.mByteCount + i27) - i20, (i12 - i10) + this.mCharCount);
                }
                int i29 = i12 + 1;
                cArr[i12] = (char) i28;
                int i30 = i21 - i29;
                int i31 = i26 - i27;
                if (i31 < i30) {
                    i30 = i31;
                }
                int i32 = i27 + i30;
                while (true) {
                    i25 = i27;
                    i12 = i29;
                    if (i25 >= i32) {
                        break loop0;
                    }
                    i27 = i25 + 1;
                    i28 = bArr2[i25] & 255;
                    if (i28 < 127) {
                        i29 = i12 + 1;
                        cArr[i12] = (char) i28;
                    } else if (i28 == 127) {
                        if (this.mXml11) {
                            reportInvalidXml11(i28, (this.mByteCount + i27) - i20, (i12 - i10) + this.mCharCount);
                        }
                        cArr[i12] = (char) i28;
                        i25 = i27;
                        i12++;
                        if (i27 >= i32) {
                            break;
                        }
                    }
                }
            }
            if (((i28 == true ? 1 : 0) & 224) == 192) {
                i28 = (i28 == true ? 1 : 0) & 31;
            } else {
                if (((i28 == true ? 1 : 0) & 240) == 224) {
                    i28 = (i28 == true ? 1 : 0) & 15;
                    i13 = 2;
                } else if (((i28 == true ? 1 : 0) & 248) == 240) {
                    i28 = (i28 == true ? 1 : 0) & 15;
                    i13 = 3;
                } else {
                    reportInvalidInitial((i28 == true ? 1 : 0) & SnappyFramed.STREAM_IDENTIFIER_FLAG, i12 - i10);
                }
                if (i26 - i27 < i13) {
                    i25 = i27 - 1;
                    break;
                }
                i14 = i27 + 1;
                b10 = bArr2[i27];
                if ((b10 & 192) != 128) {
                    reportInvalidOther(b10 & 255, i12 - i10);
                }
                i15 = (i28 << 6) | (b10 & Utf8.REPLACEMENT_BYTE);
                if (i13 > i20) {
                    i17 = i27 + 2;
                    b11 = bArr2[i14];
                    if ((b11 & 192) != 128) {
                        reportInvalidOther(b11 & 255, i12 - i10);
                    }
                    i15 = (i15 << 6) | (b11 & Utf8.REPLACEMENT_BYTE);
                    if (i13 > 2) {
                        i25 = i27 + 3;
                        b12 = bArr2[i17];
                        if ((b12 & 192) != 128) {
                            reportInvalidOther(b12 & 255, i12 - i10);
                        }
                        i18 = (i15 << 6) | (b12 & Utf8.REPLACEMENT_BYTE);
                        if (i18 > 1114111) {
                            reportInvalid(i18, i12 - i10, "(above " + Integer.toHexString(1114111) + ") ");
                        }
                        int i33 = i18 - 65536;
                        i19 = i12 + 1;
                        cArr[i12] = (char) ((i33 >> 10) + InvalidCharHandler.FailingHandler.SURR1_FIRST);
                        i15 = 56320 | (i33 & 1023);
                        if (i19 >= i21) {
                            this.mSurrogate = (char) i15;
                            i12 = i19;
                            break;
                        }
                        i12 = i19;
                    } else {
                        if (i15 >= 55296) {
                            if (i15 < 57344) {
                                reportInvalid(i15, i12 - i10, "(a surrogate character) ");
                            } else if (i15 >= 65534) {
                                reportInvalid(i15, i12 - i10, "");
                            }
                        } else if (!this.mXml11 && i15 == 8232) {
                            if (i12 > i10) {
                                int i34 = i12 - 1;
                                if (cArr[i34] == '\r') {
                                    cArr[i34] = '\n';
                                }
                            }
                            i25 = i17;
                            i15 = 10;
                        }
                        i25 = i17;
                    }
                    i16 = i12 + 1;
                    cArr[i12] = (char) i15;
                    if (i25 >= i26) {
                        i12 = i16;
                        break;
                    }
                    i12 = i16;
                    i20 = 1;
                } else {
                    if (this.mXml11 && i15 <= 159) {
                        if (i15 == 133) {
                            i25 = i14;
                            i15 = 10;
                            i16 = i12 + 1;
                            cArr[i12] = (char) i15;
                            if (i25 >= i26) {
                                i12 = i16;
                                break;
                            }
                            i12 = i16;
                            i20 = 1;
                        } else if (i15 >= 127) {
                            reportInvalidXml11(i15, (this.mByteCount + i14) - 1, (i12 - i10) + this.mCharCount);
                        }
                    }
                    i25 = i14;
                    i16 = i12 + 1;
                    cArr[i12] = (char) i15;
                    if (i25 >= i26) {
                        i12 = i16;
                        break;
                    }
                    i12 = i16;
                    i20 = 1;
                }
            }
            i13 = 1;
            if (i26 - i27 < i13) {
                i25 = i27 - 1;
                break;
            }
            i14 = i27 + 1;
            b10 = bArr2[i27];
            if ((b10 & 192) != 128) {
                reportInvalidOther(b10 & 255, i12 - i10);
            }
            i15 = (i28 << 6) | (b10 & Utf8.REPLACEMENT_BYTE);
            if (i13 > i20) {
                i17 = i27 + 2;
                b11 = bArr2[i14];
                if ((b11 & 192) != 128) {
                    reportInvalidOther(b11 & 255, i12 - i10);
                }
                i15 = (i15 << 6) | (b11 & Utf8.REPLACEMENT_BYTE);
                if (i13 > 2) {
                    i25 = i27 + 3;
                    b12 = bArr2[i17];
                    if ((b12 & 192) != 128) {
                        reportInvalidOther(b12 & 255, i12 - i10);
                    }
                    i18 = (i15 << 6) | (b12 & Utf8.REPLACEMENT_BYTE);
                    if (i18 > 1114111) {
                        reportInvalid(i18, i12 - i10, "(above " + Integer.toHexString(1114111) + ") ");
                    }
                    int i35 = i18 - 65536;
                    i19 = i12 + 1;
                    cArr[i12] = (char) ((i35 >> 10) + InvalidCharHandler.FailingHandler.SURR1_FIRST);
                    i15 = 56320 | (i35 & 1023);
                    if (i19 >= i21) {
                        this.mSurrogate = (char) i15;
                        i12 = i19;
                        break;
                    }
                    i12 = i19;
                } else {
                    if (i15 >= 55296) {
                        if (i15 < 57344) {
                            reportInvalid(i15, i12 - i10, "(a surrogate character) ");
                        } else if (i15 >= 65534) {
                            reportInvalid(i15, i12 - i10, "");
                        }
                    } else if (!this.mXml11) {
                    }
                    i25 = i17;
                }
                i16 = i12 + 1;
                cArr[i12] = (char) i15;
                if (i25 >= i26) {
                    i12 = i16;
                    break;
                }
                i12 = i16;
                i20 = 1;
            } else {
                if (this.mXml11) {
                    if (i15 == 133) {
                        i25 = i14;
                        i15 = 10;
                        i16 = i12 + 1;
                        cArr[i12] = (char) i15;
                        if (i25 >= i26) {
                            i12 = i16;
                            break;
                        }
                        i12 = i16;
                        i20 = 1;
                    } else if (i15 >= 127) {
                        reportInvalidXml11(i15, (this.mByteCount + i14) - 1, (i12 - i10) + this.mCharCount);
                    }
                }
                i25 = i14;
                i16 = i12 + 1;
                cArr[i12] = (char) i15;
                if (i25 >= i26) {
                    i12 = i16;
                    break;
                }
                i12 = i16;
                i20 = 1;
            }
        }
        this.mBytePtr = i25;
        int i36 = i12 - i10;
        this.mCharCount += i36;
        return i36;
    }

    @Override // com.ctc.wstx.io.BaseReader
    public void setXmlCompliancy(int i10) {
        this.mXml11 = i10 == 272;
    }
}
