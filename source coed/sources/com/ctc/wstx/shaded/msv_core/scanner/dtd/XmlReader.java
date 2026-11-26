package com.ctc.wstx.shaded.msv_core.scanner.dtd;

import com.applovin.shadow.okio.Utf8;
import com.ctc.wstx.api.InvalidCharHandler;
import com.ctc.wstx.cfg.XmlConsts;
import com.ctc.wstx.io.CharsetNames;
import java.io.ByteArrayInputStream;
import java.io.CharConversionException;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.PushbackInputStream;
import java.io.Reader;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
final class XmlReader extends Reader {
    private static final int MAXPUSHBACK = 512;
    private static final HashMap<String, String> charsets;
    private String assignedEncoding;
    private boolean closed;
    private Reader in;

    public static final class AsciiReader extends BaseReader {
        public AsciiReader(InputStream inputStream) {
            super(inputStream);
        }

        @Override // java.io.Reader
        public int read(char[] cArr, int i10, int i11) throws IOException {
            if (this.instream == null) {
                return -1;
            }
            int i12 = 0;
            while (i12 < i11) {
                if (this.start >= this.finish) {
                    this.start = 0;
                    InputStream inputStream = this.instream;
                    byte[] bArr = this.buffer;
                    int i13 = inputStream.read(bArr, 0, bArr.length);
                    this.finish = i13;
                    if (i13 <= 0) {
                        if (i13 > 0) {
                            break;
                        }
                        close();
                        break;
                    }
                }
                byte[] bArr2 = this.buffer;
                int i14 = this.start;
                this.start = i14 + 1;
                byte b10 = bArr2[i14];
                if ((b10 & 128) != 0) {
                    throw new CharConversionException("Illegal ASCII character, 0x" + Integer.toHexString(b10 & 255));
                }
                cArr[i10 + i12] = (char) b10;
                i12++;
            }
            if (i12 != 0 || this.finish > 0) {
                return i12;
            }
            return -1;
        }
    }

    public static abstract class BaseReader extends Reader {
        protected byte[] buffer;
        protected int finish;
        protected InputStream instream;
        protected int start;

        public BaseReader(InputStream inputStream) {
            super(inputStream);
            this.instream = inputStream;
            this.buffer = new byte[8192];
        }

        @Override // java.io.Reader, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            InputStream inputStream = this.instream;
            if (inputStream != null) {
                inputStream.close();
                this.finish = 0;
                this.start = 0;
                this.buffer = null;
                this.instream = null;
            }
        }

