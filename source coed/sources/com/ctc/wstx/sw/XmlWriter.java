package com.ctc.wstx.sw;

import com.ctc.wstx.api.InvalidCharHandler;
import com.ctc.wstx.api.WriterConfig;
import com.ctc.wstx.cfg.ErrorConsts;
import com.ctc.wstx.exc.WstxIOException;
import com.ctc.wstx.io.WstxInputData;
import java.io.IOException;
import java.io.OutputStream;
import java.io.Writer;
import java.text.MessageFormat;
import javax.xml.stream.XMLStreamException;
import org.codehaus.stax2.io.EscapingWriterFactory;
import org.codehaus.stax2.ri.typed.AsciiValueEncoder;
import org.codehaus.stax2.validation.XMLValidator;

/* JADX INFO: loaded from: classes.dex */
public abstract class XmlWriter {
    protected static final char DEFAULT_QUOTE_CHAR = '\"';
    protected static final int SURR1_FIRST = 55296;
    protected static final int SURR1_LAST = 56319;
    protected static final int SURR2_FIRST = 56320;
    protected static final int SURR2_LAST = 57343;
    final boolean mAddSpaceAfterEmptyElem;
    protected Writer mAttrValueWriter;
    protected final boolean mAutoCloseOutput;
    protected final boolean mCheckContent;
    protected final boolean mCheckNames;
    protected final boolean mCheckStructure;
    protected final WriterConfig mConfig;
    protected final String mEncoding;
    final boolean mEscapeCR;
    protected final boolean mFixContent;
    protected final boolean mNsAware;
    protected Writer mTextWriter;
    final boolean mUseDoubleQuotesInXmlDecl;
    protected boolean mXml11 = false;
    protected XmlWriterWrapper mRawWrapper = null;
    protected XmlWriterWrapper mTextWrapper = null;
    protected int mLocPastChars = 0;
    protected int mLocRowNr = 1;
    protected int mLocRowStartOffset = 0;

    public XmlWriter(WriterConfig writerConfig, String str, boolean z10) throws IOException {
        this.mConfig = writerConfig;
        this.mEncoding = str;
        this.mAutoCloseOutput = z10;
        int configFlags = writerConfig.getConfigFlags();
        this.mNsAware = (configFlags & 1) != 0;
        this.mCheckStructure = (configFlags & 256) != 0;
        this.mCheckContent = (configFlags & 512) != 0;
        this.mCheckNames = (configFlags & 1024) != 0;
        this.mFixContent = (configFlags & 4096) != 0;
        this.mEscapeCR = (configFlags & 32) != 0;
        this.mAddSpaceAfterEmptyElem = (configFlags & 64) != 0;
        this.mUseDoubleQuotesInXmlDecl = (configFlags & 16384) != 0;
        EscapingWriterFactory textEscaperFactory = writerConfig.getTextEscaperFactory();
        if (textEscaperFactory == null) {
            this.mTextWriter = null;
        } else {
            this.mTextWriter = textEscaperFactory.createEscapingWriterFor(wrapAsRawWriter(), (str == null || str.length() == 0) ? "UTF-8" : str);
        }
        EscapingWriterFactory attrValueEscaperFactory = writerConfig.getAttrValueEscaperFactory();
        if (attrValueEscaperFactory == null) {
            this.mAttrValueWriter = null;
        } else {
            this.mAttrValueWriter = attrValueEscaperFactory.createEscapingWriterFor(wrapAsRawWriter(), (str == null || str.length() == 0) ? "UTF-8" : str);
        }
    }

    public abstract void close(boolean z10) throws IOException;

    public void enableXml11() {
        this.mXml11 = true;
    }

    public abstract void flush() throws IOException;

    public int getAbsOffset() {
        return getOutputPtr() + this.mLocPastChars;
    }

    public int getColumn() {
        return (getOutputPtr() - this.mLocRowStartOffset) + 1;
    }

    public abstract int getOutputPtr();

    public abstract OutputStream getOutputStream();

    public int getRow() {
        return this.mLocRowNr;
    }

    public abstract Writer getWriter();

    public char handleInvalidChar(int i10) throws IOException {
        flush();
        InvalidCharHandler invalidCharHandler = this.mConfig.getInvalidCharHandler();
        if (invalidCharHandler == null) {
            invalidCharHandler = InvalidCharHandler.FailingHandler.getInstance();
        }
        return invalidCharHandler.convertInvalidChar(i10);
    }

    public void reportNwfContent(String str) throws XMLStreamException {
        throwOutputError(str);
    }

    public void reportNwfName(String str) throws XMLStreamException {
        throwOutputError(str);
    }

