package com.ctc.wstx.shaded.msv_core.scanner.dtd;

import java.io.CharConversionException;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.Reader;
import java.io.UnsupportedEncodingException;
import java.net.URL;
import java.util.Locale;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;
import org.xml.sax.SAXParseException;

/* JADX INFO: loaded from: classes.dex */
public class InputEntity {
    private static final int BUFSIZ = 8193;
    private static final char[] newline = {'\n'};
    private char[] buf;
    private DTDEventListener errHandler;
    private int finish;
    private InputSource input;
    private boolean isClosed;
    private boolean isPE;
    private Locale locale;
    private String name;
    private InputEntity next;
    private Reader reader;
    private StringBuffer rememberedText;
    private int start;
    private int startRemember;
    private int lineNumber = 1;
    private boolean returnedFirstHalf = false;
    private boolean maybeInCRLF = false;

    private InputEntity() {
    }

    private void checkRecursion(InputEntity inputEntity) throws SAXException {
        if (inputEntity == null) {
            return;
        }
        while (true) {
            inputEntity = inputEntity.next;
            if (inputEntity == null) {
                return;
            }
            String str = inputEntity.name;
            if (str != null && str.equals(this.name)) {
                fatal("P-069", new Object[]{this.name});
            }
        }
    }

    private boolean checkSurrogatePair(int i10) throws SAXException {
        int i11 = i10 + 1;
        if (i11 >= this.finish) {
            return false;
        }
        char[] cArr = this.buf;
        char c10 = cArr[i10];
        char c11 = cArr[i11];
        if (c10 >= 55296 && c10 < 56320 && c11 >= 56320 && c11 <= 57343) {
            return true;
        }
        fatal("P-074", new Object[]{Integer.toHexString(c10 & 65535), Integer.toHexString(c11 & 65535)});
        return false;
    }

    private void fatal(String str, Object[] objArr) throws SAXException {
        SAXParseException sAXParseException = new SAXParseException(DTDParser.messages.getMessage(this.locale, str, objArr), null);
        close();
        this.errHandler.fatalError(sAXParseException);
        throw sAXParseException;
    }

    private void fillbuf() throws SAXException, IOException {
        int length;
        UnsupportedEncodingException e10;
        CharConversionException e11;
        int i10;
        if (this.reader == null || this.isClosed) {
            return;
        }
        if (this.startRemember != 0) {
            if (this.rememberedText == null) {
                this.rememberedText = new StringBuffer(this.buf.length);
            }
            StringBuffer stringBuffer = this.rememberedText;
            char[] cArr = this.buf;
            int i11 = this.startRemember;
            stringBuffer.append(cArr, i11, this.start - i11);
        }
        int i12 = this.finish;
        boolean z10 = i12 > 0 && this.start > 0;
        if (z10) {
            this.start--;
        }
        int i13 = this.start;
        int i14 = i12 - i13;
        char[] cArr2 = this.buf;
        System.arraycopy(cArr2, i13, cArr2, 0, i14);
        this.start = 0;
        this.finish = i14;
        try {
            char[] cArr3 = this.buf;
            length = cArr3.length - i14;
            try {
                i10 = this.reader.read(cArr3, i14, length);
            } catch (CharConversionException e12) {
                e11 = e12;
                fatal("P-076", new Object[]{e11.getMessage()});
                i10 = length;
            } catch (UnsupportedEncodingException e13) {
                e10 = e13;
                fatal("P-075", new Object[]{e10.getMessage()});
                i10 = length;
            }
        } catch (CharConversionException e14) {
            length = i14;
            e11 = e14;
        } catch (UnsupportedEncodingException e15) {
            length = i14;
            e10 = e15;
        }
        if (i10 >= 0) {
            this.finish += i10;
        } else {
            close();
        }
        if (z10) {
            this.start++;
        }
        if (this.startRemember != 0) {
            this.startRemember = 1;
        }
    }

    public static InputEntity getInputEntity(DTDEventListener dTDEventListener, Locale locale) {
        InputEntity inputEntity = new InputEntity();
        inputEntity.errHandler = dTDEventListener;
        inputEntity.locale = locale;
        return inputEntity;
    }