        @Override // java.io.Reader
        public boolean ready() throws IOException {
            InputStream inputStream = this.instream;
            return inputStream == null || this.finish - this.start > 0 || inputStream.available() != 0;
        }
    }

    public static final class Iso8859_1Reader extends BaseReader {
        public Iso8859_1Reader(InputStream inputStream) {
            super(inputStream);
        }

        @Override // java.io.Reader
        public int read(char[] cArr, int i10, int i11) throws IOException {
            if (this.instream == null) {
                return -1;
            }
            int i12 = 0;
            while (i12 < i11) {
                if (this.start >= this.finish) {
                    this.start = 0;
                    InputStream inputStream = this.instream;
                    byte[] bArr = this.buffer;
                    int i13 = inputStream.read(bArr, 0, bArr.length);
                    this.finish = i13;
                    if (i13 <= 0) {
                        if (i13 > 0) {
                            break;
                        }
                        close();
                        break;
                    }
                }
                byte[] bArr2 = this.buffer;
                int i14 = this.start;
                this.start = i14 + 1;
                cArr[i10 + i12] = (char) (bArr2[i14] & 255);
                i12++;
            }
            if (i12 != 0 || this.finish > 0) {
                return i12;
            }
            return -1;
        }
    }

    public static final class Utf8Reader extends BaseReader {
        private char nextChar;

        public Utf8Reader(InputStream inputStream) {
            super(inputStream);
        }

        /* JADX WARN: Code duplicated, block: B:103:0x0159 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:58:0x0127  */
        /* JADX WARN: Code duplicated, block: B:64:0x0142  */
        /* JADX WARN: Code duplicated, block: B:66:0x014b A[LOOP:1: B:62:0x013c->B:66:0x014b, LOOP_END] */
        /* JADX WARN: Code duplicated, block: B:71:0x0164 A[ADDED_TO_REGION] */
        /* JADX WARN: Code duplicated, block: B:91:0x0139 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:92:0x012e A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:93:0x010a A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:94:0x014e A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:95:0x016f A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
        @Override // java.io.Reader
        public int read(char[] cArr, int i10, int i11) throws IOException {
            int i12;
            int i13;
            int i14;
            int i15;
            byte b10;
            int i16;
            int i17;
            int i18;
            int i19;
            int i20;
            char c10;
            if (i11 <= 0) {
                return 0;
            }
            char c11 = this.nextChar;
            if (c11 != 0) {
                cArr[i10] = c11;
                this.nextChar = (char) 0;
                i12 = 1;
            } else {
                i12 = 0;
            }
            int i21 = 0;
            while (i12 < i11) {
                if (this.finish <= this.start) {
                    InputStream inputStream = this.instream;
                    if (inputStream != null) {
                        this.start = 0;
                        byte[] bArr = this.buffer;
                        int i22 = inputStream.read(bArr, 0, bArr.length);
                        this.finish = i22;
                        if (i22 <= 0) {
                            close();
                        }
                    }
                    i21 = -1;
                    break;
                }
                byte[] bArr2 = this.buffer;
                int i23 = this.start;
                byte b11 = bArr2[i23];
                int i24 = b11 & 255;
                if ((b11 & 128) != 0) {
                    if ((b11 & 224) != 192) {
                        if ((b11 & 240) == 224) {
                            int i25 = i23 + 2;
                            try {
                                i15 = ((b11 & 15) << 12) + ((bArr2[i23 + 1] & Utf8.REPLACEMENT_BYTE) << 6);
                                i13 = i23 + 3;
                                b10 = bArr2[i25];
                                i14 = i15 + (b10 & Utf8.REPLACEMENT_BYTE);
                                i21 = i14;
                            } catch (ArrayIndexOutOfBoundsException unused) {
                                i13 = i25;
                                i21 = 0;
                            }
                            i16 = this.finish;
                            if (i13 > i16) {
                                i18 = this.start + 1;
                                while (true) {
                                    this.start = i18;
                                    i19 = this.start;
                                    if (i19 < i13) {
                                        i20 = i12 + 1;
                                        cArr[i10 + i12] = (char) i21;
                                        c10 = this.nextChar;
                                        if (c10 == 0) {
                                        }
                                        i12 = i20;
                                        break;
                                        break;
                                    }
                                    if ((this.buffer[i19] & 192) == 128) {
                                        close();
                                        throw new CharConversionException("Malformed UTF-8 char -- is an XML encoding declaration missing?");
                                    }
                                    i18 = i19 + 1;
                                }
                            } else {
                                byte[] bArr3 = this.buffer;
                                int i26 = this.start;
                                System.arraycopy(bArr3, i26, bArr3, 0, i16 - i26);
                                int i27 = this.finish - this.start;
                                this.finish = i27;
                                this.start = 0;
                                InputStream inputStream2 = this.instream;
                                byte[] bArr4 = this.buffer;
                                i17 = inputStream2.read(bArr4, i27, bArr4.length - i27);
                                if (i17 >= 0) {
                                    close();
                                    throw new CharConversionException("Partial UTF-8 char");
                                }
                                this.finish += i17;
                            }
                        } else {
                            if ((b11 & 248) != 240) {
                                throw new CharConversionException("Unconvertible UTF-8 character beginning with 0x" + Integer.toHexString(this.buffer[this.start] & 255));
                            }
                            int i28 = i23 + 3;
                            try {
                                int i29 = ((b11 & 7) << 18) + ((bArr2[i23 + 1] & Utf8.REPLACEMENT_BYTE) << 12) + ((bArr2[i23 + 2] & Utf8.REPLACEMENT_BYTE) << 6);
                                i13 = i23 + 4;
                                int i30 = i29 + (bArr2[i28] & Utf8.REPLACEMENT_BYTE);
                                if (i30 > 1114111) {
                                    throw new CharConversionException("UTF-8 encoding of character 0x00" + Integer.toHexString(i30) + " can't be converted to Unicode.");
                                }
                                int i31 = i30 - 65536;
                                this.nextChar = (char) ((i31 & 1023) + 56320);
                                i14 = InvalidCharHandler.FailingHandler.SURR1_FIRST + (i31 >> 10);
                                i21 = i14;
                                i16 = this.finish;
                                if (i13 > i16) {
                                    i18 = this.start + 1;
                                    while (true) {
                                        this.start = i18;
                                        i19 = this.start;
                                        if (i19 < i13) {
                                            i20 = i12 + 1;
                                            cArr[i10 + i12] = (char) i21;
                                            c10 = this.nextChar;
                                            if (c10 == 0) {
                                            }
                                            i12 = i20;
                                            break;
                                            break;
                                        }
                                        if ((this.buffer[i19] & 192) == 128) {
                                            close();
                                            throw new CharConversionException("Malformed UTF-8 char -- is an XML encoding declaration missing?");
                                        }
                                        i18 = i19 + 1;
                                    }
                                } else {
                                    byte[] bArr5 = this.buffer;
                                    int i210 = this.start;
                                    System.arraycopy(bArr5, i210, bArr5, 0, i16 - i210);
                                    int i211 = this.finish - this.start;
                                    this.finish = i211;
                                    this.start = 0;
                                    InputStream inputStream3 = this.instream;
                                    byte[] bArr6 = this.buffer;
                                    i17 = inputStream3.read(bArr6, i211, bArr6.length - i211);
                                    if (i17 >= 0) {
                                        close();
                                        throw new CharConversionException("Partial UTF-8 char");
                                    }
                                    this.finish += i17;
                                }
                            } catch (ArrayIndexOutOfBoundsException unused2) {
                                i13 = i28;
                                i21 = 0;
                            }
                        }
                        i21 = 0;
                        i16 = this.finish;
                        if (i13 > i16) {
                            i18 = this.start + 1;
                            while (true) {
                                this.start = i18;
                                i19 = this.start;
                                if (i19 < i13) {
                                    i20 = i12 + 1;
                                    cArr[i10 + i12] = (char) i21;
                                    c10 = this.nextChar;
                                    if (c10 == 0) {
                                    }
                                    i12 = i20;
                                    break;
                                    break;
                                }
                                if ((this.buffer[i19] & 192) == 128) {
                                    close();
                                    throw new CharConversionException("Malformed UTF-8 char -- is an XML encoding declaration missing?");
                                }
                                i18 = i19 + 1;
                            }
                        } else {
                            byte[] bArr7 = this.buffer;
                            int i212 = this.start;
                            System.arraycopy(bArr7, i212, bArr7, 0, i16 - i212);
                            int i213 = this.finish - this.start;
                            this.finish = i213;
                            this.start = 0;
                            InputStream inputStream4 = this.instream;
                            byte[] bArr8 = this.buffer;
                            i17 = inputStream4.read(bArr8, i213, bArr8.length - i213);
                            if (i17 >= 0) {
                                close();
                                throw new CharConversionException("Partial UTF-8 char");
                            }
                            this.finish += i17;
                        }
                    } else {
                        int i32 = i23 + 1;
                        i15 = (b11 & 31) << 6;
                        i13 = i23 + 2;
                        try {
                            b10 = bArr2[i32];
                            i14 = i15 + (b10 & Utf8.REPLACEMENT_BYTE);
                            i21 = i14;
                        } catch (ArrayIndexOutOfBoundsException unused3) {
                            i21 = 0;
                        }
                        i16 = this.finish;
                        if (i13 > i16) {
                            i18 = this.start + 1;
                            while (true) {
                                this.start = i18;
                                i19 = this.start;
                                if (i19 < i13) {
                                    i20 = i12 + 1;
                                    cArr[i10 + i12] = (char) i21;
                                    c10 = this.nextChar;
                                    if (c10 == 0 && i20 < i11) {
                                        i12 += 2;
                                        cArr[i20 + i10] = c10;
                                        this.nextChar = (char) 0;
                                        break;
                                    }
                                    i12 = i20;
                                    break;
                                }
                                if ((this.buffer[i19] & 192) == 128) {
                                    close();
                                    throw new CharConversionException("Malformed UTF-8 char -- is an XML encoding declaration missing?");
                                }
                                i18 = i19 + 1;
                            }
                        } else {
                            byte[] bArr9 = this.buffer;
                            int i214 = this.start;
                            System.arraycopy(bArr9, i214, bArr9, 0, i16 - i214);
                            int i215 = this.finish - this.start;
                            this.finish = i215;
                            this.start = 0;
                            InputStream inputStream5 = this.instream;
                            byte[] bArr10 = this.buffer;
                            i17 = inputStream5.read(bArr10, i215, bArr10.length - i215);
                            if (i17 >= 0) {
                                close();
                                throw new CharConversionException("Partial UTF-8 char");
                            }
                            this.finish += i17;
                        }
                    }
                } else {
                    this.start = i23 + 1;
                    cArr[i12 + i10] = (char) i24;
                    i12++;
                    i21 = i24;
                }
            }
            if (i12 > 0) {
                return i12;
            }
            return i21 == -1 ? -1 : 0;
        }
    }

    static {
        HashMap<String, String> map = new HashMap<>(32);
        charsets = map;
        map.put(CharsetNames.CS_UTF16, "Unicode");
        map.put("ISO-10646-UCS-2", "Unicode");
        map.put("EBCDIC-CP-US", "cp037");
        map.put("EBCDIC-CP-CA", "cp037");
        map.put("EBCDIC-CP-NL", "cp037");
        map.put("EBCDIC-CP-WT", "cp037");
        map.put("EBCDIC-CP-DK", "cp277");
        map.put("EBCDIC-CP-NO", "cp277");
        map.put("EBCDIC-CP-FI", "cp278");
        map.put("EBCDIC-CP-SE", "cp278");
        map.put("EBCDIC-CP-IT", "cp280");
        map.put("EBCDIC-CP-ES", "cp284");
        map.put("EBCDIC-CP-GB", "cp285");
        map.put("EBCDIC-CP-FR", "cp297");
        map.put("EBCDIC-CP-AR1", "cp420");
        map.put("EBCDIC-CP-HE", "cp424");
        map.put("EBCDIC-CP-BE", "cp500");
        map.put("EBCDIC-CP-CH", "cp500");
        map.put("EBCDIC-CP-ROECE", "cp870");
        map.put("EBCDIC-CP-YU", "cp870");
        map.put("EBCDIC-CP-IS", "cp871");
        map.put("EBCDIC-CP-AR2", "cp918");
    }

    private XmlReader(InputStream inputStream) throws IOException {
        super(inputStream);
        PushbackInputStream pushbackInputStream = inputStream instanceof PushbackInputStream ? (PushbackInputStream) inputStream : new PushbackInputStream(inputStream, 512);
        byte[] bArr = new byte[4];
        int i10 = pushbackInputStream.read(bArr);
        if (i10 > 0) {
            pushbackInputStream.unread(bArr, 0, i10);
        }
        if (i10 == 4) {
            int i11 = bArr[0] & 255;
            if (i11 != 0) {
                if (i11 == 60) {
                    int i12 = bArr[1] & 255;
                    if (i12 != 0) {
                        if (i12 == 63 && bArr[2] == 120 && bArr[3] == 109) {
                            useEncodingDecl(pushbackInputStream, "UTF8");
                            return;
                        }
                    } else if (bArr[2] == 63 && bArr[3] == 0) {
                        setEncoding(pushbackInputStream, "UnicodeLittle");
                        return;
                    }
                } else if (i11 != 76) {
                    if (i11 != 254) {
                        if (i11 == 255 && (bArr[1] & 255) == 254) {
                            setEncoding(pushbackInputStream, CharsetNames.CS_UTF16);
                            return;
                        }
                    } else if ((bArr[1] & 255) == 255) {
                        setEncoding(pushbackInputStream, CharsetNames.CS_UTF16);
                        return;
                    }
                } else if (bArr[1] == 111 && (bArr[2] & 255) == 167 && (bArr[3] & 255) == 148) {
                    useEncodingDecl(pushbackInputStream, "CP037");
                    return;
                }
            } else if (bArr[1] == 60 && bArr[2] == 0 && bArr[3] == 63) {
                setEncoding(pushbackInputStream, "UnicodeBig");
                return;
            }
        }
        setEncoding(pushbackInputStream, "UTF-8");
    }

    public static Reader createReader(InputStream inputStream) throws IOException {
        return new XmlReader(inputStream);
    }

    public static Reader createReader(InputStream inputStream, String str) throws IOException {
        if (str == null) {
            return new XmlReader(inputStream);
        }
        if ("UTF-8".equalsIgnoreCase(str) || "UTF8".equalsIgnoreCase(str)) {
            return new Utf8Reader(inputStream);
        }
        if (CharsetNames.CS_US_ASCII.equalsIgnoreCase(str) || "ASCII".equalsIgnoreCase(str)) {
            return new AsciiReader(inputStream);
        }
        return CharsetNames.CS_ISO_LATIN1.equalsIgnoreCase(str) ? new Iso8859_1Reader(inputStream) : new InputStreamReader(inputStream, std2java(str));
    }

    private void setEncoding(InputStream inputStream, String str) throws IOException {
        this.assignedEncoding = str;
        this.in = createReader(inputStream, str);
    }

    private static String std2java(String str) {
        String str2 = charsets.get(str.toUpperCase());
        return str2 != null ? str2 : str;
    }

    /* JADX WARN: Code duplicated, block: B:75:0x00db  */
    private void useEncodingDecl(PushbackInputStream pushbackInputStream, String str) throws IOException {
        int i10;
        byte[] bArr = new byte[512];
        int i11 = pushbackInputStream.read(bArr, 0, 512);
        pushbackInputStream.unread(bArr, 0, i11);
        InputStreamReader inputStreamReader = new InputStreamReader(new ByteArrayInputStream(bArr, 4, i11), str);
        if (inputStreamReader.read() != 108) {
            setEncoding(pushbackInputStream, "UTF-8");
            return;
        }
        StringBuffer stringBuffer = new StringBuffer();
        boolean z10 = false;
        String string = null;
        boolean z11 = false;
        StringBuffer stringBuffer2 = null;
        char c10 = 0;
        for (int i12 = 0; i12 < 507 && (i10 = inputStreamReader.read()) != -1; i12++) {
            if (i10 != 32 && i10 != 9 && i10 != 10 && i10 != 13) {
                if (i12 == 0) {
                    break;
                }
                if (i10 == 63) {
                    z10 = true;
                } else if (z10) {
                    if (i10 == 62) {
                        break;
                    } else {
                        z10 = false;
                    }
                }
                if (string != null && z11) {
                    char c11 = (char) i10;
                    if (Character.isWhitespace(c11)) {
                        continue;
                    } else if (i10 != 34 && i10 != 39) {
                        stringBuffer.append(c11);
                    } else if (c10 == 0) {
                        stringBuffer.setLength(0);
                        c10 = c11;
                    } else if (i10 != c10) {
                        stringBuffer.append(c11);
                    } else {
                        if (XmlConsts.XML_DECL_KW_ENCODING.equals(string)) {
                            this.assignedEncoding = stringBuffer.toString();
                            for (int i13 = 0; i13 < this.assignedEncoding.length(); i13++) {
                                char cCharAt = this.assignedEncoding.charAt(i13);
                                if ((cCharAt < 'A' || cCharAt > 'Z') && ((cCharAt < 'a' || cCharAt > 'z') && (i13 == 0 || i13 <= 0 || !(cCharAt == '-' || ((cCharAt >= '0' && cCharAt <= '9') || cCharAt == '.' || cCharAt == '_'))))) {
                                    break;
                                }
                            }
                            setEncoding(pushbackInputStream, this.assignedEncoding);
                            return;
                        }
                        string = null;
                    }
                } else if (stringBuffer2 == null) {
                    char c12 = (char) i10;
                    if (!Character.isWhitespace(c12)) {
                        stringBuffer.setLength(0);
                        stringBuffer.append(c12);
                        stringBuffer2 = stringBuffer;
                        z11 = false;
                    }
                } else {
                    char c13 = (char) i10;
                    if (Character.isWhitespace(c13)) {
                        string = stringBuffer2.toString();
                    } else if (i10 == 61) {
                        if (string == null) {
                            string = stringBuffer2.toString();
                        }
                        z11 = true;
                        stringBuffer2 = null;
                        c10 = 0;
                    } else {
                        stringBuffer2.append(c13);
                    }
                }
            }
        }
        setEncoding(pushbackInputStream, "UTF-8");
    }

    @Override // java.io.Reader, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        if (this.closed) {
            return;
        }
        this.in.close();
        this.in = null;
        this.closed = true;
    }

    public String getEncoding() {
        return this.assignedEncoding;
    }

    @Override // java.io.Reader
    public void mark(int i10) throws IOException {
        Reader reader = this.in;
        if (reader != null) {
            reader.mark(i10);
        }
    }

    @Override // java.io.Reader
    public boolean markSupported() {
        Reader reader = this.in;
        if (reader == null) {
            return false;
        }
        return reader.markSupported();
    }

    @Override // java.io.Reader
    public int read() throws IOException {
        if (this.closed) {
            throw new IOException("closed");
        }
        int i10 = this.in.read();
        if (i10 == -1) {
            close();
        }
        return i10;
    }

    @Override // java.io.Reader
    public int read(char[] cArr, int i10, int i11) throws IOException {
        if (this.closed) {
            return -1;
        }
        int i12 = this.in.read(cArr, i10, i11);
        if (i12 == -1) {
            close();
        }
        return i12;
    }

    @Override // java.io.Reader
    public boolean ready() throws IOException {
        Reader reader = this.in;
        if (reader == null) {
            return false;
        }
        return reader.ready();
    }

    @Override // java.io.Reader
    public void reset() throws IOException {
        Reader reader = this.in;
        if (reader != null) {
            reader.reset();
        }
    }

    @Override // java.io.Reader
    public long skip(long j) throws IOException {
        Reader reader = this.in;
        if (reader == null) {
            return 0L;
        }
        return reader.skip(j);
    }
}