    public void throwOutputError(String str) throws XMLStreamException {
        try {
            flush();
            throw new XMLStreamException(str);
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    public void throwOutputError(String str, Object obj) throws XMLStreamException {
        throwOutputError(MessageFormat.format(str, obj));
    }

    public final void verifyNameValidity(String str, boolean z10) throws XMLStreamException {
        if (str == null || str.length() == 0) {
            reportNwfName(ErrorConsts.WERR_NAME_EMPTY);
        }
        int iFindIllegalNameChar = WstxInputData.findIllegalNameChar(str, z10, this.mXml11);
        if (iFindIllegalNameChar >= 0) {
            reportNwfName(iFindIllegalNameChar == 0 ? MessageFormat.format(ErrorConsts.WERR_NAME_ILLEGAL_FIRST_CHAR, WstxInputData.getCharDesc(str.charAt(0)), str) : MessageFormat.format(ErrorConsts.WERR_NAME_ILLEGAL_CHAR, WstxInputData.getCharDesc(str.charAt(iFindIllegalNameChar)), str, Integer.valueOf(iFindIllegalNameChar)));
        }
    }

    public final Writer wrapAsRawWriter() {
        if (this.mRawWrapper == null) {
            this.mRawWrapper = XmlWriterWrapper.wrapWriteRaw(this);
        }
        return this.mRawWrapper;
    }

    public final Writer wrapAsTextWriter() {
        if (this.mTextWrapper == null) {
            this.mTextWrapper = XmlWriterWrapper.wrapWriteCharacters(this);
        }
        return this.mTextWrapper;
    }

    public abstract void writeAttribute(String str, String str2) throws XMLStreamException, IOException;

    public abstract void writeAttribute(String str, String str2, String str3) throws XMLStreamException, IOException;

    public abstract void writeAttribute(String str, String str2, char[] cArr, int i10, int i11) throws XMLStreamException, IOException;

    public abstract void writeAttribute(String str, char[] cArr, int i10, int i11) throws XMLStreamException, IOException;

    public abstract int writeCData(String str) throws XMLStreamException, IOException;

    public abstract int writeCData(char[] cArr, int i10, int i11) throws XMLStreamException, IOException;

    public abstract void writeCDataEnd() throws IOException;

    public abstract void writeCDataStart() throws IOException;

    public abstract void writeCharacters(String str) throws IOException;

    public abstract void writeCharacters(char[] cArr, int i10, int i11) throws IOException;

    public abstract int writeComment(String str) throws XMLStreamException, IOException;

    public abstract void writeCommentEnd() throws IOException;

    public abstract void writeCommentStart() throws IOException;

    public abstract void writeDTD(String str) throws XMLStreamException, IOException;

    public abstract void writeDTD(String str, String str2, String str3, String str4) throws XMLStreamException, IOException;

    public abstract void writeEndTag(String str) throws IOException;

    public abstract void writeEndTag(String str, String str2) throws IOException;

    public abstract void writeEntityReference(String str) throws XMLStreamException, IOException;

    public abstract int writePI(String str, String str2) throws XMLStreamException, IOException;

    public abstract void writePIEnd() throws IOException;

    public abstract void writePIStart(String str, boolean z10) throws IOException;

    public void writeRaw(String str) throws IOException {
        writeRaw(str, 0, str.length());
    }

    public abstract void writeRaw(String str, int i10, int i11) throws IOException;

    public abstract void writeRaw(char[] cArr, int i10, int i11) throws IOException;

    public abstract void writeRawAscii(char[] cArr, int i10, int i11) throws IOException;

    public abstract void writeStartTagEmptyEnd() throws IOException;

    public abstract void writeStartTagEnd() throws IOException;

    public abstract void writeStartTagStart(String str) throws XMLStreamException, IOException;

    public abstract void writeStartTagStart(String str, String str2) throws XMLStreamException, IOException;

    public abstract void writeTypedAttribute(String str, String str2, String str3, AsciiValueEncoder asciiValueEncoder, XMLValidator xMLValidator, char[] cArr) throws XMLStreamException, IOException;

    public abstract void writeTypedAttribute(String str, String str2, AsciiValueEncoder asciiValueEncoder) throws XMLStreamException, IOException;

    public abstract void writeTypedAttribute(String str, AsciiValueEncoder asciiValueEncoder) throws XMLStreamException, IOException;

    public abstract void writeTypedElement(AsciiValueEncoder asciiValueEncoder) throws IOException;

    public abstract void writeTypedElement(AsciiValueEncoder asciiValueEncoder, XMLValidator xMLValidator, char[] cArr) throws XMLStreamException, IOException;

    public abstract void writeXmlDeclaration(String str, String str2, String str3) throws IOException;
}