    private InputEntity getTopEntity() {
        InputEntity inputEntity = this;
        while (inputEntity != null && inputEntity.input == null) {
            inputEntity = inputEntity.next;
        }
        return inputEntity == null ? this : inputEntity;
    }

    public void close() {
        try {
            Reader reader = this.reader;
            if (reader != null && !this.isClosed) {
                reader.close();
            }
            this.isClosed = true;
        } catch (IOException unused) {
        }
    }

    public int getColumnNumber() {
        return -1;
    }

    public String getEncoding() {
        Reader reader = this.reader;
        if (reader == null) {
            return null;
        }
        if (reader instanceof XmlReader) {
            return ((XmlReader) reader).getEncoding();
        }
        if (reader instanceof InputStreamReader) {
            return ((InputStreamReader) reader).getEncoding();
        }
        return null;
    }

    public int getLineNumber() {
        InputEntity topEntity = getTopEntity();
        return topEntity == this ? this.lineNumber : topEntity.getLineNumber();
    }

    public String getName() {
        return this.name;
    }

    public char getNameChar() throws SAXException, IOException {
        if (this.finish <= this.start) {
            fillbuf();
        }
        int i10 = this.finish;
        int i11 = this.start;
        if (i10 <= i11) {
            return (char) 0;
        }
        char[] cArr = this.buf;
        this.start = i11 + 1;
        char c10 = cArr[i11];
        if (XmlChars.isNameChar(c10)) {
            return c10;
        }
        this.start--;
        return (char) 0;
    }

    public String getPublicId() {
        InputEntity topEntity = getTopEntity();
        return topEntity == this ? this.input.getPublicId() : topEntity.getPublicId();
    }

    public String getSystemId() {
        InputEntity topEntity = getTopEntity();
        return topEntity == this ? this.input.getSystemId() : topEntity.getSystemId();
    }

    public char getc() throws SAXException, IOException {
        if (this.finish <= this.start) {
            fillbuf();
        }
        int i10 = this.finish;
        int i11 = this.start;
        if (i10 > i11) {
            char[] cArr = this.buf;
            this.start = i11 + 1;
            char c10 = cArr[i11];
            if (this.returnedFirstHalf) {
                if (c10 >= 56320 && c10 <= 57343) {
                    this.returnedFirstHalf = false;
                    return c10;
                }
                fatal("P-070", new Object[]{Integer.toHexString(c10)});
            }
            if ((c10 < ' ' || c10 > 55295) && c10 != '\t' && (c10 < 57344 || c10 > 65533)) {
                if (c10 == '\r' && !isInternal()) {
                    this.maybeInCRLF = true;
                    if (getc() != '\n') {
                        ungetc();
                    }
                    this.maybeInCRLF = false;
                    this.lineNumber++;
                    return '\n';
                }
                if (c10 == '\n' || c10 == '\r') {
                    if (!isInternal() && !this.maybeInCRLF) {
                        this.lineNumber++;
                    }
                } else {
                    if (c10 >= 55296 && c10 < 56320) {
                        this.returnedFirstHalf = true;
                        return c10;
                    }
                    fatal("P-071", new Object[]{Integer.toHexString(c10)});
                }
            }
            return c10;
        }
        throw new EndOfInputException();
    }

    public boolean ignorableWhitespace(DTDEventListener dTDEventListener) throws SAXException, IOException {
        int i10 = this.start;
        boolean z10 = false;
        while (true) {
            int i11 = this.finish;
            int i12 = this.start;
            if (i11 <= i12) {
                if (z10) {
                    dTDEventListener.ignorableWhitespace(this.buf, i10, i12 - i10);
                }
                fillbuf();
                i10 = this.start;
            }
            int i13 = this.finish;
            int i14 = this.start;
            if (i13 <= i14) {
                break;
            }
            char[] cArr = this.buf;
            this.start = i14 + 1;
            char c10 = cArr[i14];
            if (c10 != '\t') {
                if (c10 != '\n') {
                    if (c10 == '\r') {
                        if (!isInternal()) {
                            this.lineNumber++;
                        }
                        dTDEventListener.ignorableWhitespace(this.buf, i10, (this.start - 1) - i10);
                        dTDEventListener.ignorableWhitespace(newline, 0, 1);
                        int i15 = this.start;
                        if (i15 < this.finish && this.buf[i15] == '\n') {
                            this.start = i15 + 1;
                        }
                        i10 = this.start;
                    } else if (c10 != ' ') {
                        ungetc();
                        if (!z10) {
                            break;
                        }
                        dTDEventListener.ignorableWhitespace(this.buf, i10, this.start - i10);
                        break;
                    }
                } else if (!isInternal()) {
                    this.lineNumber++;
                }
            }
            z10 = true;
        }
        return z10;
    }

    public void init(InputSource inputSource, String str, InputEntity inputEntity, boolean z10) throws SAXException, IOException {
        this.input = inputSource;
        this.isPE = z10;
        Reader characterStream = inputSource.getCharacterStream();
        this.reader = characterStream;
        if (characterStream == null) {
            if (inputSource.getByteStream() == null) {
                this.reader = XmlReader.createReader(new URL(inputSource.getSystemId()).openStream());
            } else if (inputSource.getEncoding() != null) {
                this.reader = XmlReader.createReader(inputSource.getByteStream(), inputSource.getEncoding());
            } else {
                this.reader = XmlReader.createReader(inputSource.getByteStream());
            }
        }
        this.next = inputEntity;
        this.buf = new char[BUFSIZ];
        this.name = str;
        checkRecursion(inputEntity);
    }

    public void init(char[] cArr, String str, InputEntity inputEntity, boolean z10) throws SAXException {
        this.next = inputEntity;
        this.buf = cArr;
        this.finish = cArr.length;
        this.name = str;
        this.isPE = z10;
        checkRecursion(inputEntity);
    }

    public boolean isDocument() {
        return this.next == null;
    }

    public boolean isEOF() throws SAXException, IOException {
        if (this.start >= this.finish) {
            fillbuf();
            if (this.start >= this.finish) {
                return true;
            }
        }
        return false;
    }

    public boolean isInternal() {
        return this.reader == null;
    }

    public boolean isParameterEntity() {
        return this.isPE;
    }

    public boolean maybeWhitespace() throws SAXException, IOException {
        boolean z10 = false;
        boolean z11 = false;
        while (true) {
            if (this.finish <= this.start) {
                fillbuf();
            }
            int i10 = this.finish;
            int i11 = this.start;
            if (i10 <= i11) {
                return z10;
            }
            char[] cArr = this.buf;
            this.start = i11 + 1;
            char c10 = cArr[i11];
            if (c10 != ' ' && c10 != '\t' && c10 != '\n' && c10 != '\r') {
                this.start = i11;
                return z10;
            }
            z10 = true;
            if (c10 == '\n' || c10 == '\r') {
                if (!isInternal()) {
                    if (c10 != '\n' || !z11) {
                        this.lineNumber++;
                        z11 = false;
                    }
                    if (c10 == '\r') {
                        z11 = true;
                    }
                }
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:63:0x00c3  */
    public boolean parsedContent(DTDEventListener dTDEventListener) throws SAXException, IOException {
        int i10 = this.start;
        int i11 = i10;
        boolean z10 = false;
        while (true) {
            int i12 = this.finish;
            if (i10 >= i12) {
                if (i10 > i11) {
                    dTDEventListener.characters(this.buf, i11, i10 - i11);
                    this.start = i10;
                    z10 = true;
                }
                if (isEOF()) {
                    return z10;
                }
                int i13 = this.start;
                i11 = i13;
                i10 = i13 - 1;
            } else {
                char[] cArr = this.buf;
                char c10 = cArr[i10];
                if ((c10 <= ']' || c10 > 55295) && ((c10 >= '&' || c10 < ' ') && ((c10 <= '<' || c10 >= ']') && ((c10 <= '&' || c10 >= '<') && c10 != '\t' && (c10 < 57344 || c10 > 65533))))) {
                    if (c10 != '<' && c10 != '&') {
                        if (c10 != '\n') {
                            if (c10 != '\r') {
                                if (c10 != ']') {
                                    if (c10 >= 55296 && c10 <= 57343) {
                                        int i14 = i10 + 1;
                                        if (i14 < i12) {
                                            if (!checkSurrogatePair(i10)) {
                                                i10--;
                                                break;
                                            }
                                            i10 = i14;
                                        } else {
                                            if (i10 > i11) {
                                                dTDEventListener.characters(cArr, i11, i10 - i11);
                                                this.start = i14;
                                                z10 = true;
                                            }
                                            if (isEOF()) {
                                                fatal("P-081", new Object[]{Integer.toHexString(c10)});
                                            }
                                            i10 = this.start;
                                            i11 = i10;
                                        }
                                    } else {
                                        fatal("P-071", new Object[]{Integer.toHexString(c10)});
                                    }
                                } else {
                                    int i15 = i12 - i10;
                                    if (i15 == 1) {
                                        if (this.reader != null && !this.isClosed) {
                                            if (i10 == i11) {
                                                throw new InternalError("fillbuf");
                                            }
                                            int i16 = i10 - 1;
                                            if (i16 > i11) {
                                                dTDEventListener.characters(cArr, i11, i16 - i11);
                                                this.start = i16;
                                                z10 = true;
                                            }
                                            fillbuf();
                                            i10 = this.start;
                                            i11 = i10;
                                        }
                                    } else if (i15 != 2) {
                                        if (cArr[i10 + 1] == ']' && cArr[i10 + 2] == '>') {
                                            fatal("P-072", null);
                                        }
                                    } else if (cArr[i10 + 1] != ']') {
                                        continue;
                                    } else if (this.reader != null) {
                                        continue;
                                    }
                                }
                            } else if (!isInternal()) {
                                dTDEventListener.characters(this.buf, i11, i10 - i11);
                                dTDEventListener.characters(newline, 0, 1);
                                this.lineNumber++;
                                int i17 = i10 + 1;
                                if (this.finish > i17 && this.buf[i17] == '\n') {
                                    i10 = i17;
                                }
                                i11 = i10 + 1;
                                this.start = i11;
                                z10 = true;
                            }
                        } else if (!isInternal()) {
                            this.lineNumber++;
                        }
                    } else {
                        break;
                    }
                }
            }
            i10++;
        }
        if (i10 == i11) {
            return z10;
        }
        dTDEventListener.characters(this.buf, i11, i10 - i11);
        this.start = i10;
        return true;
    }

    public boolean peek(String str, char[] cArr) throws SAXException, IOException {
        int i10;
        int length = cArr != null ? cArr.length : str.length();
        int i11 = this.finish;
        int i12 = this.start;
        if (i11 <= i12 || i11 - i12 < length) {
            fillbuf();
        }
        if (this.finish <= this.start) {
            return false;
        }
        if (cArr == null) {
            i10 = 0;
            while (i10 < length) {
                int i13 = this.start;
                if (i13 + i10 >= this.finish) {
                    break;
                }
                if (this.buf[i13 + i10] != str.charAt(i10)) {
                    return false;
                }
                i10++;
            }
        } else {
            i10 = 0;
            while (i10 < length) {
                int i14 = this.start;
                if (i14 + i10 >= this.finish) {
                    break;
                }
                if (this.buf[i14 + i10] != cArr[i10]) {
                    return false;
                }
                i10++;
            }
        }
        if (i10 >= length) {
            this.start += length;
            return true;
        }
        if (this.reader == null || this.isClosed) {
            return false;
        }
        char[] cArr2 = this.buf;
        if (length > cArr2.length) {
            fatal("P-077", new Object[]{new Integer(cArr2.length)});
        }
        fillbuf();
        return peek(str, cArr);
    }

    public boolean peekc(char c10) throws SAXException, IOException {
        if (this.finish <= this.start) {
            fillbuf();
        }
        int i10 = this.finish;
        int i11 = this.start;
        if (i10 <= i11 || this.buf[i11] != c10) {
            return false;
        }
        this.start = i11 + 1;
        return true;
    }

    public InputEntity pop() throws IOException {
        close();
        return this.next;
    }

    public String rememberText() {
        String str;
        StringBuffer stringBuffer = this.rememberedText;
        if (stringBuffer != null) {
            char[] cArr = this.buf;
            int i10 = this.startRemember;
            stringBuffer.append(cArr, i10, this.start - i10);
            str = this.rememberedText.toString();
        } else {
            char[] cArr2 = this.buf;
            int i11 = this.startRemember;
            str = new String(cArr2, i11, this.start - i11);
        }
        this.startRemember = 0;
        this.rememberedText = null;
        return str;
    }

    public void startRemembering() {
        if (this.startRemember != 0) {
            throw new InternalError();
        }
        this.startRemember = this.start;
    }

    public void ungetc() {
        int i10 = this.start;
        if (i10 == 0) {
            throw new InternalError("ungetc");
        }
        int i11 = i10 - 1;
        this.start = i11;
        char c10 = this.buf[i11];
        if (c10 == '\n' || c10 == '\r') {
            if (isInternal()) {
                return;
            }
            this.lineNumber--;
        } else if (this.returnedFirstHalf) {
            this.returnedFirstHalf = false;
        }
    }

    public boolean unparsedContent(DTDEventListener dTDEventListener, boolean z10, String str) throws SAXException, IOException {
        boolean z11;
        if (!peek("![CDATA[", null)) {
            return false;
        }
        dTDEventListener.startCDATA();
        while (true) {
            int i10 = this.start;
            boolean z12 = z10;
            while (true) {
                if (i10 < this.finish) {
                    char c10 = this.buf[i10];
                    if (!XmlChars.isChar(c10)) {
                        if (c10 < 55296 || c10 > 57343) {
                            fatal("P-071", new Object[]{Integer.toHexString(this.buf[i10])});
                            z12 = false;
                        } else if (checkSurrogatePair(i10)) {
                            i10++;
                            z12 = false;
                            i10++;
                        } else {
                            i10--;
                            z12 = false;
                        }
                    }
                    if (c10 == '\n') {
                        if (!isInternal()) {
                            this.lineNumber++;
                        }
                    } else if (c10 != '\r') {
                        if (c10 == ']') {
                            int i11 = i10 + 2;
                            if (i11 < this.finish) {
                                char[] cArr = this.buf;
                                if (cArr[i10 + 1] == ']' && cArr[i11] == '>') {
                                    z11 = true;
                                    break;
                                }
                            }
                        } else if (c10 == ' ' || c10 == '\t') {
                        }
                        z12 = false;
                    } else if (!isInternal()) {
                        if (z12) {
                            if (str != null) {
                                this.errHandler.error(new SAXParseException(DTDParser.messages.getMessage(this.locale, str), null));
                            }
                            char[] cArr2 = this.buf;
                            int i12 = this.start;
                            dTDEventListener.ignorableWhitespace(cArr2, i12, i10 - i12);
                            dTDEventListener.ignorableWhitespace(newline, 0, 1);
                        } else {
                            char[] cArr3 = this.buf;
                            int i13 = this.start;
                            dTDEventListener.characters(cArr3, i13, i10 - i13);
                            dTDEventListener.characters(newline, 0, 1);
                        }
                        this.lineNumber++;
                        int i14 = i10 + 1;
                        if (this.finish > i14 && this.buf[i14] == '\n') {
                            i10 = i14;
                        }
                        this.start = i10 + 1;
                    }
                    i10++;
                }
                z11 = false;
                break;
            }
            if (z12) {
                if (str != null) {
                    this.errHandler.error(new SAXParseException(DTDParser.messages.getMessage(this.locale, str), null));
                }
                char[] cArr4 = this.buf;
                int i15 = this.start;
                dTDEventListener.ignorableWhitespace(cArr4, i15, i10 - i15);
            } else {
                char[] cArr5 = this.buf;
                int i16 = this.start;
                dTDEventListener.characters(cArr5, i16, i10 - i16);
            }
            if (z11) {
                this.start = i10 + 3;
                dTDEventListener.endCDATA();
                return true;
            }
            this.start = i10;
            if (isEOF()) {
                fatal("P-073", null);
            }
        }
    }
}
