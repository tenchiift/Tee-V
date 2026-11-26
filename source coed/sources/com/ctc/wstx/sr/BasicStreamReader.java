package com.ctc.wstx.sr;

import a9.b;
import androidx.mediarouter.media.x;
import com.ctc.wstx.api.InvalidCharHandler;
import com.ctc.wstx.api.ReaderConfig;
import com.ctc.wstx.api.WstxInputProperties;
import com.ctc.wstx.cfg.ErrorConsts;
import com.ctc.wstx.cfg.InputConfigFlags;
import com.ctc.wstx.cfg.ParsingErrorMsgs;
import com.ctc.wstx.cfg.XmlConsts;
import com.ctc.wstx.dtd.MinimalDTDReader;
import com.ctc.wstx.ent.EntityDecl;
import com.ctc.wstx.exc.WstxException;
import com.ctc.wstx.io.BranchingReaderSource;
import com.ctc.wstx.io.InputBootstrapper;
import com.ctc.wstx.io.WstxInputData;
import com.ctc.wstx.io.WstxInputSource;
import com.ctc.wstx.util.DefaultXmlSymbolTable;
import com.ctc.wstx.util.ExceptionUtil;
import com.ctc.wstx.util.TextBuffer;
import com.ctc.wstx.util.TextBuilder;
import com.huawei.hms.framework.common.NetworkUtil;
import java.io.IOException;
import java.io.Writer;
import java.text.MessageFormat;
import java.util.Map;
import java.util.NoSuchElementException;
import javax.xml.namespace.NamespaceContext;
import javax.xml.namespace.QName;
import javax.xml.stream.Location;
import javax.xml.stream.XMLStreamException;
import org.codehaus.stax2.AttributeInfo;
import org.codehaus.stax2.DTDInfo;
import org.codehaus.stax2.LocationInfo;
import org.codehaus.stax2.XMLStreamLocation2;
import org.codehaus.stax2.typed.TypedXMLStreamException;
import org.codehaus.stax2.validation.DTDValidationSchema;
import org.codehaus.stax2.validation.ValidationProblemHandler;
import org.codehaus.stax2.validation.XMLValidationSchema;
import org.codehaus.stax2.validation.XMLValidator;
import org.xml.sax.Attributes;
import org.xml.sax.ContentHandler;
import org.xml.sax.SAXException;
import org.xml.sax.ext.LexicalHandler;

/* JADX INFO: loaded from: classes.dex */
public abstract class BasicStreamReader extends StreamScanner implements StreamReaderImpl, DTDInfo, LocationInfo {
    static final int ALL_WS_NO = 2;
    static final int ALL_WS_UNKNOWN = 0;
    static final int ALL_WS_YES = 1;
    static final int DOC_STANDALONE_NO = 2;
    static final int DOC_STANDALONE_UNKNOWN = 0;
    static final int DOC_STANDALONE_YES = 1;
    private static final int INDENT_CHECK_MAX = 40;
    private static final int INDENT_CHECK_START = 16;
    protected static final int MASK_GET_ELEMENT_TEXT = 4688;
    protected static final int MASK_GET_TEXT = 6768;
    protected static final int MASK_GET_TEXT_WITH_WRITER = 6776;
    protected static final int MASK_GET_TEXT_XXX = 4208;
    static final int STATE_CLOSED = 4;
    static final int STATE_EPILOG = 2;
    static final int STATE_MULTIDOC_HACK = 3;
    static final int STATE_PROLOG = 0;
    static final int STATE_TREE = 1;
    static final int TOKEN_FULL_COALESCED = 4;
    static final int TOKEN_FULL_SINGLE = 3;
    static final int TOKEN_NOT_STARTED = 0;
    static final int TOKEN_PARTIAL_SINGLE = 2;
    static final int TOKEN_STARTED = 1;
    protected static final String sPrefixXml = DefaultXmlSymbolTable.getXmlSymbol();
    protected static final String sPrefixXmlns = DefaultXmlSymbolTable.getXmlnsSymbol();
    protected final AttributeCollector mAttrCollector;
    protected final boolean mCfgCoalesceText;
    protected final boolean mCfgLazyParsing;
    protected final boolean mCfgReportTextAsChars;
    protected int mCheckIndentation;
    protected final int mConfigFlags;
    protected int mCurrTextLength;
    protected int mCurrToken;
    protected int mDocStandalone;
    protected String mDtdPublicId;
    protected String mDtdSystemId;
    protected final InputElementStack mElementStack;
    protected Map<String, EntityDecl> mGeneralEntities;
    protected final ReaderCreator mOwner;
    protected int mParseState;
    protected XMLStreamException mPendingException;
    protected boolean mReturnNullForDefaultNamespace;
    protected String mRootLName;
    protected String mRootPrefix;
    protected int mSecondaryToken;
    protected final int mShortestTextSegment;
    protected boolean mStDoctypeFound;
    protected boolean mStEmptyElem;
    protected final int mStTextThreshold;
    protected final TextBuffer mTextBuffer;
    protected int mTokenState;
    protected boolean mValidateText;
    protected int mVldContent;
    protected int mWsStatus;

    public BasicStreamReader(InputBootstrapper inputBootstrapper, BranchingReaderSource branchingReaderSource, ReaderCreator readerCreator, ReaderConfig readerConfig, InputElementStack inputElementStack, boolean z10) throws XMLStreamException {
        super(branchingReaderSource, readerConfig, readerConfig.getEntityResolver());
        this.mDocStandalone = 0;
        this.mStDoctypeFound = false;
        this.mTokenState = 4;
        this.mStEmptyElem = false;
        this.mCurrToken = 7;
        this.mSecondaryToken = 7;
        this.mValidateText = false;
        this.mPendingException = null;
        this.mGeneralEntities = null;
        this.mVldContent = 4;
        this.mOwner = readerCreator;
        this.mTextBuffer = TextBuffer.createRecyclableBuffer(readerConfig);
        int configFlags = readerConfig.getConfigFlags();
        this.mConfigFlags = configFlags;
        boolean z11 = (configFlags & 2) != 0;
        this.mCfgCoalesceText = z11;
        this.mCfgReportTextAsChars = (configFlags & 512) == 0;
        this.mXml11 = readerConfig.isXml11();
        this.mCheckIndentation = this.mNormalizeLFs ? 16 : 0;
        this.mCfgLazyParsing = (z10 || (configFlags & InputConfigFlags.CFG_LAZY_PARSING) == 0) ? false : true;
        if (z11) {
            this.mStTextThreshold = 4;
            this.mShortestTextSegment = NetworkUtil.UNAVAILABLE;
        } else {
            this.mStTextThreshold = 2;
            if (!z10 || readerConfig.isCoalescingExplicitlyDisabled()) {
                this.mShortestTextSegment = readerConfig.getShortestReportedTextSegment();
            } else {
                this.mShortestTextSegment = NetworkUtil.UNAVAILABLE;
            }
        }
        this.mDocXmlVersion = inputBootstrapper.getDeclaredVersion();
        this.mDocInputEncoding = inputBootstrapper.getInputEncoding();
        this.mDocXmlEncoding = inputBootstrapper.getDeclaredEncoding();
        String standalone = inputBootstrapper.getStandalone();
        if (standalone == null) {
            this.mDocStandalone = 0;
        } else if (XmlConsts.XML_SA_YES.equals(standalone)) {
            this.mDocStandalone = 1;
        } else {
            this.mDocStandalone = 2;
        }
        this.mParseState = this.mConfig.inputParsingModeFragment() ? 1 : 0;
        this.mElementStack = inputElementStack;
        this.mAttrCollector = inputElementStack.getAttrCollector();
        branchingReaderSource.initInputLocation(this, this.mCurrDepth, 0);
        inputElementStack.connectReporter(this);
        this.mReturnNullForDefaultNamespace = this.mConfig.returnNullForDefaultNamespace();
    }

    private final char[] _checkAttributeLimit(TextBuilder textBuilder, char[] cArr, int i10, int i11, int i12) throws XMLStreamException {
        verifyLimit("Maximum attribute size", i12, i11 + 1);
        if (i10 < cArr.length) {
            ExceptionUtil.throwInternal(String.format("Expected either currAttrSize (%d) > maxAttrSize (%d) OR outPtr (%d) >= outBuf.length (%d)", Integer.valueOf(i11), Integer.valueOf(i12), Integer.valueOf(i10), Integer.valueOf(cArr.length)));
        }
        return textBuilder.bufferFull(1);
    }

    private final char[] _expandOutputForText(int i10, char[] cArr, int i11) {
        TextBuffer textBuffer = this.mTextBuffer;
        textBuffer.setCurrentLength(cArr.length);
        if (textBuffer.size() < i11) {
            return textBuffer.finishCurrentSegment();
        }
        this.mInputPtr = i10;
        return null;
    }

    private final int _outputLimit(char[] cArr, int i10, int i11) {
        return Math.min(cArr.length, Math.max(i11, i10 + i11));
    }

    private boolean checkCDataEnd(char[] cArr, int i10) throws XMLStreamException {
        int i11;
        char nextCharFromCurrent;
        int i12 = 0;
        while (true) {
            i11 = i12 + 1;
            int i13 = this.mInputPtr;
            if (i13 < this.mInputEnd) {
                char[] cArr2 = this.mInputBuffer;
                this.mInputPtr = i13 + 1;
                nextCharFromCurrent = cArr2[i13];
            } else {
                nextCharFromCurrent = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_CDATA);
            }
            if (nextCharFromCurrent != ']') {
                break;
            }
            i12 = i11;
        }
        boolean z10 = i11 >= 2 && nextCharFromCurrent == '>';
        if (z10) {
            i11 = i12 - 1;
        }
        while (i11 > 0) {
            i11--;
            int i14 = i10 + 1;
            cArr[i10] = ']';
            if (i14 >= cArr.length) {
                cArr = this.mTextBuffer.finishCurrentSegment();
                i10 = 0;
            } else {
                i10 = i14;
            }
        }
        this.mTextBuffer.setCurrentLength(i10);
        if (z10) {
            return true;
        }
        this.mInputPtr--;
        return false;
    }

    private int closeContentTree() throws XMLStreamException {
        this.mParseState = 2;
        if (nextFromProlog(false)) {
            this.mSecondaryToken = 0;
        }
        if (this.mSymbols.isDirty()) {
            this.mOwner.updateSymbolTable(this.mSymbols);
        }
        this.mTextBuffer.recycle(false);
        return this.mCurrToken;
    }

    public static InputElementStack createElementStack(ReaderConfig readerConfig) {
        return new InputElementStack(readerConfig, readerConfig.willSupportNamespaces());
    }

    private char[] getDTDInternalSubsetArray() {
        return this.mTextBuffer.contentsAsArray();
    }

    private int handleExtraRoot(char c10) throws XMLStreamException {
        if (!this.mConfig.inputParsingModeDocuments()) {
            throwParseError("Illegal to have multiple roots (start tag in epilog?).");
        }
        this.mInputPtr--;
        return handleMultiDocStart(1);
    }

    private final boolean handleNonNsAttrs(char c10) throws XMLStreamException {
        char nextCharFromCurrent;
        char nextCharFromCurrent2;
        AttributeCollector attributeCollector = this.mAttrCollector;
        while (true) {
            if (c10 <= ' ') {
                c10 = getNextInCurrAfterWS(ParsingErrorMsgs.SUFFIX_IN_ELEMENT, c10);
            } else if (c10 != '/' && c10 != '>') {
                throwUnexpectedChar(c10, " expected space, or '>' or \"/>\"");
            }
            if (c10 == '/') {
                char nextCharFromCurrent3 = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_ELEMENT);
                if (nextCharFromCurrent3 == '>') {
                    return true;
                }
                throwUnexpectedChar(nextCharFromCurrent3, " expected '>'");
                return true;
            }
            if (c10 == '>') {
                return false;
            }
            if (c10 == '<') {
                throwParseError("Unexpected '<' character in element (missing closing '>'?)");
            }
            TextBuilder attrBuilder = attributeCollector.getAttrBuilder(null, parseFullName(c10));
            int i10 = this.mInputPtr;
            if (i10 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i10 + 1;
                nextCharFromCurrent = cArr[i10];
            } else {
                nextCharFromCurrent = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_ELEMENT);
            }
            if (nextCharFromCurrent <= ' ') {
                nextCharFromCurrent = getNextInCurrAfterWS(ParsingErrorMsgs.SUFFIX_IN_ELEMENT, nextCharFromCurrent);
            }
            if (nextCharFromCurrent != '=') {
                throwUnexpectedChar(nextCharFromCurrent, " expected '='");
            }
            int i11 = this.mInputPtr;
            if (i11 < this.mInputEnd) {
                char[] cArr2 = this.mInputBuffer;
                this.mInputPtr = i11 + 1;
                nextCharFromCurrent2 = cArr2[i11];
            } else {
                nextCharFromCurrent2 = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_ELEMENT);
            }
            if (nextCharFromCurrent2 <= ' ') {
                nextCharFromCurrent2 = getNextInCurrAfterWS(ParsingErrorMsgs.SUFFIX_IN_ELEMENT, nextCharFromCurrent2);
            }
            if (nextCharFromCurrent2 != '\"' && nextCharFromCurrent2 != '\'') {
                throwUnexpectedChar(nextCharFromCurrent2, " in start tag Expected a quote");
            }
            parseAttrValue(nextCharFromCurrent2, attrBuilder);
            int i12 = this.mInputPtr;
            if (i12 < this.mInputEnd) {
                char[] cArr3 = this.mInputBuffer;
                this.mInputPtr = i12 + 1;
                c10 = cArr3[i12];
            } else {
                c10 = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_ELEMENT);
            }
        }
    }

    private final boolean handleNsAttrs(char c10) throws XMLStreamException {
        char nextCharFromCurrent;
        String localName;
        char nextCharFromCurrent2;
        char nextCharFromCurrent3;
        int charSize;
        TextBuilder attrBuilder;
        char nextCharFromCurrent4;
        AttributeCollector attributeCollector = this.mAttrCollector;
        while (true) {
            if (c10 <= ' ') {
                c10 = getNextInCurrAfterWS(ParsingErrorMsgs.SUFFIX_IN_ELEMENT, c10);
            } else if (c10 != '/' && c10 != '>') {
                throwUnexpectedChar(c10, " expected space, or '>' or \"/>\"");
            }
            if (c10 == '/') {
                char nextCharFromCurrent5 = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_ELEMENT);
                if (nextCharFromCurrent5 != '>') {
                    throwUnexpectedChar(nextCharFromCurrent5, " expected '>'");
                }
                return true;
            }
            if (c10 == '>') {
                return false;
            }
            if (c10 == '<') {
                throwParseError("Unexpected '<' character in element (missing closing '>'?)");
            }
            String localName2 = parseLocalName(c10);
            int i10 = this.mInputPtr;
            if (i10 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i10 + 1;
                nextCharFromCurrent = cArr[i10];
            } else {
                nextCharFromCurrent = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_EOF_EXP_NAME);
            }
            if (nextCharFromCurrent == ':') {
                int i11 = this.mInputPtr;
                if (i11 < this.mInputEnd) {
                    char[] cArr2 = this.mInputBuffer;
                    this.mInputPtr = i11 + 1;
                    nextCharFromCurrent4 = cArr2[i11];
                } else {
                    nextCharFromCurrent4 = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_EOF_EXP_NAME);
                }
                localName = parseLocalName(nextCharFromCurrent4);
            } else {
                this.mInputPtr--;
                localName = localName2;
                localName2 = null;
            }
            int i12 = this.mInputPtr;
            if (i12 < this.mInputEnd) {
                char[] cArr3 = this.mInputBuffer;
                this.mInputPtr = i12 + 1;
                nextCharFromCurrent2 = cArr3[i12];
            } else {
                nextCharFromCurrent2 = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_ELEMENT);
            }
            if (nextCharFromCurrent2 <= ' ') {
                nextCharFromCurrent2 = getNextInCurrAfterWS(ParsingErrorMsgs.SUFFIX_IN_ELEMENT, nextCharFromCurrent2);
            }
            if (nextCharFromCurrent2 != '=') {
                throwUnexpectedChar(nextCharFromCurrent2, " expected '='");
            }
            int i13 = this.mInputPtr;
            if (i13 < this.mInputEnd) {
                char[] cArr4 = this.mInputBuffer;
                this.mInputPtr = i13 + 1;
                nextCharFromCurrent3 = cArr4[i13];
            } else {
                nextCharFromCurrent3 = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_ELEMENT);
            }
            if (nextCharFromCurrent3 <= ' ') {
                nextCharFromCurrent3 = getNextInCurrAfterWS(ParsingErrorMsgs.SUFFIX_IN_ELEMENT, nextCharFromCurrent3);
            }
            if (nextCharFromCurrent3 != '\"' && nextCharFromCurrent3 != '\'') {
                throwUnexpectedChar(nextCharFromCurrent3, " in start tag Expected a quote");
            }
            String str = sPrefixXmlns;
            if (localName2 == str) {
                attrBuilder = attributeCollector.getNsBuilder(localName);
                if (attrBuilder == null) {
                    throwParseError("Duplicate declaration for namespace prefix '" + localName + "'.");
                    return false;
                }
                charSize = attrBuilder.getCharSize();
            } else {
                charSize = -1;
                if (localName == str && localName2 == null) {
                    attrBuilder = attributeCollector.getDefaultNsBuilder();
                    if (attrBuilder == null) {
                        throwParseError("Duplicate default namespace declaration.");
                    }
                } else {
                    attrBuilder = attributeCollector.getAttrBuilder(localName2, localName);
                }
            }
            parseAttrValue(nextCharFromCurrent3, attrBuilder);
            if (!this.mXml11 && charSize >= 0 && attrBuilder.getCharSize() == charSize) {
                throwParseError(ErrorConsts.ERR_NS_EMPTY);
            }
            int i14 = this.mInputPtr;
            if (i14 < this.mInputEnd) {
                char[] cArr5 = this.mInputBuffer;
                this.mInputPtr = i14 + 1;
                c10 = cArr5[i14];
            } else {
                c10 = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_ELEMENT);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0062  */
    private final void handleStartElem(char c10) throws XMLStreamException {
        char nextCharFromCurrent;
        boolean zHandleNonNsAttrs;
        char nextCharFromCurrent2;
        char nextCharFromCurrent3;
        char nextCharFromCurrent4;
        this.mTokenState = 4;
        if (this.mCfgNsEnabled) {
            String localName = parseLocalName(c10);
            int i10 = this.mInputPtr;
            if (i10 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i10 + 1;
                nextCharFromCurrent2 = cArr[i10];
            } else {
                nextCharFromCurrent2 = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_EOF_EXP_NAME);
            }
            if (nextCharFromCurrent2 == ':') {
                int i11 = this.mInputPtr;
                if (i11 < this.mInputEnd) {
                    char[] cArr2 = this.mInputBuffer;
                    this.mInputPtr = i11 + 1;
                    nextCharFromCurrent3 = cArr2[i11];
                } else {
                    nextCharFromCurrent3 = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_EOF_EXP_NAME);
                }
                this.mElementStack.push(localName, parseLocalName(nextCharFromCurrent3));
                int i12 = this.mInputPtr;
                if (i12 < this.mInputEnd) {
                    char[] cArr3 = this.mInputBuffer;
                    this.mInputPtr = i12 + 1;
                    nextCharFromCurrent4 = cArr3[i12];
                } else {
                    nextCharFromCurrent4 = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_ELEMENT);
                }
                nextCharFromCurrent2 = nextCharFromCurrent4;
            } else {
                this.mElementStack.push(null, localName);
            }
            if (nextCharFromCurrent2 == '>') {
                zHandleNonNsAttrs = false;
            } else {
                zHandleNonNsAttrs = handleNsAttrs(nextCharFromCurrent2);
            }
        } else {
            this.mElementStack.push(null, parseFullName(c10));
            int i13 = this.mInputPtr;
            if (i13 < this.mInputEnd) {
                char[] cArr4 = this.mInputBuffer;
                this.mInputPtr = i13 + 1;
                nextCharFromCurrent = cArr4[i13];
            } else {
                nextCharFromCurrent = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_ELEMENT);
            }
            if (nextCharFromCurrent == '>') {
                zHandleNonNsAttrs = false;
            } else {
                zHandleNonNsAttrs = handleNonNsAttrs(nextCharFromCurrent);
            }
        }
        if (!zHandleNonNsAttrs) {
            this.mCurrDepth++;
        }
        this.mStEmptyElem = zHandleNonNsAttrs;
        int iResolveAndValidateElement = this.mElementStack.resolveAndValidateElement();
        this.mVldContent = iResolveAndValidateElement;
        this.mValidateText = iResolveAndValidateElement == 3;
    }

    private int nextFromMultiDocState() throws XMLStreamException {
        int i10 = this.mCurrToken;
        if (i10 == 8) {
            if (this.mSecondaryToken == 7) {
                handleMultiDocXmlDecl();
            } else {
                this.mDocXmlEncoding = null;
                this.mDocXmlVersion = 0;
                this.mDocStandalone = 0;
            }
            return 7;
        }
        if (i10 == 7) {
            this.mParseState = 0;
            int i11 = this.mSecondaryToken;
            if (i11 == 7) {
                nextFromProlog(true);
                return this.mCurrToken;
            }
            if (i11 == 1) {
                handleRootElem(getNextChar(ParsingErrorMsgs.SUFFIX_IN_ELEMENT));
                return 1;
            }
            if (i11 == 11) {
                this.mStDoctypeFound = true;
                startDTD();
                return 11;
            }
        }
        throw new IllegalStateException("Internal error: unexpected state; current event " + tokenTypeDesc(this.mCurrToken) + ", sec. state: " + tokenTypeDesc(this.mSecondaryToken));
    }

    private boolean nextFromProlog(boolean z10) throws XMLStreamException {
        int next;
        if (this.mTokenState < this.mStTextThreshold) {
            this.mTokenState = 4;
            next = skipToken();
        } else {
            long j = this.mCurrInputProcessed;
            int i10 = this.mInputPtr;
            this.mTokenInputTotal = j + ((long) i10);
            this.mTokenInputRow = this.mCurrInputRow;
            this.mTokenInputCol = i10 - this.mCurrInputRowStart;
            next = getNext();
        }
        if (next <= 32 && next >= 0) {
            if (hasConfigFlags(256)) {
                this.mCurrToken = 6;
                if (readSpacePrimary((char) next, true)) {
                    this.mTokenState = 4;
                } else if (this.mCfgLazyParsing) {
                    this.mTokenState = 1;
                } else {
                    readSpaceSecondary(true);
                    this.mTokenState = 4;
                }
                return false;
            }
            this.mInputPtr--;
            next = getNextAfterWS();
            if (next >= 0) {
                long j10 = this.mCurrInputProcessed;
                int i11 = this.mInputPtr;
                this.mTokenInputTotal = (j10 + ((long) i11)) - 1;
                this.mTokenInputRow = this.mCurrInputRow;
                this.mTokenInputCol = (i11 - this.mCurrInputRowStart) - 1;
            }
        }
        if (next < 0) {
            handleEOF(z10);
            this.mParseState = 4;
            return true;
        }
        String str = ParsingErrorMsgs.SUFFIX_IN_EPILOG;
        if (next != 60) {
            throwUnexpectedChar(next, (z10 ? ParsingErrorMsgs.SUFFIX_IN_PROLOG : ParsingErrorMsgs.SUFFIX_IN_EPILOG).concat("; expected '<'"));
        }
        char nextChar = getNextChar(z10 ? ParsingErrorMsgs.SUFFIX_IN_PROLOG : ParsingErrorMsgs.SUFFIX_IN_EPILOG);
        if (nextChar == '?') {
            this.mCurrToken = readPIPrimary();
        } else if (nextChar == '!') {
            nextFromPrologBang(z10);
        } else if (nextChar == '/') {
            if (z10) {
                throwParseError("Unexpected character combination '</' in prolog.");
            }
            throwParseError("Unexpected character combination '</' in epilog (extra close tag?).");
        } else if (nextChar != ':' && !isNameStartChar(nextChar)) {
            if (z10) {
                str = ParsingErrorMsgs.SUFFIX_IN_PROLOG;
            }
            throwUnexpectedChar(nextChar, str.concat(", after '<'."));
        } else {
            if (!z10) {
                this.mCurrToken = handleExtraRoot(nextChar);
                return false;
            }
            handleRootElem(nextChar);
            this.mCurrToken = 1;
        }
        if (!this.mCfgLazyParsing && this.mTokenState < this.mStTextThreshold) {
            finishToken(false);
        }
        return false;
    }

    private void nextFromPrologBang(boolean z10) throws XMLStreamException {
        int next = getNext();
        String str = ParsingErrorMsgs.SUFFIX_IN_PROLOG;
        if (next < 0) {
            throwUnexpectedEOF(ParsingErrorMsgs.SUFFIX_IN_PROLOG);
        }
        if (next != 68) {
            if (next != 45) {
                if (next == 91 && (next = peekNext()) == 67) {
                    throwUnexpectedChar(next, ErrorConsts.ERR_CDATA_IN_EPILOG);
                }
                throwUnexpectedChar(next, " after '<!' (malformed comment?)");
                return;
            }
            if (!z10) {
                str = ParsingErrorMsgs.SUFFIX_IN_EPILOG;
            }
            if (getNextChar(str) != '-') {
                throwUnexpectedChar(next, " (malformed comment?)");
            }
            this.mTokenState = 1;
            this.mCurrToken = 5;
            return;
        }
        String strCheckKeyword = checkKeyword('D', "DOCTYPE");
        if (strCheckKeyword != null) {
            throwParseError("Unrecognized XML directive '<!" + strCheckKeyword + "' (misspelled DOCTYPE?).");
        }
        if (!z10) {
            if (!this.mConfig.inputParsingModeDocuments()) {
                throwParseError(ErrorConsts.ERR_DTD_IN_EPILOG);
            } else if (!this.mStDoctypeFound) {
                this.mCurrToken = handleMultiDocStart(11);
                return;
            }
        }
        if (this.mStDoctypeFound) {
            throwParseError(ErrorConsts.ERR_DTD_DUP);
        }
        this.mStDoctypeFound = true;
        this.mCurrToken = 11;
        startDTD();
    }

    private final int nextFromTree() throws XMLStreamException {
        char nextChar;
        int next;
        int i10;
        int i11 = this.mTokenState;
        if (i11 < this.mStTextThreshold) {
            if (this.mVldContent == 3 && ((i10 = this.mCurrToken) == 4 || i10 == 12)) {
                throwParseError("Internal error: skipping validatable text");
            }
            next = skipToken();
        } else {
            int i12 = this.mCurrToken;
            if (i12 == 1) {
                if (this.mStEmptyElem) {
                    this.mStEmptyElem = false;
                    int iValidateEndElement = this.mElementStack.validateEndElement();
                    this.mVldContent = iValidateEndElement;
                    this.mValidateText = iValidateEndElement == 3;
                    return 2;
                }
            } else if (i12 == 2) {
                if (!this.mElementStack.pop() && !this.mConfig.inputParsingModeFragment()) {
                    return closeContentTree();
                }
            } else if (i12 == 12 && i11 <= 2) {
                long j = this.mCurrInputProcessed;
                int i13 = this.mInputPtr;
                this.mTokenInputTotal = j + ((long) i13);
                this.mTokenInputRow = this.mCurrInputRow;
                this.mTokenInputCol = i13 - this.mCurrInputRowStart;
                if (i13 < this.mInputEnd) {
                    char[] cArr = this.mInputBuffer;
                    this.mInputPtr = i13 + 1;
                    nextChar = cArr[i13];
                } else {
                    nextChar = getNextChar(ParsingErrorMsgs.SUFFIX_IN_CDATA);
                }
                if (!readCDataPrimary(nextChar)) {
                    if (this.mTextBuffer.size() == 0) {
                        if (readCDataSecondary(this.mCfgLazyParsing ? 1 : this.mShortestTextSegment)) {
                            if (this.mTextBuffer.size() > 0) {
                                this.mTokenState = 3;
                                return 12;
                            }
                        }
                    }
                    this.mTokenState = 2;
                    return 12;
                }
                if (this.mTextBuffer.size() > 0) {
                    return 12;
                }
            }
            long j10 = this.mCurrInputProcessed;
            int i14 = this.mInputPtr;
            this.mTokenInputTotal = j10 + ((long) i14);
            this.mTokenInputRow = this.mCurrInputRow;
            this.mTokenInputCol = i14 - this.mCurrInputRowStart;
            next = getNext();
        }
        if (next < 0) {
            if (!this.mElementStack.isEmpty()) {
                throwUnexpectedEOF();
            }
            return handleEOF(false);
        }
        while (next == 38) {
            this.mWsStatus = 0;
            if (this.mVldContent == 0) {
                reportInvalidContent(9);
            }
            int iFullyResolveEntity = (this.mCfgReplaceEntities || this.mCfgTreatCharRefsAsEntities) ? fullyResolveEntity(true) : resolveCharOnlyEntity(true);
            if (iFullyResolveEntity != 0) {
                if (this.mVldContent <= 1 && iFullyResolveEntity > 32) {
                    reportInvalidContent(4);
                }
                TextBuffer textBuffer = this.mTextBuffer;
                textBuffer.resetInitialized();
                if (iFullyResolveEntity <= 65535) {
                    textBuffer.append((char) iFullyResolveEntity);
                } else {
                    int i15 = iFullyResolveEntity - 65536;
                    textBuffer.append((char) ((i15 >> 10) + InvalidCharHandler.FailingHandler.SURR1_FIRST));
                    textBuffer.append((char) ((i15 & 1023) + 56320));
                }
                this.mTokenState = 1;
                return 4;
            }
            if (!this.mCfgReplaceEntities || this.mCfgTreatCharRefsAsEntities) {
                if (!this.mCfgTreatCharRefsAsEntities) {
                    this.mCurrEntity = resolveNonCharEntity();
                }
                this.mTokenState = 4;
                return 9;
            }
            next = getNextChar(ParsingErrorMsgs.SUFFIX_IN_DOC);
        }
        if (next == 60) {
            char nextChar2 = getNextChar(ParsingErrorMsgs.SUFFIX_IN_ELEMENT);
            if (nextChar2 == '?') {
                if (this.mVldContent == 0) {
                    reportInvalidContent(3);
                }
                return readPIPrimary();
            }
            if (nextChar2 == '!') {
                int iNextFromTreeCommentOrCData = nextFromTreeCommentOrCData();
                if (this.mVldContent == 0) {
                    reportInvalidContent(iNextFromTreeCommentOrCData);
                }
                return iNextFromTreeCommentOrCData;
            }
            if (nextChar2 == '/') {
                readEndElem();
                return 2;
            }
            if (nextChar2 == ':' || isNameStartChar(nextChar2)) {
                handleStartElem(nextChar2);
                return 1;
            }
            if (nextChar2 == '[') {
                throwUnexpectedChar(nextChar2, " in content after '<' (malformed <![CDATA[]] directive?)");
            }
            throwUnexpectedChar(nextChar2, " in content after '<' (malformed start element?).");
        }
        int i16 = this.mVldContent;
        if (i16 <= 2) {
            if (i16 == 0 && this.mElementStack.reallyValidating()) {
                reportInvalidContent(4);
            }
            if (next <= 32) {
                this.mTokenState = readSpacePrimary((char) next, false) ? 4 : 1;
                return 6;
            }
            if (this.mElementStack.reallyValidating()) {
                reportInvalidContent(4);
            }
        }
        if (readTextPrimary((char) next)) {
            this.mTokenState = 3;
        } else if (this.mCfgCoalesceText || this.mTextBuffer.size() < this.mShortestTextSegment) {
            this.mTokenState = 1;
        } else {
            this.mTokenState = 2;
        }
        return 4;
    }

    private int nextFromTreeCommentOrCData() throws XMLStreamException {
        char nextCharFromCurrent;
        char nextCharFromCurrent2 = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_DOC);
        if (nextCharFromCurrent2 != '[') {
            if (nextCharFromCurrent2 == '-' && getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_DOC) == '-') {
                this.mTokenState = 1;
                return 5;
            }
            throwParseError("Unrecognized XML directive; expected CDATA or comment ('<![CDATA[' or '<!--').");
            return 0;
        }
        checkCData();
        int i10 = this.mInputPtr;
        if (i10 < this.mInputEnd) {
            char[] cArr = this.mInputBuffer;
            this.mInputPtr = i10 + 1;
            nextCharFromCurrent = cArr[i10];
        } else {
            nextCharFromCurrent = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_CDATA);
        }
        readCDataPrimary(nextCharFromCurrent);
        return 12;
    }

    private final void parseAttrValue(char c10, TextBuilder textBuilder) throws XMLStreamException {
        char nextChar;
        BasicStreamReader basicStreamReader;
        TextBuilder textBuilder2;
        int iFullyResolveEntity;
        char[] charBuffer = textBuilder.getCharBuffer();
        int charSize = textBuilder.getCharSize();
        int maxAttributeSize = this.mConfig.getMaxAttributeSize();
        int i_outputLimit = _outputLimit(charBuffer, charSize, maxAttributeSize);
        WstxInputSource wstxInputSource = this.mInput;
        char[] cArr_checkAttributeLimit = charBuffer;
        int i10 = charSize;
        while (true) {
            int i11 = this.mInputPtr;
            if (i11 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i11 + 1;
                nextChar = cArr[i11];
            } else {
                nextChar = getNextChar(ParsingErrorMsgs.SUFFIX_IN_ATTR_VALUE);
            }
            if (nextChar <= '\'') {
                if (nextChar < ' ') {
                    if (nextChar == '\n') {
                        markLF();
                    } else if (nextChar == '\r') {
                        if (this.mNormalizeLFs && getNextChar(ParsingErrorMsgs.SUFFIX_IN_ATTR_VALUE) != '\n') {
                            this.mInputPtr--;
                        }
                        markLF();
                    } else if (nextChar != '\t') {
                        throwInvalidSpace(nextChar);
                    }
                    nextChar = ' ';
                } else if (nextChar == c10) {
                    if (this.mInput == wstxInputSource) {
                        textBuilder.setBufferSize(i10);
                        return;
                    }
                } else if (nextChar == '&') {
                    if ((inputInBuffer() >= 3 && (iFullyResolveEntity = resolveSimpleEntity(true)) != 0) || (iFullyResolveEntity = fullyResolveEntity(false)) != 0) {
                        if (iFullyResolveEntity <= 65535) {
                            nextChar = (char) iFullyResolveEntity;
                        } else {
                            int i12 = iFullyResolveEntity - 65536;
                            if (i10 >= i_outputLimit) {
                                basicStreamReader = this;
                                cArr_checkAttributeLimit = basicStreamReader._checkAttributeLimit(textBuilder, cArr_checkAttributeLimit, i10, i10 - charSize, maxAttributeSize);
                                i_outputLimit = _outputLimit(cArr_checkAttributeLimit, charSize, maxAttributeSize);
                            } else {
                                basicStreamReader = this;
                            }
                            cArr_checkAttributeLimit[i10] = (char) ((i12 >> 10) + InvalidCharHandler.FailingHandler.SURR1_FIRST);
                            nextChar = (char) ((i12 & 1023) + 56320);
                            i10++;
                        }
                    }
                }
                basicStreamReader = this;
            } else {
                basicStreamReader = this;
                if (nextChar == '<') {
                    throwUnexpectedChar(nextChar, ParsingErrorMsgs.SUFFIX_IN_ATTR_VALUE);
                }
            }
            if (i10 >= i_outputLimit) {
                textBuilder2 = textBuilder;
                char[] cArr_checkAttributeLimit2 = basicStreamReader._checkAttributeLimit(textBuilder2, cArr_checkAttributeLimit, i10, i10 - charSize, maxAttributeSize);
                i_outputLimit = _outputLimit(cArr_checkAttributeLimit2, charSize, maxAttributeSize);
                cArr_checkAttributeLimit = cArr_checkAttributeLimit2;
            } else {
                textBuilder2 = textBuilder;
            }
            cArr_checkAttributeLimit[i10] = nextChar;
            i10++;
            textBuilder = textBuilder2;
        }
    }

    private int readAndWriteCData(Writer writer) throws XMLStreamException, IOException {
        char nextChar;
        char nextChar2;
        int i10;
        char nextCharFromCurrent;
        this.mTokenState = 3;
        int i11 = this.mInputPtr;
        if (i11 < this.mInputEnd) {
            char[] cArr = this.mInputBuffer;
            this.mInputPtr = i11 + 1;
            nextChar = cArr[i11];
        } else {
            nextChar = getNextChar(ParsingErrorMsgs.SUFFIX_IN_CDATA);
        }
        int i12 = 0;
        while (true) {
            int i13 = this.mInputPtr - 1;
            while (true) {
                if (nextChar >= ' ') {
                    if (nextChar == ']') {
                        break;
                    }
                } else if (nextChar == '\n') {
                    markLF();
                } else if (nextChar == '\r') {
                    int i14 = this.mInputPtr;
                    if (i14 >= this.mInputEnd) {
                        int i15 = i14 - i13;
                        if (i15 > 0) {
                            writer.write(this.mInputBuffer, i13, i15);
                            i12 += i15;
                        }
                        nextChar2 = getNextChar(ParsingErrorMsgs.SUFFIX_IN_CDATA);
                        i13 = this.mInputPtr;
                    } else {
                        char[] cArr2 = this.mInputBuffer;
                        this.mInputPtr = i14 + 1;
                        nextChar2 = cArr2[i14];
                    }
                    if (nextChar2 != '\n') {
                        int i16 = this.mInputPtr;
                        this.mInputPtr = i16 - 1;
                        if (this.mNormalizeLFs) {
                            this.mInputBuffer[i16 - 2] = '\n';
                        }
                    } else if (this.mNormalizeLFs) {
                        int i17 = (this.mInputPtr - 2) - i13;
                        if (i17 > 0) {
                            writer.write(this.mInputBuffer, i13, i17);
                            i12 += i17;
                        }
                        i13 = this.mInputPtr - 1;
                    }
                    markLF();
                } else if (nextChar != '\t') {
                    throwInvalidSpace(nextChar);
                }
                int i18 = this.mInputPtr;
                if (i18 >= this.mInputEnd) {
                    int i19 = i18 - i13;
                    if (i19 > 0) {
                        writer.write(this.mInputBuffer, i13, i19);
                        i12 += i19;
                    }
                    nextChar = getNextChar(ParsingErrorMsgs.SUFFIX_IN_CDATA);
                    i13 = 0;
                } else {
                    char[] cArr3 = this.mInputBuffer;
                    this.mInputPtr = i18 + 1;
                    nextChar = cArr3[i18];
                }
            }
            int i20 = (this.mInputPtr - i13) - 1;
            if (i20 > 0) {
                writer.write(this.mInputBuffer, i13, i20);
                i12 += i20;
            }
            int i21 = i12;
            int i22 = 0;
            while (true) {
                i10 = i22 + 1;
                int i23 = this.mInputPtr;
                if (i23 < this.mInputEnd) {
                    char[] cArr4 = this.mInputBuffer;
                    this.mInputPtr = i23 + 1;
                    nextCharFromCurrent = cArr4[i23];
                } else {
                    nextCharFromCurrent = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_CDATA);
                }
                if (nextCharFromCurrent != ']') {
                    break;
                }
                i22 = i10;
            }
            boolean z10 = i10 >= 2 && nextCharFromCurrent == '>';
            if (z10) {
                i10 = i22 - 1;
            }
            i12 = i21;
            while (i10 > 0) {
                i10--;
                writer.write(93);
                i12++;
            }
            if (z10) {
                return i12;
            }
            nextChar = nextCharFromCurrent;
        }
    }

    private int readAndWriteCoalesced(Writer writer, boolean z10) throws XMLStreamException, IOException {
        this.mTokenState = 4;
        int andWriteCData = 0;
        while (true) {
            if (this.mInputPtr >= this.mInputEnd && !loadMore()) {
                break;
            }
            char[] cArr = this.mInputBuffer;
            int i10 = this.mInputPtr;
            char c10 = cArr[i10];
            if (c10 != '<') {
                if (c10 == '&' && !z10) {
                    break;
                }
                andWriteCData += readAndWriteText(writer);
                z10 = false;
            } else {
                if (this.mInputEnd - i10 < 3 && !ensureInput(3)) {
                    break;
                }
                char[] cArr2 = this.mInputBuffer;
                int i11 = this.mInputPtr;
                if (cArr2[i11 + 1] != '!' || cArr2[i11 + 2] != '[') {
                    break;
                }
                this.mInputPtr = i11 + 3;
                checkCData();
                andWriteCData += readAndWriteCData(writer);
                z10 = true;
            }
        }
        return andWriteCData;
    }

    private int readAndWriteText(Writer writer) throws XMLStreamException, IOException {
        int i10;
        char nextChar;
        int i11;
        char nextChar2;
        int i12;
        int iResolveCharOnlyEntity;
        this.mTokenState = 3;
        int i13 = this.mInputPtr;
        int i14 = 0;
        while (true) {
            int i15 = this.mInputPtr;
            if (i15 >= this.mInputEnd) {
                int i16 = i15 - i13;
                if (i16 > 0) {
                    writer.write(this.mInputBuffer, i13, i16);
                    i14 += i16;
                }
                nextChar = getNextChar(ParsingErrorMsgs.SUFFIX_IN_TEXT);
                i10 = this.mInputPtr - 1;
            } else {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i15 + 1;
                char c10 = cArr[i15];
                i10 = i13;
                nextChar = c10;
            }
            if (nextChar < '?') {
                if (nextChar >= ' ') {
                    if (nextChar == '<') {
                        break;
                    }
                    if (nextChar == '&') {
                        int i17 = (this.mInputPtr - 1) - i10;
                        if (i17 > 0) {
                            writer.write(this.mInputBuffer, i10, i17);
                            i14 += i17;
                        }
                        if (!this.mCfgReplaceEntities) {
                            iResolveCharOnlyEntity = resolveCharOnlyEntity(true);
                            if (iResolveCharOnlyEntity == 0) {
                                i10 = this.mInputPtr;
                                break;
                            }
                        } else if (this.mInputEnd - this.mInputPtr < 3 || (iResolveCharOnlyEntity = resolveSimpleEntity(true)) == 0) {
                            iResolveCharOnlyEntity = fullyResolveEntity(true);
                        }
                        if (iResolveCharOnlyEntity != 0) {
                            if (iResolveCharOnlyEntity > 65535) {
                                int i18 = iResolveCharOnlyEntity - 65536;
                                writer.write((char) ((i18 >> 10) + InvalidCharHandler.FailingHandler.SURR1_FIRST));
                                iResolveCharOnlyEntity = (i18 & 1023) + 56320;
                            }
                            writer.write((char) iResolveCharOnlyEntity);
                            i14++;
                        }
                        i13 = this.mInputPtr;
                    } else if (nextChar == '>' && (i12 = this.mInputPtr) >= 2) {
                        char[] cArr2 = this.mInputBuffer;
                        if (cArr2[i12 - 2] == ']' && cArr2[i12 - 1] == ']') {
                            int i19 = i12 - i10;
                            if (i19 > 0) {
                                writer.write(cArr2, i10, i19);
                            }
                            throwParseError(ErrorConsts.ERR_BRACKET_IN_TEXT);
                        }
                    }
                } else if (nextChar == '\n') {
                    markLF();
                } else if (nextChar == '\r') {
                    int i20 = this.mInputPtr;
                    boolean z10 = i20 >= this.mInputEnd;
                    if (z10) {
                        int i21 = (i20 - i10) - 1;
                        if (i21 > 0) {
                            writer.write(this.mInputBuffer, i10, i21);
                            i14 += i21;
                        }
                        nextChar2 = getNextChar(ParsingErrorMsgs.SUFFIX_IN_TEXT);
                        i11 = this.mInputPtr;
                    } else {
                        char[] cArr3 = this.mInputBuffer;
                        this.mInputPtr = i20 + 1;
                        char c11 = cArr3[i20];
                        i11 = i10;
                        nextChar2 = c11;
                    }
                    if (nextChar2 != '\n') {
                        int i22 = this.mInputPtr;
                        this.mInputPtr = i22 - 1;
                        if (z10) {
                            if (this.mNormalizeLFs) {
                                nextChar = '\n';
                            }
                            writer.write(nextChar);
                            i14++;
                        } else if (this.mNormalizeLFs) {
                            this.mInputBuffer[i22 - 2] = '\n';
                        }
                    } else if (this.mNormalizeLFs) {
                        int i23 = (this.mInputPtr - i11) - 2;
                        if (i23 > 0) {
                            writer.write(this.mInputBuffer, i11, i23);
                            i14 += i23;
                        }
                        i11 = this.mInputPtr - 1;
                    } else if (z10) {
                        writer.write(nextChar);
                    }
                    markLF();
                    i13 = i11;
                } else if (nextChar != '\t') {
                    throwInvalidSpace(nextChar);
                }
            }
            i13 = i10;
        }
        int i24 = this.mInputPtr - 1;
        this.mInputPtr = i24;
        int i25 = i24 - i10;
        if (i25 <= 0) {
            return i14;
        }
        writer.write(this.mInputBuffer, i10, i25);
        return i14 + i25;
    }

    /* JADX WARN: Code duplicated, block: B:53:0x0092 A[LOOP:0: B:7:0x0014->B:53:0x0092, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:58:0x0075 A[EDGE_INSN: B:58:0x0075->B:45:0x0075 BREAK  A[LOOP:0: B:7:0x0014->B:53:0x0092], SYNTHETIC] */
    private final boolean readCDataPrimary(char c10) throws XMLStreamException {
        char c11;
        this.mWsStatus = c10 <= ' ' ? 0 : 2;
        int i10 = this.mInputPtr;
        int i11 = this.mInputEnd;
        char[] cArr = this.mInputBuffer;
        int i12 = i10 - 1;
        int i13 = i10;
        while (true) {
            if (c10 < ' ') {
                if (c10 == '\n') {
                    markLF(i13);
                } else {
                    if (c10 == '\r') {
                        if (i13 < i11) {
                            if (this.mNormalizeLFs) {
                                if (cArr[i13] != '\n') {
                                    cArr[i13 - 1] = '\n';
                                }
                            } else if (cArr[i13] == '\n') {
                                i13++;
                            }
                            markLF(i13);
                        }
                        i13--;
                        break;
                    }
                    if (c10 != '\t') {
                        throwInvalidSpace(c10);
                    }
                }
                if (i13 >= i11) {
                    break;
                }
                int i14 = i13 + 1;
                char c12 = cArr[i13];
                i13 = i14;
                c10 = c12;
            } else {
                if (c10 == ']') {
                    int i15 = i13 + 1;
                    if (i15 >= i11) {
                        i13--;
                        break;
                    }
                    if (cArr[i13] == ']') {
                        do {
                            i13 = i15;
                            if (i13 >= i11) {
                                i13 -= 2;
                                break;
                            }
                            i15 = i13 + 1;
                            c11 = cArr[i13];
                            if (c11 == '>') {
                                this.mInputPtr = i15;
                                this.mTextBuffer.resetWithShared(cArr, i12, i15 - (i10 + 2));
                                this.mTokenState = 3;
                                return true;
                            }
                        } while (c11 == ']');
                    }
                }
                if (i13 >= i11) {
                    break;
                    break;
                }
                int i16 = i13 + 1;
                char c13 = cArr[i13];
                i13 = i16;
                c10 = c13;
            }
        }
        this.mInputPtr = i13;
        this.mTextBuffer.resetWithShared(cArr, i12, i13 - i12);
        if (this.mCfgCoalesceText || this.mTextBuffer.size() < this.mShortestTextSegment) {
            this.mTokenState = 1;
        } else {
            this.mTokenState = 2;
        }
        return false;
    }

    private void readComment() throws XMLStreamException {
        char[] cArr = this.mInputBuffer;
        int i10 = this.mInputEnd;
        int i11 = this.mInputPtr;
        int i12 = i11;
        while (i12 < i10) {
            int i13 = i12 + 1;
            char c10 = cArr[i12];
            if (c10 <= '-') {
                if (c10 < ' ') {
                    if (c10 == '\n') {
                        markLF(i13);
                    } else if (c10 == '\r') {
                        if (this.mNormalizeLFs || i13 >= i10) {
                            break;
                        }
                        if (cArr[i13] == '\n') {
                            i13 = i12 + 2;
                        }
                        markLF(i13);
                    } else if (c10 != '\t') {
                        throwInvalidSpace(c10);
                    }
                } else if (c10 != '-') {
                    continue;
                } else {
                    int i14 = i12 + 2;
                    if (i14 >= i10) {
                        break;
                    }
                    if (cArr[i13] == '-') {
                        if (cArr[i14] != '>') {
                            throwParseError("String '--' not allowed in comment (missing '>'?)");
                        }
                        this.mTextBuffer.resetWithShared(cArr, i11, (i13 - i11) - 1);
                        this.mInputPtr = i12 + 3;
                        return;
                    }
                }
            }
            i12 = i13;
        }
        this.mInputPtr = i12;
        this.mTextBuffer.resetWithCopy(cArr, i11, i12 - i11);
        readComment2(this.mTextBuffer);
    }

    private void readComment2(TextBuffer textBuffer) throws XMLStreamException {
        char nextCharFromCurrent;
        char[] currentSegment = textBuffer.getCurrentSegment();
        int currentSegmentSize = textBuffer.getCurrentSegmentSize();
        int length = currentSegment.length;
        while (true) {
            int i10 = this.mInputPtr;
            if (i10 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i10 + 1;
                nextCharFromCurrent = cArr[i10];
            } else {
                nextCharFromCurrent = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_COMMENT);
            }
            int i11 = 0;
            if (nextCharFromCurrent < ' ') {
                if (nextCharFromCurrent == '\n') {
                    markLF();
                } else if (nextCharFromCurrent == '\r') {
                    if (skipCRLF(nextCharFromCurrent)) {
                        if (!this.mNormalizeLFs) {
                            if (currentSegmentSize >= length) {
                                currentSegment = this.mTextBuffer.finishCurrentSegment();
                                length = currentSegment.length;
                                currentSegmentSize = 0;
                            }
                            currentSegment[currentSegmentSize] = nextCharFromCurrent;
                            currentSegmentSize++;
                        }
                    } else if (this.mNormalizeLFs) {
                    }
                    nextCharFromCurrent = '\n';
                } else if (nextCharFromCurrent != '\t') {
                    throwInvalidSpace(nextCharFromCurrent);
                }
            } else if (nextCharFromCurrent == '-') {
                if (getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_COMMENT) == '-') {
                    break;
                }
                this.mInputPtr--;
                nextCharFromCurrent = '-';
            }
            if (currentSegmentSize >= length) {
                char[] cArrFinishCurrentSegment = this.mTextBuffer.finishCurrentSegment();
                int length2 = cArrFinishCurrentSegment.length;
                verifyLimit("Text size", this.mConfig.getMaxTextLength(), this.mTextBuffer.size());
                length = length2;
                currentSegment = cArrFinishCurrentSegment;
            } else {
                i11 = currentSegmentSize;
            }
            currentSegmentSize = i11 + 1;
            currentSegment[i11] = nextCharFromCurrent;
        }
        if (getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_COMMENT) != '>') {
            throwParseError(ErrorConsts.ERR_HYPHENS_IN_COMMENT);
        }
        this.mTextBuffer.setCurrentLength(currentSegmentSize);
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0030 A[PHI: r3
      0x0030: PHI (r3v3 int) = (r3v2 int), (r3v0 int) binds: [B:20:0x002e, B:7:0x0016] A[DONT_GENERATE, DONT_INLINE]] */
    private final int readIndentation(char c10, int i10) throws XMLStreamException {
        int i11 = this.mInputEnd;
        char[] cArr = this.mInputBuffer;
        int i12 = i10 - 1;
        int i13 = i10 + 1;
        char c11 = cArr[i10];
        if (c11 == ' ' || c11 == '\t') {
            int i14 = (c11 != ' ' ? 8 : 32) + i13;
            if (i14 > i11) {
                i14 = i11;
            }
            while (true) {
                i10 = i13;
                if (i10 >= i14) {
                    i10--;
                } else {
                    i13 = i10 + 1;
                    char c12 = cArr[i10];
                    if (c12 != c11) {
                        if (c12 == '<') {
                            if (i13 >= i11 && cArr[i13] != '!') {
                                int i15 = i13 - 1;
                                this.mInputPtr = i15;
                                this.mTextBuffer.resetWithIndentation((i15 - i12) - 1, c11);
                                int i16 = this.mCheckIndentation;
                                if (i16 < 40) {
                                    this.mCheckIndentation = i16 + 16;
                                }
                                this.mWsStatus = 1;
                                return -1;
                            }
                            i10 = (-1) + i13;
                        }
                    }
                }
            }
        } else if (c11 == '<') {
            if (i13 >= i11) {
            }
            i10 = (-1) + i13;
        }
        this.mCheckIndentation--;
        if (c10 == '\r') {
            cArr[i12] = '\n';
        }
        return i10;
    }

    private void readPI() throws XMLStreamException {
        int i10 = this.mInputPtr;
        char[] cArr = this.mInputBuffer;
        int i11 = this.mInputEnd;
        int i12 = i10;
        loop0: while (i12 < i11) {
            int i13 = i12 + 1;
            char c10 = cArr[i12];
            if (c10 < ' ') {
                if (c10 == '\n') {
                    markLF(i13);
                } else if (c10 == '\r') {
                    if (i13 >= i11 || this.mNormalizeLFs) {
                        break;
                    }
                    if (cArr[i13] == '\n') {
                        i13 = i12 + 2;
                    }
                    markLF(i13);
                } else if (c10 != '\t') {
                    throwInvalidSpace(c10);
                }
                i12 = i13;
            } else {
                if (c10 == '?') {
                    while (true) {
                        if (i13 >= i11) {
                            i12 = i13 - 1;
                            break loop0;
                        }
                        int i14 = i13 + 1;
                        char c11 = cArr[i13];
                        if (c11 == '>') {
                            this.mInputPtr = i14;
                            this.mTextBuffer.resetWithShared(cArr, i10, (i14 - i10) - 2);
                            return;
                        } else if (c11 != '?') {
                            break;
                        } else {
                            i13 = i14;
                        }
                    }
                } else {
                    continue;
                }
                i12 = i13;
            }
        }
        this.mInputPtr = i12;
        this.mTextBuffer.resetWithCopy(cArr, i10, i12 - i10);
        readPI2(this.mTextBuffer);
    }

    private void readPI2(TextBuffer textBuffer) throws XMLStreamException {
        char c10;
        char nextCharFromCurrent;
        char[] cArr = this.mInputBuffer;
        int i10 = this.mInputEnd;
        int i11 = this.mInputPtr;
        char[] currentSegment = textBuffer.getCurrentSegment();
        int currentSegmentSize = textBuffer.getCurrentSegmentSize();
        while (true) {
            if (i11 >= i10) {
                loadMoreFromCurrent(ParsingErrorMsgs.SUFFIX_IN_PROC_INSTR);
                cArr = this.mInputBuffer;
                i11 = this.mInputPtr;
                i10 = this.mInputEnd;
            }
            int i12 = i11 + 1;
            char c11 = cArr[i11];
            int i13 = 0;
            if (c11 < ' ') {
                if (c11 == '\n') {
                    markLF(i12);
                } else if (c11 == '\r') {
                    this.mInputPtr = i12;
                    if (!skipCRLF(c11)) {
                        if (this.mNormalizeLFs) {
                        }
                        c10 = c11;
                        i11 = this.mInputPtr;
                        cArr = this.mInputBuffer;
                        i10 = this.mInputEnd;
                    } else if (!this.mNormalizeLFs) {
                        if (currentSegmentSize >= currentSegment.length) {
                            currentSegment = this.mTextBuffer.finishCurrentSegment();
                            currentSegmentSize = 0;
                        }
                        currentSegment[currentSegmentSize] = c11;
                        currentSegmentSize++;
                    }
                    c11 = '\n';
                    c10 = c11;
                    i11 = this.mInputPtr;
                    cArr = this.mInputBuffer;
                    i10 = this.mInputEnd;
                } else if (c11 != '\t') {
                    throwInvalidSpace(c11);
                }
                c10 = c11;
                i11 = i12;
            } else {
                c10 = '?';
                if (c11 == '?') {
                    this.mInputPtr = i12;
                    while (true) {
                        int i14 = this.mInputPtr;
                        if (i14 < this.mInputEnd) {
                            char[] cArr2 = this.mInputBuffer;
                            this.mInputPtr = i14 + 1;
                            nextCharFromCurrent = cArr2[i14];
                        } else {
                            nextCharFromCurrent = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_PROC_INSTR);
                        }
                        if (nextCharFromCurrent != '>') {
                            if (nextCharFromCurrent != '?') {
                                int i15 = this.mInputPtr - 1;
                                this.mInputPtr = i15;
                                i11 = i15;
                                cArr = this.mInputBuffer;
                                i10 = this.mInputEnd;
                                break;
                            }
                            if (currentSegmentSize >= currentSegment.length) {
                                currentSegment = textBuffer.finishCurrentSegment();
                                currentSegmentSize = 0;
                            }
                            currentSegment[currentSegmentSize] = nextCharFromCurrent;
                            currentSegmentSize++;
                        } else {
                            textBuffer.setCurrentLength(currentSegmentSize);
                            return;
                        }
                    }
                } else {
                    c10 = c11;
                    i11 = i12;
                }
            }
            if (currentSegmentSize >= currentSegment.length) {
                currentSegment = textBuffer.finishCurrentSegment();
            } else {
                i13 = currentSegmentSize;
            }
            currentSegmentSize = i13 + 1;
            currentSegment[i13] = c10;
        }
    }

    private final int readPIPrimary() throws XMLStreamException {
        char nextCharFromCurrent;
        String fullName = parseFullName();
        this.mCurrName = fullName;
        if (fullName.length() == 0) {
            throwParseError(ErrorConsts.ERR_WF_PI_MISSING_TARGET);
        }
        if (fullName.equalsIgnoreCase("xml")) {
            if (!this.mConfig.inputParsingModeDocuments()) {
                throwParseError(ErrorConsts.ERR_WF_PI_XML_TARGET, fullName, null);
            }
            char nextCharFromCurrent2 = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_XML_DECL);
            if (!WstxInputData.isSpaceChar(nextCharFromCurrent2)) {
                throwUnexpectedChar(nextCharFromCurrent2, "expected a space in xml declaration after 'xml'");
            }
            return handleMultiDocStart(7);
        }
        int i10 = this.mInputPtr;
        if (i10 < this.mInputEnd) {
            char[] cArr = this.mInputBuffer;
            this.mInputPtr = i10 + 1;
            nextCharFromCurrent = cArr[i10];
        } else {
            nextCharFromCurrent = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_PROC_INSTR);
        }
        if (WstxInputData.isSpaceChar(nextCharFromCurrent)) {
            this.mTokenState = 1;
            skipWS(nextCharFromCurrent);
            return 3;
        }
        this.mTokenState = 4;
        this.mTextBuffer.resetWithEmpty();
        if (nextCharFromCurrent == '?' && getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_PROC_INSTR) == '>') {
            return 3;
        }
        throwUnexpectedChar(nextCharFromCurrent, ErrorConsts.ERR_WF_PI_XML_MISSING_SPACE);
        return 3;
    }

    private final boolean readSpacePrimary(char c10, boolean z10) throws XMLStreamException {
        int i10 = this.mInputPtr;
        char[] cArr = this.mInputBuffer;
        int i11 = this.mInputEnd;
        int i12 = i10 - 1;
        while (true) {
            if (c10 > ' ') {
                int i13 = i10 - 1;
                this.mInputPtr = i13;
                this.mTextBuffer.resetWithShared(this.mInputBuffer, i12, i13 - i12);
                return true;
            }
            if (c10 == '\n') {
                markLF(i10);
            } else if (c10 == '\r') {
                if (i10 >= this.mInputEnd) {
                    break;
                }
                if (this.mNormalizeLFs) {
                    if (cArr[i10] == '\n') {
                        break;
                    }
                    cArr[i10 - 1] = '\n';
                } else if (cArr[i10] == '\n') {
                    i10++;
                }
                markLF(i10);
            } else if (c10 != ' ' && c10 != '\t') {
                throwInvalidSpace(c10);
            }
            if (i10 >= i11) {
                this.mInputPtr = i10;
                this.mTextBuffer.resetWithShared(cArr, i12, i10 - i12);
                return false;
            }
            int i14 = i10 + 1;
            char c11 = cArr[i10];
            i10 = i14;
            c10 = c11;
        }
        i10--;
        this.mInputPtr = i10;
        this.mTextBuffer.resetWithShared(cArr, i12, i10 - i12);
        return false;
    }

    private void readSpaceSecondary(boolean z10) throws XMLStreamException {
        char[] currentSegment = this.mTextBuffer.getCurrentSegment();
        int currentSegmentSize = this.mTextBuffer.getCurrentSegmentSize();
        while (true) {
            if (this.mInputPtr >= this.mInputEnd && !loadMore()) {
                break;
            }
            char[] cArr = this.mInputBuffer;
            int i10 = this.mInputPtr;
            char c10 = cArr[i10];
            if (c10 > ' ') {
                break;
            }
            this.mInputPtr = i10 + 1;
            if (c10 == '\n') {
                markLF();
            } else if (c10 == '\r') {
                if (skipCRLF(c10)) {
                    if (!this.mNormalizeLFs) {
                        int i11 = currentSegmentSize + 1;
                        currentSegment[currentSegmentSize] = c10;
                        if (i11 >= currentSegment.length) {
                            currentSegment = this.mTextBuffer.finishCurrentSegment();
                            currentSegmentSize = 0;
                        } else {
                            currentSegmentSize = i11;
                        }
                    }
                } else if (this.mNormalizeLFs) {
                }
                c10 = '\n';
            } else if (c10 != ' ' && c10 != '\t') {
                throwInvalidSpace(c10);
            }
            int i12 = currentSegmentSize + 1;
            currentSegment[currentSegmentSize] = c10;
            if (i12 >= currentSegment.length) {
                currentSegment = this.mTextBuffer.finishCurrentSegment();
                currentSegmentSize = 0;
            } else {
                currentSegmentSize = i12;
            }
        }
        this.mTextBuffer.setCurrentLength(currentSegmentSize);
    }

    /* JADX WARN: Code duplicated, block: B:72:0x00d9 A[LOOP:0: B:27:0x004f->B:72:0x00d9, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:74:0x00d0 A[EDGE_INSN: B:74:0x00d0->B:70:0x00d0 BREAK  A[LOOP:0: B:27:0x004f->B:72:0x00d9], SYNTHETIC] */
    private final boolean readTextPrimary(char c10) throws XMLStreamException {
        int i10;
        int indentation = this.mInputPtr;
        int i11 = indentation - 1;
        if (c10 <= ' ') {
            int i12 = this.mInputEnd;
            if (indentation < i12 && this.mNormalizeLFs) {
                if (c10 == '\r') {
                    char[] cArr = this.mInputBuffer;
                    if (cArr[indentation] == '\n') {
                        int i13 = indentation + 1;
                        i11 = indentation;
                        indentation = i13;
                        if (i13 >= i12) {
                            c10 = '\n';
                        }
                    } else {
                        cArr[i11] = '\n';
                    }
                    c10 = '\n';
                    markLF(indentation);
                    if (this.mCheckIndentation <= 0 && (indentation = readIndentation(c10, indentation)) < 0) {
                        return true;
                    }
                    c10 = this.mInputBuffer[indentation];
                    indentation++;
                } else if (c10 == '\n') {
                    markLF(indentation);
                    if (this.mCheckIndentation <= 0) {
                    }
                    c10 = this.mInputBuffer[indentation];
                    indentation++;
                }
            }
            this.mWsStatus = 0;
        } else {
            this.mWsStatus = 2;
        }
        char[] cArr2 = this.mInputBuffer;
        int i14 = this.mInputEnd;
        while (true) {
            if (c10 >= '?') {
                if (indentation >= i14) {
                    break;
                }
                int i15 = indentation + 1;
                char c11 = cArr2[indentation];
                indentation = i15;
                c10 = c11;
            } else {
                if (c10 == '<') {
                    int i16 = indentation - 1;
                    this.mInputPtr = i16;
                    this.mTextBuffer.resetWithShared(cArr2, i11, i16 - i11);
                    return true;
                }
                if (c10 < ' ') {
                    if (c10 == '\n') {
                        markLF(indentation);
                    } else {
                        if (c10 == '\r') {
                            if (indentation < i14) {
                                if (this.mNormalizeLFs) {
                                    if (cArr2[indentation] != '\n') {
                                        cArr2[indentation - 1] = '\n';
                                    }
                                } else if (cArr2[indentation] == '\n') {
                                    indentation++;
                                }
                                markLF(indentation);
                            }
                            indentation--;
                            break;
                        }
                        if (c10 != '\t') {
                            this.mInputPtr = indentation;
                            int i17 = indentation - i11;
                            this.mTextBuffer.resetWithShared(cArr2, i11, i17 - 1);
                            this.mPendingException = throwInvalidSpace(c10, i17 > 1);
                            return true;
                        }
                    }
                    if (indentation >= i14) {
                        break;
                        break;
                    }
                    int i18 = indentation + 1;
                    char c12 = cArr2[indentation];
                    indentation = i18;
                    c10 = c12;
                } else {
                    if (c10 == '&') {
                        indentation--;
                        break;
                    }
                    if (c10 == '>' && (i10 = indentation - i11) >= 3 && cArr2[indentation - 3] == ']' && cArr2[indentation - 2] == ']') {
                        this.mInputPtr = indentation;
                        this.mTextBuffer.resetWithShared(cArr2, i11, i10 - 1);
                        this.mPendingException = throwWfcException(ErrorConsts.ERR_BRACKET_IN_TEXT, true);
                        return true;
                    }
                    if (indentation >= i14) {
                        break;
                        break;
                    }
                    int i19 = indentation + 1;
                    char c13 = cArr2[indentation];
                    indentation = i19;
                    c10 = c13;
                }
            }
        }
        this.mInputPtr = indentation;
        this.mTextBuffer.resetWithShared(cArr2, i11, indentation - i11);
        return false;
    }

    private void reportExtraEndElem() throws XMLStreamException {
        throwParseError("Unbalanced close tag </" + parseFNameForError() + ">; no open start tag.");
    }

    private void reportWrongEndElem(String str, String str2, int i10) throws XMLStreamException {
        this.mInputPtr--;
        if (str != null && str.length() > 0) {
            str2 = b.c(str, ":", str2);
            i10 += str.length() + 1;
        }
        throwParseError(x.d("Unexpected close tag </", str2.substring(0, i10) + parseFNameForError(), ">; expected </", str2, ">."));
    }

    private void reportWrongEndPrefix(String str, String str2, int i10) throws XMLStreamException {
        this.mInputPtr--;
        String strC = b.c(str, ":", str2);
        throwParseError(x.d("Unexpected close tag </", strC.substring(0, i10) + parseFNameForError(), ">; expected </", strC, ">."));
    }

    private int skipCoalescedText(int i10) throws XMLStreamException {
        while (true) {
            if (i10 == 60) {
                if (!ensureInput(3)) {
                    break;
                }
                char[] cArr = this.mInputBuffer;
                int i11 = this.mInputPtr;
                if (cArr[i11] != '!' || cArr[i11 + 1] != '[') {
                    break;
                }
                this.mInputPtr = i11 + 2;
                checkCData();
                skipCommentOrCData(ParsingErrorMsgs.SUFFIX_IN_CDATA, ']', false);
                i10 = getNext();
            } else {
                if (i10 < 0) {
                    break;
                }
                i10 = skipTokenText(i10);
                if (i10 == 38 || i10 < 0) {
                    return i10;
                }
            }
        }
        return i10;
    }

    private void skipCommentOrCData(String str, char c10, boolean z10) throws XMLStreamException {
        BasicStreamReader basicStreamReader;
        char nextCharFromCurrent;
        int i10 = 0;
        while (true) {
            int i11 = this.mInputPtr;
            if (i11 >= this.mInputEnd) {
                basicStreamReader = this;
                basicStreamReader.verifyLimit("Text size", this.mConfig.getMaxTextLength(), i10);
                nextCharFromCurrent = getNextCharFromCurrent(str);
            } else {
                basicStreamReader = this;
                char[] cArr = basicStreamReader.mInputBuffer;
                basicStreamReader.mInputPtr = i11 + 1;
                nextCharFromCurrent = cArr[i11];
            }
            if (nextCharFromCurrent < ' ') {
                if (nextCharFromCurrent == '\n' || nextCharFromCurrent == '\r') {
                    skipCRLF(nextCharFromCurrent);
                } else if (nextCharFromCurrent != '\t') {
                    throwInvalidSpace(nextCharFromCurrent);
                }
            } else if (nextCharFromCurrent == c10) {
                char nextChar = getNextChar(str);
                if (nextChar == c10) {
                    nextChar = getNextChar(str);
                    if (nextChar == '>') {
                        return;
                    }
                    if (z10) {
                        throwParseError("String '--' not allowed in comment (missing '>'?)");
                    }
                    while (nextChar == c10) {
                        int i12 = basicStreamReader.mInputPtr;
                        if (i12 < basicStreamReader.mInputEnd) {
                            char[] cArr2 = basicStreamReader.mInputBuffer;
                            basicStreamReader.mInputPtr = i12 + 1;
                            nextChar = cArr2[i12];
                        } else {
                            nextChar = getNextCharFromCurrent(str);
                        }
                    }
                    if (nextChar == '>') {
                        return;
                    }
                }
                if (nextChar < ' ') {
                    if (nextChar == '\n' || nextChar == '\r') {
                        skipCRLF(nextChar);
                    } else if (nextChar != '\t') {
                        throwInvalidSpace(nextChar);
                    }
                }
            }
            i10++;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:48:0x00da  */
    /* JADX WARN: Code duplicated, block: B:50:0x00ed A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:51:0x00ee  */
    /* JADX WARN: Code duplicated, block: B:53:0x00f3  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r11v0, types: [com.ctc.wstx.io.WstxInputData, com.ctc.wstx.sr.BasicStreamReader, com.ctc.wstx.sr.StreamScanner] */
    /* JADX WARN: Type inference failed for: r5v0 */
    /* JADX WARN: Type inference failed for: r5v1, types: [int] */
    /* JADX WARN: Type inference failed for: r5v10 */
    /* JADX WARN: Type inference failed for: r5v11 */
    /* JADX WARN: Type inference failed for: r5v2, types: [int] */
    /* JADX WARN: Type inference failed for: r5v5, types: [char, int] */
    /* JADX WARN: Type inference failed for: r5v6 */
    /* JADX WARN: Type inference failed for: r5v7, types: [int] */
    /* JADX WARN: Type inference failed for: r5v8, types: [int] */
    /* JADX WARN: Type inference failed for: r5v9, types: [int] */
    private int skipToken() throws XMLStreamException {
        char nextCharFromCurrent;
        char cSkipTokenText = 0;
        cSkipTokenText = 0;
        cSkipTokenText = 0;
        switch (this.mCurrToken) {
            case 3:
                while (true) {
                    int i10 = this.mInputPtr;
                    if (i10 < this.mInputEnd) {
                        char[] cArr = this.mInputBuffer;
                        this.mInputPtr = i10 + 1;
                        nextCharFromCurrent = cArr[i10];
                    } else {
                        nextCharFromCurrent = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_PROC_INSTR);
                    }
                    if (nextCharFromCurrent == '?') {
                        do {
                            int i11 = this.mInputPtr;
                            if (i11 < this.mInputEnd) {
                                char[] cArr2 = this.mInputBuffer;
                                this.mInputPtr = i11 + 1;
                                nextCharFromCurrent = cArr2[i11];
                            } else {
                                nextCharFromCurrent = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_PROC_INSTR);
                            }
                        } while (nextCharFromCurrent == '?');
                        if (nextCharFromCurrent == '>') {
                            break;
                        }
                    }
                    if (nextCharFromCurrent < ' ') {
                        if (nextCharFromCurrent == '\n' || nextCharFromCurrent == '\r') {
                            skipCRLF(nextCharFromCurrent);
                        } else if (nextCharFromCurrent != '\t') {
                            throwInvalidSpace(nextCharFromCurrent);
                        }
                    }
                }
                if (cSkipTokenText < 1) {
                    this.mTokenInputRow = this.mCurrInputRow;
                    long j = this.mCurrInputProcessed;
                    int i12 = this.mInputPtr;
                    this.mTokenInputTotal = (j + ((long) i12)) - 1;
                    this.mTokenInputCol = (i12 - this.mCurrInputRowStart) - 1;
                    return cSkipTokenText;
                }
                this.mTokenInputRow = this.mCurrInputRow;
                long j10 = this.mCurrInputProcessed;
                int i13 = this.mInputPtr;
                this.mTokenInputTotal = j10 + ((long) i13);
                this.mTokenInputCol = i13 - this.mCurrInputRowStart;
                if (cSkipTokenText < 0) {
                    return cSkipTokenText;
                }
                return getNext();
            case 4:
                cSkipTokenText = skipTokenText(getNext());
                if (this.mCfgCoalesceText) {
                    cSkipTokenText = skipCoalescedText(cSkipTokenText);
                }
                if (cSkipTokenText < 1) {
                    this.mTokenInputRow = this.mCurrInputRow;
                    long j11 = this.mCurrInputProcessed;
                    int i14 = this.mInputPtr;
                    this.mTokenInputTotal = (j11 + ((long) i14)) - 1;
                    this.mTokenInputCol = (i14 - this.mCurrInputRowStart) - 1;
                    return cSkipTokenText;
                }
                this.mTokenInputRow = this.mCurrInputRow;
                long j12 = this.mCurrInputProcessed;
                int i15 = this.mInputPtr;
                this.mTokenInputTotal = j12 + ((long) i15);
                this.mTokenInputCol = i15 - this.mCurrInputRowStart;
                if (cSkipTokenText < 0) {
                    return cSkipTokenText;
                }
                return getNext();
            case 5:
                skipCommentOrCData(ParsingErrorMsgs.SUFFIX_IN_COMMENT, '-', true);
                if (cSkipTokenText < 1) {
                    this.mTokenInputRow = this.mCurrInputRow;
                    long j13 = this.mCurrInputProcessed;
                    int i16 = this.mInputPtr;
                    this.mTokenInputTotal = (j13 + ((long) i16)) - 1;
                    this.mTokenInputCol = (i16 - this.mCurrInputRowStart) - 1;
                    return cSkipTokenText;
                }
                this.mTokenInputRow = this.mCurrInputRow;
                long j14 = this.mCurrInputProcessed;
                int i17 = this.mInputPtr;
                this.mTokenInputTotal = j14 + ((long) i17);
                this.mTokenInputCol = i17 - this.mCurrInputRowStart;
                if (cSkipTokenText < 0) {
                    return cSkipTokenText;
                }
                return getNext();
            case 6:
                while (true) {
                    int i18 = this.mInputPtr;
                    if (i18 < this.mInputEnd) {
                        char[] cArr3 = this.mInputBuffer;
                        this.mInputPtr = i18 + 1;
                        cSkipTokenText = cArr3[i18];
                        if (cSkipTokenText > 32) {
                            break;
                        }
                        if (cSkipTokenText == 10 || cSkipTokenText == 13) {
                            skipCRLF(cSkipTokenText);
                        } else if (cSkipTokenText != 32 && cSkipTokenText != 9) {
                            throwInvalidSpace(cSkipTokenText);
                        }
                    } else if (!loadMore()) {
                        cSkipTokenText = -1;
                        break;
                    }
                }
                if (cSkipTokenText < 1) {
                    this.mTokenInputRow = this.mCurrInputRow;
                    long j15 = this.mCurrInputProcessed;
                    int i19 = this.mInputPtr;
                    this.mTokenInputTotal = (j15 + ((long) i19)) - 1;
                    this.mTokenInputCol = (i19 - this.mCurrInputRowStart) - 1;
                    return cSkipTokenText;
                }
                this.mTokenInputRow = this.mCurrInputRow;
                long j16 = this.mCurrInputProcessed;
                int i110 = this.mInputPtr;
                this.mTokenInputTotal = j16 + ((long) i110);
                this.mTokenInputCol = i110 - this.mCurrInputRowStart;
                if (cSkipTokenText < 0) {
                    return cSkipTokenText;
                }
                return getNext();
            case 7:
            case 8:
            case 9:
            case 14:
            case 15:
                throw new IllegalStateException("skipToken() called when current token is " + tokenTypeDesc(this.mCurrToken));
            case 10:
            case 13:
            default:
                throw new IllegalStateException("Internal error: unexpected token " + tokenTypeDesc(this.mCurrToken));
            case 11:
                finishDTD(false);
                if (cSkipTokenText < 1) {
                    this.mTokenInputRow = this.mCurrInputRow;
                    long j17 = this.mCurrInputProcessed;
                    int i111 = this.mInputPtr;
                    this.mTokenInputTotal = (j17 + ((long) i111)) - 1;
                    this.mTokenInputCol = (i111 - this.mCurrInputRowStart) - 1;
                    return cSkipTokenText;
                }
                this.mTokenInputRow = this.mCurrInputRow;
                long j18 = this.mCurrInputProcessed;
                int i112 = this.mInputPtr;
                this.mTokenInputTotal = j18 + ((long) i112);
                this.mTokenInputCol = i112 - this.mCurrInputRowStart;
                if (cSkipTokenText < 0) {
                    return cSkipTokenText;
                }
                return getNext();
            case 12:
                if (this.mTokenState <= 2) {
                    skipCommentOrCData(ParsingErrorMsgs.SUFFIX_IN_CDATA, ']', false);
                }
                cSkipTokenText = getNext();
                if (this.mCfgCoalesceText) {
                    cSkipTokenText = skipCoalescedText(cSkipTokenText);
                }
                if (cSkipTokenText < 1) {
                    this.mTokenInputRow = this.mCurrInputRow;
                    long j19 = this.mCurrInputProcessed;
                    int i113 = this.mInputPtr;
                    this.mTokenInputTotal = (j19 + ((long) i113)) - 1;
                    this.mTokenInputCol = (i113 - this.mCurrInputRowStart) - 1;
                    return cSkipTokenText;
                }
                this.mTokenInputRow = this.mCurrInputRow;
                long j110 = this.mCurrInputProcessed;
                int i114 = this.mInputPtr;
                this.mTokenInputTotal = j110 + ((long) i114);
                this.mTokenInputCol = i114 - this.mCurrInputRowStart;
                if (cSkipTokenText < 0) {
                    return cSkipTokenText;
                }
                return getNext();
        }
    }

    /*  JADX ERROR: JadxRuntimeException in pass: InitCodeVariables
        jadx.core.utils.exceptions.JadxRuntimeException: Several immutable types in one variable: [int, char], vars: [r8v0 ??, r8v1 ??, r8v6 ??, r8v5 ??, r8v7 ??]
        	at jadx.core.dex.visitors.InitCodeVariables.setCodeVarType(InitCodeVariables.java:107)
        	at jadx.core.dex.visitors.InitCodeVariables.setCodeVar(InitCodeVariables.java:83)
        	at jadx.core.dex.visitors.InitCodeVariables.initCodeVar(InitCodeVariables.java:74)
        	at jadx.core.dex.visitors.InitCodeVariables.initCodeVar(InitCodeVariables.java:57)
        	at jadx.core.dex.visitors.InitCodeVariables.initCodeVars(InitCodeVariables.java:45)
        	at jadx.core.dex.visitors.InitCodeVariables.visit(InitCodeVariables.java:29)
        */
    private int skipTokenText(
    /*  JADX ERROR: JadxRuntimeException in pass: InitCodeVariables
        jadx.core.utils.exceptions.JadxRuntimeException: Several immutable types in one variable: [int, char], vars: [r8v0 ??, r8v1 ??, r8v6 ??, r8v5 ??, r8v7 ??]
        	at jadx.core.dex.visitors.InitCodeVariables.setCodeVarType(InitCodeVariables.java:107)
        	at jadx.core.dex.visitors.InitCodeVariables.setCodeVar(InitCodeVariables.java:83)
        	at jadx.core.dex.visitors.InitCodeVariables.initCodeVar(InitCodeVariables.java:74)
        	at jadx.core.dex.visitors.InitCodeVariables.initCodeVar(InitCodeVariables.java:57)
        	at jadx.core.dex.visitors.InitCodeVariables.initCodeVars(InitCodeVariables.java:45)
        */
    /*  JADX ERROR: Method generation error
        jadx.core.utils.exceptions.JadxRuntimeException: Code variable not set in r8v0 ??
        	at jadx.core.dex.instructions.args.SSAVar.getCodeVar(SSAVar.java:236)
        	at jadx.core.codegen.MethodGen.addMethodArguments(MethodGen.java:216)
        	at jadx.core.codegen.MethodGen.addDefinition(MethodGen.java:151)
        	at jadx.core.codegen.ClassGen.addMethodCode(ClassGen.java:415)
        	at jadx.core.codegen.ClassGen.addMethod(ClassGen.java:345)
        	at jadx.core.codegen.ClassGen.lambda$addInnerClsAndMethods$3(ClassGen.java:299)
        	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(ForEachOps.java:184)
        	at java.base/java.util.ArrayList.forEach(ArrayList.java:1596)
        	at java.base/java.util.stream.SortedOps$RefSortingSink.end(SortedOps.java:395)
        	at java.base/java.util.stream.Sink$ChainedReference.end(Sink.java:261)
        */

    private void startDTD() throws XMLStreamException {
        this.mTextBuffer.resetInitialized();
        char nextInCurrAfterWS = getNextInCurrAfterWS(ParsingErrorMsgs.SUFFIX_IN_DTD);
        String strCheckKeyword = null;
        if (this.mCfgNsEnabled) {
            String localName = parseLocalName(nextInCurrAfterWS);
            char nextChar = getNextChar(ParsingErrorMsgs.SUFFIX_IN_DTD);
            if (nextChar == ':') {
                this.mRootPrefix = localName;
                this.mRootLName = parseLocalName(getNextChar(ParsingErrorMsgs.SUFFIX_EOF_EXP_NAME));
            } else if (nextChar <= ' ' || nextChar == '[' || nextChar == '>') {
                this.mInputPtr--;
                this.mRootPrefix = null;
                this.mRootLName = localName;
            } else {
                throwUnexpectedChar(nextChar, " in DOCTYPE declaration; expected '[' or white space.");
            }
        } else {
            this.mRootLName = parseFullName(nextInCurrAfterWS);
            this.mRootPrefix = null;
        }
        char nextInCurrAfterWS2 = getNextInCurrAfterWS(ParsingErrorMsgs.SUFFIX_IN_DTD);
        if (nextInCurrAfterWS2 != '[' && nextInCurrAfterWS2 != '>') {
            if (nextInCurrAfterWS2 == 'P') {
                strCheckKeyword = checkKeyword(getNextChar(ParsingErrorMsgs.SUFFIX_IN_DTD), "UBLIC");
                if (strCheckKeyword != null) {
                    strCheckKeyword = "P".concat(strCheckKeyword);
                } else {
                    if (!skipWS(getNextChar(ParsingErrorMsgs.SUFFIX_IN_DTD))) {
                        throwUnexpectedChar(nextInCurrAfterWS2, " in DOCTYPE declaration; expected a space between PUBLIC keyword and public id");
                    }
                    char nextCharFromCurrent = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_DTD);
                    if (nextCharFromCurrent != '\"' && nextCharFromCurrent != '\'') {
                        throwUnexpectedChar(nextCharFromCurrent, " in DOCTYPE declaration; expected a public identifier.");
                    }
                    String publicId = parsePublicId(nextCharFromCurrent, ParsingErrorMsgs.SUFFIX_IN_DTD);
                    this.mDtdPublicId = publicId;
                    publicId.getClass();
                    if (!skipWS(getNextChar(ParsingErrorMsgs.SUFFIX_IN_DTD))) {
                        throwUnexpectedChar(nextCharFromCurrent, " in DOCTYPE declaration; expected a space between public and system identifiers");
                    }
                    char nextCharFromCurrent2 = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_DTD);
                    if (nextCharFromCurrent2 != '\"' && nextCharFromCurrent2 != '\'') {
                        throwParseError(" in DOCTYPE declaration; expected a system identifier.");
                    }
                    String systemId = parseSystemId(nextCharFromCurrent2, this.mNormalizeLFs, ParsingErrorMsgs.SUFFIX_IN_DTD);
                    this.mDtdSystemId = systemId;
                    systemId.length();
                }
            } else if (nextInCurrAfterWS2 == 'S') {
                this.mDtdPublicId = null;
                String strCheckKeyword2 = checkKeyword(getNextChar(ParsingErrorMsgs.SUFFIX_IN_DTD), "YSTEM");
                if (strCheckKeyword2 != null) {
                    strCheckKeyword = "S".concat(strCheckKeyword2);
                } else {
                    char nextInCurrAfterWS3 = getNextInCurrAfterWS(ParsingErrorMsgs.SUFFIX_IN_DTD);
                    if (nextInCurrAfterWS3 != '\"' && nextInCurrAfterWS3 != '\'') {
                        throwUnexpectedChar(nextInCurrAfterWS3, " in DOCTYPE declaration; expected a system identifier.");
                    }
                    String systemId2 = parseSystemId(nextInCurrAfterWS3, this.mNormalizeLFs, ParsingErrorMsgs.SUFFIX_IN_DTD);
                    this.mDtdSystemId = systemId2;
                    if (systemId2.length() == 0) {
                        this.mDtdSystemId = null;
                    }
                    strCheckKeyword = strCheckKeyword2;
                }
            } else if (isNameStartChar(nextInCurrAfterWS2)) {
                this.mInputPtr--;
                strCheckKeyword = checkKeyword(nextInCurrAfterWS2, "SYSTEM");
            } else {
                throwUnexpectedChar(nextInCurrAfterWS2, " in DOCTYPE declaration; expected keywords 'PUBLIC' or 'SYSTEM'.");
            }
            if (strCheckKeyword != null) {
                throwParseError("Unexpected keyword '" + strCheckKeyword + "'; expected 'PUBLIC' or 'SYSTEM'");
            }
            nextInCurrAfterWS2 = getNextInCurrAfterWS(ParsingErrorMsgs.SUFFIX_IN_DTD);
        }
        if (nextInCurrAfterWS2 != '[' && nextInCurrAfterWS2 != '>') {
            throwUnexpectedChar(nextInCurrAfterWS2, " in DOCTYPE declaration; expected closing '>'.");
        }
        this.mInputPtr--;
        this.mTokenState = 1;
    }

    private void throwNotTextXxx(int i10) {
        throw new IllegalStateException("getTextXxx() methods can not be called on " + tokenTypeDesc(i10));
    }

    private void throwNotTextual(int i10) {
        throw new IllegalStateException("Not a textual event (" + tokenTypeDesc(i10) + ")");
    }

    public TypedXMLStreamException _constructTypeException(String str, String str2) {
        return new TypedXMLStreamException(str2, str, getStartLocation());
    }

    public XMLStreamException _constructUnexpectedInTyped(int i10) {
        if (i10 == 1) {
            return _constructTypeException("Element content can not contain child START_ELEMENT when using Typed Access methods", null);
        }
        return _constructTypeException("Expected a text token, got " + tokenTypeDesc(i10), null);
    }

    public void checkCData() throws XMLStreamException {
        String strCheckKeyword = checkKeyword(getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_CDATA), "CDATA");
        if (strCheckKeyword != null) {
            throwParseError("Unrecognized XML directive '" + strCheckKeyword + "'; expected 'CDATA'.");
        }
        char nextCharFromCurrent = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_CDATA);
        if (nextCharFromCurrent != '[') {
            throwUnexpectedChar(nextCharFromCurrent, "expected '[' after '<![CDATA'");
        }
    }

    public String checkKeyword(char c10, String str) throws XMLStreamException {
        char c11;
        int length = str.length();
        int i10 = 0;
        while (str.charAt(i10) == c10 && (i10 = i10 + 1) < length) {
            int i11 = this.mInputPtr;
            if (i11 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i11 + 1;
                c10 = cArr[i11];
            } else {
                int next = getNext();
                if (next < 0) {
                    break;
                }
                c10 = (char) next;
            }
        }
        if (i10 == length) {
            int iPeekNext = peekNext();
            if (iPeekNext < 0) {
                return null;
            }
            if (!isNameChar((char) iPeekNext) && iPeekNext != 58) {
                return null;
            }
        }
        StringBuilder sb2 = new StringBuilder(str.length() + 16);
        sb2.append(str.substring(0, i10));
        if (i10 < length) {
            sb2.append(c10);
        }
        while (true) {
            int i12 = this.mInputPtr;
            if (i12 < this.mInputEnd) {
                char[] cArr2 = this.mInputBuffer;
                this.mInputPtr = i12 + 1;
                c11 = cArr2[i12];
            } else {
                int next2 = getNext();
                if (next2 < 0) {
                    break;
                }
                c11 = (char) next2;
            }
            if (!isNameChar(c11)) {
                this.mInputPtr--;
                break;
            }
            sb2.append(c11);
        }
        return sb2.toString();
    }

    @Override // javax.xml.stream.XMLStreamReader
    public void close() throws XMLStreamException {
        if (this.mParseState != 4) {
            this.mParseState = 4;
            if (this.mCurrToken != 8) {
                this.mSecondaryToken = 8;
                this.mCurrToken = 8;
                if (this.mSymbols.isDirty()) {
                    this.mOwner.updateSymbolTable(this.mSymbols);
                }
            }
            closeAllInput(false);
            this.mTextBuffer.recycle(true);
        }
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public void closeCompletely() throws XMLStreamException {
        closeAllInput(true);
    }

    public void ensureFinishToken() throws XMLStreamException {
        if (this.mTokenState < this.mStTextThreshold) {
            finishToken(false);
        }
    }

    @Override // com.ctc.wstx.sr.StreamScanner
    public EntityDecl findEntity(String str, Object obj) throws XMLStreamException {
        Map<String, EntityDecl> map;
        EntityDecl entityDeclFindCustomInternalEntity = this.mConfig.findCustomInternalEntity(str);
        if (entityDeclFindCustomInternalEntity == null && (map = this.mGeneralEntities) != null) {
            entityDeclFindCustomInternalEntity = map.get(str);
        }
        if (this.mDocStandalone == 1 && entityDeclFindCustomInternalEntity != null && entityDeclFindCustomInternalEntity.wasDeclaredExternally()) {
            throwParseError(ErrorConsts.ERR_WF_ENTITY_EXT_DECLARED, entityDeclFindCustomInternalEntity.getName(), null);
        }
        return entityDeclFindCustomInternalEntity;
    }

    public void finishDTD(boolean z10) throws XMLStreamException {
        char nextChar = getNextChar(ParsingErrorMsgs.SUFFIX_IN_DTD);
        if (nextChar == '[') {
            if (z10) {
                ((BranchingReaderSource) this.mInput).startBranch(this.mTextBuffer, this.mInputPtr, this.mNormalizeLFs);
            }
            try {
                MinimalDTDReader.skipInternalSubset(this, this.mInput, this.mConfig);
                if (z10) {
                    ((BranchingReaderSource) this.mInput).endBranch(this.mInputPtr - 1);
                }
                nextChar = getNextCharAfterWS(ParsingErrorMsgs.SUFFIX_IN_DTD_INTERNAL);
            } catch (Throwable th2) {
                if (z10) {
                    ((BranchingReaderSource) this.mInput).endBranch(this.mInputPtr - 1);
                }
                throw th2;
            }
        }
        if (nextChar != '>') {
            throwUnexpectedChar(nextChar, "; expected '>' to finish DOCTYPE declaration.");
        }
    }

    public void finishToken(boolean z10) throws XMLStreamException {
        int i10 = this.mCurrToken;
        switch (i10) {
            case 1:
            case 2:
            case 7:
            case 8:
            case 9:
            case 14:
            case 15:
                throw new IllegalStateException("finishToken() called when current token is " + tokenTypeDesc(this.mCurrToken));
            case 3:
                readPI();
                this.mTokenState = 4;
                return;
            case 4:
                if (!this.mCfgCoalesceText) {
                    if (readTextSecondary(this.mShortestTextSegment, z10)) {
                        this.mTokenState = 3;
                        return;
                    } else {
                        this.mTokenState = 2;
                        return;
                    }
                }
                if (this.mTokenState == 3) {
                    int i11 = this.mInputPtr;
                    if (i11 + 1 < this.mInputEnd && this.mInputBuffer[i11 + 1] != '!') {
                        this.mTokenState = 4;
                        return;
                    }
                }
                readCoalescedText(i10, z10);
                return;
            case 5:
                readComment();
                this.mTokenState = 4;
                return;
            case 6:
                readSpaceSecondary(this.mParseState != 1);
                this.mTokenState = 4;
                return;
            case 10:
            case 13:
            default:
                throw new IllegalStateException("Internal error: unexpected token " + tokenTypeDesc(this.mCurrToken));
            case 11:
                try {
                    finishDTD(true);
                    return;
                } finally {
                    this.mTokenState = 4;
                }
            case 12:
                if (this.mCfgCoalesceText) {
                    readCoalescedText(i10, z10);
                    return;
                } else if (readCDataSecondary(NetworkUtil.UNAVAILABLE)) {
                    this.mTokenState = 3;
                    return;
                } else {
                    this.mTokenState = 2;
                    return;
                }
        }
    }

    public void fireSaxCharacterEvents(ContentHandler contentHandler) throws XMLStreamException, SAXException {
        if (contentHandler != null) {
            XMLStreamException xMLStreamException = this.mPendingException;
            if (xMLStreamException != null) {
                this.mPendingException = null;
                throw xMLStreamException;
            }
            if (this.mTokenState < this.mStTextThreshold) {
                finishToken(false);
            }
            this.mTextBuffer.fireSaxCharacterEvents(contentHandler);
        }
    }

    public void fireSaxCommentEvent(LexicalHandler lexicalHandler) throws XMLStreamException, SAXException {
        if (lexicalHandler != null) {
            if (this.mTokenState < this.mStTextThreshold) {
                finishToken(false);
            }
            this.mTextBuffer.fireSaxCommentEvent(lexicalHandler);
        }
    }

    public void fireSaxEndElement(ContentHandler contentHandler) throws SAXException {
        if (contentHandler != null) {
            String nsURI = this.mElementStack.getNsURI();
            if (nsURI == null) {
                nsURI = "";
            }
            contentHandler.endElement(nsURI, this.mElementStack.getLocalName(), getPrefixedName());
            int currentNsCount = this.mElementStack.getCurrentNsCount();
            for (int i10 = 0; i10 < currentNsCount; i10++) {
                String localNsPrefix = this.mElementStack.getLocalNsPrefix(i10);
                if (localNsPrefix == null) {
                    localNsPrefix = "";
                }
                contentHandler.endPrefixMapping(localNsPrefix);
            }
        }
    }

    public void fireSaxPIEvent(ContentHandler contentHandler) throws XMLStreamException, SAXException {
        if (contentHandler != null) {
            if (this.mTokenState < this.mStTextThreshold) {
                finishToken(false);
            }
            contentHandler.processingInstruction(this.mCurrName, this.mTextBuffer.contentsAsString());
        }
    }

    public void fireSaxSpaceEvents(ContentHandler contentHandler) throws XMLStreamException, SAXException {
        if (contentHandler != null) {
            if (this.mTokenState < this.mStTextThreshold) {
                finishToken(false);
            }
            this.mTextBuffer.fireSaxSpaceEvents(contentHandler);
        }
    }

    public void fireSaxStartElement(ContentHandler contentHandler, Attributes attributes) throws SAXException {
        if (contentHandler != null) {
            int currentNsCount = this.mElementStack.getCurrentNsCount();
            int i10 = 0;
            while (true) {
                String str = "";
                if (i10 >= currentNsCount) {
                    break;
                }
                String localNsPrefix = this.mElementStack.getLocalNsPrefix(i10);
                String localNsURI = this.mElementStack.getLocalNsURI(i10);
                if (localNsPrefix != null) {
                    str = localNsPrefix;
                }
                contentHandler.startPrefixMapping(str, localNsURI);
                i10++;
            }
            String nsURI = this.mElementStack.getNsURI();
            contentHandler.startElement(nsURI != null ? nsURI : "", this.mElementStack.getLocalName(), getPrefixedName(), attributes);
        }
    }

    @Override // com.ctc.wstx.sr.StreamReaderImpl
    public AttributeCollector getAttributeCollector() {
        return this.mAttrCollector;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public int getAttributeCount() {
        if (this.mCurrToken == 1) {
            return this.mAttrCollector.getCount();
        }
        throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_STELEM);
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public AttributeInfo getAttributeInfo() throws XMLStreamException {
        if (this.mCurrToken == 1) {
            return this.mElementStack;
        }
        throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_STELEM);
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getAttributeLocalName(int i10) {
        if (this.mCurrToken == 1) {
            return this.mAttrCollector.getLocalName(i10);
        }
        throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_STELEM);
    }

    @Override // javax.xml.stream.XMLStreamReader
    public QName getAttributeName(int i10) {
        if (this.mCurrToken == 1) {
            return this.mAttrCollector.getQName(i10);
        }
        throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_STELEM);
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getAttributeNamespace(int i10) {
        if (this.mCurrToken != 1) {
            throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_STELEM);
        }
        String uri = this.mAttrCollector.getURI(i10);
        return uri == null ? "" : uri;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getAttributePrefix(int i10) {
        if (this.mCurrToken != 1) {
            throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_STELEM);
        }
        String prefix = this.mAttrCollector.getPrefix(i10);
        return prefix == null ? "" : prefix;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getAttributeType(int i10) {
        if (this.mCurrToken == 1) {
            return this.mElementStack.getAttributeType(i10);
        }
        throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_STELEM);
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getAttributeValue(int i10) {
        if (this.mCurrToken == 1) {
            return this.mAttrCollector.getValue(i10);
        }
        throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_STELEM);
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getAttributeValue(String str, String str2) {
        if (this.mCurrToken == 1) {
            return str == null ? this.mAttrCollector.getValueByLocalName(str2) : this.mAttrCollector.getValue(str, str2);
        }
        throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_STELEM);
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getCharacterEncodingScheme() {
        return this.mDocXmlEncoding;
    }

    @Override // com.ctc.wstx.sr.StreamReaderImpl
    public EntityDecl getCurrentEntityDecl() {
        return this.mCurrEntity;
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public DTDInfo getDTDInfo() throws XMLStreamException {
        if (this.mCurrToken != 11) {
            return null;
        }
        if (this.mTokenState < 3) {
            finishToken(false);
        }
        return this;
    }

    @Override // org.codehaus.stax2.DTDInfo
    public String getDTDInternalSubset() {
        if (this.mCurrToken != 11) {
            return null;
        }
        return this.mTextBuffer.contentsAsString();
    }

    @Override // org.codehaus.stax2.DTDInfo
    public String getDTDPublicId() {
        return this.mDtdPublicId;
    }

    @Override // org.codehaus.stax2.DTDInfo
    public String getDTDRootName() {
        if (this.mRootPrefix == null) {
            return this.mRootLName;
        }
        return this.mRootPrefix + ":" + this.mRootLName;
    }

    @Override // org.codehaus.stax2.DTDInfo
    public String getDTDSystemId() {
        return this.mDtdSystemId;
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public int getDepth() {
        return this.mElementStack.getDepth();
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getElementText() throws XMLStreamException {
        if (this.mCurrToken != 1) {
            throwParseError(ErrorConsts.ERR_STATE_NOT_STELEM, null, null);
        }
        if (this.mStEmptyElem) {
            this.mStEmptyElem = false;
            this.mCurrToken = 2;
            return "";
        }
        while (true) {
            int next = next();
            if (next == 2) {
                return "";
            }
            if (next != 5 && next != 3) {
                if (((1 << next) & MASK_GET_ELEMENT_TEXT) == 0) {
                    throw _constructUnexpectedInTyped(next);
                }
                if (this.mTokenState < 4) {
                    readCoalescedText(this.mCurrToken, false);
                }
                int i10 = this.mInputPtr;
                if (i10 + 1 < this.mInputEnd) {
                    char[] cArr = this.mInputBuffer;
                    if (cArr[i10] == '<' && cArr[i10 + 1] == '/') {
                        this.mInputPtr = i10 + 2;
                        this.mCurrToken = 2;
                        String strContentsAsString = this.mTextBuffer.contentsAsString();
                        readEndElem();
                        return strContentsAsString;
                    }
                }
                StringBuilder sbContentsAsStringBuilder = this.mTextBuffer.contentsAsStringBuilder((this.mTextBuffer.size() >> 1) + 1);
                while (true) {
                    int next2 = next();
                    if (next2 == 2) {
                        return sbContentsAsStringBuilder.toString();
                    }
                    if (((1 << next2) & MASK_GET_ELEMENT_TEXT) != 0) {
                        if (this.mTokenState < this.mStTextThreshold) {
                            finishToken(false);
                        }
                        verifyLimit("Text size", this.mConfig.getMaxTextLength(), sbContentsAsStringBuilder.length());
                        this.mTextBuffer.contentsToStringBuilder(sbContentsAsStringBuilder);
                    } else if (next2 != 5 && next2 != 3) {
                        throw _constructUnexpectedInTyped(next2);
                    }
                }
            }
        }
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getEncoding() {
        return this.mDocInputEncoding;
    }

    @Override // org.codehaus.stax2.LocationInfo
    public final XMLStreamLocation2 getEndLocation() throws XMLStreamException {
        if (this.mTokenState < this.mStTextThreshold) {
            finishToken(false);
        }
        return getCurrentLocation();
    }

    @Override // org.codehaus.stax2.LocationInfo
    public long getEndingByteOffset() throws XMLStreamException {
        return -1L;
    }

    @Override // org.codehaus.stax2.LocationInfo
    public long getEndingCharOffset() throws XMLStreamException {
        if (this.mTokenState < this.mStTextThreshold) {
            finishToken(false);
        }
        return this.mCurrInputProcessed + ((long) this.mInputPtr);
    }

    @Override // javax.xml.stream.XMLStreamReader
    public int getEventType() {
        int i10 = this.mCurrToken;
        if (i10 != 12) {
            return i10;
        }
        if (this.mCfgCoalesceText || this.mCfgReportTextAsChars) {
            return 4;
        }
        return i10;
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    @Deprecated
    public Object getFeature(String str) {
        throw new IllegalArgumentException(MessageFormat.format(ErrorConsts.ERR_UNKNOWN_FEATURE, str));
    }

    @Override // com.ctc.wstx.sr.StreamReaderImpl
    public InputElementStack getInputElementStack() {
        return this.mElementStack;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getLocalName() {
        int i10 = this.mCurrToken;
        if (i10 == 1 || i10 == 2) {
            return this.mElementStack.getLocalName();
        }
        if (i10 != 9) {
            throw new IllegalStateException("Current state not START_ELEMENT, END_ELEMENT or ENTITY_REFERENCE");
        }
        EntityDecl entityDecl = this.mCurrEntity;
        return entityDecl == null ? this.mCurrName : entityDecl.getName();
    }

    @Override // com.ctc.wstx.sr.StreamScanner, com.ctc.wstx.sr.InputProblemReporter
    public final Location getLocation() {
        return getStartLocation();
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public final LocationInfo getLocationInfo() {
        return this;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public QName getName() {
        int i10 = this.mCurrToken;
        if (i10 == 1 || i10 == 2) {
            return this.mElementStack.getCurrentElementName();
        }
        throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_ELEM);
    }

    @Override // javax.xml.stream.XMLStreamReader
    public NamespaceContext getNamespaceContext() {
        return this.mElementStack;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public int getNamespaceCount() {
        int i10 = this.mCurrToken;
        if (i10 == 1 || i10 == 2) {
            return this.mElementStack.getCurrentNsCount();
        }
        throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_ELEM);
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getNamespacePrefix(int i10) {
        int i11 = this.mCurrToken;
        if (i11 != 1 && i11 != 2) {
            throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_ELEM);
        }
        String localNsPrefix = this.mElementStack.getLocalNsPrefix(i10);
        if (localNsPrefix != null) {
            return localNsPrefix;
        }
        if (this.mReturnNullForDefaultNamespace) {
            return null;
        }
        return "";
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getNamespaceURI() {
        int i10 = this.mCurrToken;
        if (i10 != 1 && i10 != 2) {
            throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_ELEM);
        }
        String nsURI = this.mElementStack.getNsURI();
        return nsURI == null ? "" : nsURI;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getNamespaceURI(int i10) {
        int i11 = this.mCurrToken;
        if (i11 != 1 && i11 != 2) {
            throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_ELEM);
        }
        String localNsURI = this.mElementStack.getLocalNsURI(i10);
        return localNsURI == null ? "" : localNsURI;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getNamespaceURI(String str) {
        int i10 = this.mCurrToken;
        if (i10 == 1 || i10 == 2) {
            return this.mElementStack.getNamespaceURI(str);
        }
        throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_ELEM);
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public NamespaceContext getNonTransientNamespaceContext() {
        return this.mElementStack.createNonTransientNsContext(null);
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getPIData() {
        if (this.mCurrToken != 3) {
            throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_PI);
        }
        if (this.mTokenState <= 1) {
            safeFinishToken();
        }
        return this.mTextBuffer.contentsAsString();
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getPITarget() {
        if (this.mCurrToken == 3) {
            return this.mCurrName;
        }
        throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_PI);
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getPrefix() {
        int i10 = this.mCurrToken;
        if (i10 != 1 && i10 != 2) {
            throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_ELEM);
        }
        String prefix = this.mElementStack.getPrefix();
        return prefix == null ? "" : prefix;
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public String getPrefixedName() {
        int i10 = this.mCurrToken;
        if (i10 != 1 && i10 != 2) {
            if (i10 == 3) {
                return getPITarget();
            }
            if (i10 == 9) {
                return getLocalName();
            }
            if (i10 == 11) {
                return getDTDRootName();
            }
            throw new IllegalStateException("Current state not START_ELEMENT, END_ELEMENT, ENTITY_REFERENCE, PROCESSING_INSTRUCTION or DTD");
        }
        String prefix = this.mElementStack.getPrefix();
        String localName = this.mElementStack.getLocalName();
        if (prefix == null) {
            return localName;
        }
        StringBuilder sb2 = new StringBuilder(prefix.length() + localName.length() + 1);
        sb2.append(prefix);
        sb2.append(':');
        sb2.append(localName);
        return sb2.toString();
    }

    @Override // org.codehaus.stax2.DTDInfo
    public Object getProcessedDTD() {
        return null;
    }

    @Override // org.codehaus.stax2.DTDInfo
    public DTDValidationSchema getProcessedDTDSchema() {
        return null;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public Object getProperty(String str) {
        if (!WstxInputProperties.P_BASE_URL.equals(str)) {
            return this.mConfig.safeGetProperty(str);
        }
        try {
            return this.mInput.getSource();
        } catch (IOException e10) {
            throw new IllegalStateException(e10);
        }
    }

    @Override // org.codehaus.stax2.LocationInfo
    public long getStartingByteOffset() {
        return -1L;
    }

    @Override // org.codehaus.stax2.LocationInfo
    public long getStartingCharOffset() {
        return this.mTokenInputTotal;
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public int getText(Writer writer, boolean z10) throws XMLStreamException, IOException {
        int iRawContentsTo;
        int andWriteCoalesced;
        int i10 = this.mCurrToken;
        if (((1 << i10) & MASK_GET_TEXT_WITH_WRITER) == 0) {
            throwNotTextual(i10);
        }
        if (!z10) {
            if (i10 == 4) {
                iRawContentsTo = this.mTextBuffer.rawContentsTo(writer);
                this.mTextBuffer.resetWithEmpty();
                if (this.mTokenState < 3) {
                    iRawContentsTo += readAndWriteText(writer);
                }
                boolean z11 = this.mCfgCoalesceText;
                if (!z11 || this.mTokenState >= 4 || !z11) {
                    return iRawContentsTo;
                }
                andWriteCoalesced = readAndWriteCoalesced(writer, false);
            } else if (i10 == 12) {
                iRawContentsTo = this.mTextBuffer.rawContentsTo(writer);
                this.mTextBuffer.resetWithEmpty();
                if (this.mTokenState < 3) {
                    iRawContentsTo += readAndWriteCData(writer);
                }
                boolean z12 = this.mCfgCoalesceText;
                if (!z12 || this.mTokenState >= 4 || !z12) {
                    return iRawContentsTo;
                }
                andWriteCoalesced = readAndWriteCoalesced(writer, true);
            }
            return iRawContentsTo + andWriteCoalesced;
        }
        if (this.mTokenState < this.mStTextThreshold) {
            finishToken(false);
        }
        if (i10 == 9) {
            return this.mCurrEntity.getReplacementText(writer);
        }
        if (i10 != 11) {
            return this.mTextBuffer.rawContentsTo(writer);
        }
        char[] dTDInternalSubsetArray = getDTDInternalSubsetArray();
        if (dTDInternalSubsetArray == null) {
            return 0;
        }
        writer.write(dTDInternalSubsetArray);
        return dTDInternalSubsetArray.length;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getText() {
        int i10 = this.mCurrToken;
        if (((1 << i10) & MASK_GET_TEXT) == 0) {
            throwNotTextual(i10);
        }
        if (this.mTokenState < this.mStTextThreshold) {
            safeFinishToken();
        }
        if (i10 != 9) {
            return i10 == 11 ? getDTDInternalSubset() : this.mTextBuffer.contentsAsString();
        }
        EntityDecl entityDecl = this.mCurrEntity;
        if (entityDecl == null) {
            return null;
        }
        return entityDecl.getReplacementText();
    }

    @Override // javax.xml.stream.XMLStreamReader
    public int getTextCharacters(int i10, char[] cArr, int i11, int i12) {
        int i13 = this.mCurrToken;
        if (((1 << i13) & MASK_GET_TEXT_XXX) == 0) {
            throwNotTextXxx(i13);
        }
        if (this.mTokenState < this.mStTextThreshold) {
            safeFinishToken();
        }
        return this.mTextBuffer.contentsToArray(i10, cArr, i11, i12);
    }

    @Override // javax.xml.stream.XMLStreamReader
    public char[] getTextCharacters() {
        int i10 = this.mCurrToken;
        if (((1 << i10) & MASK_GET_TEXT_XXX) == 0) {
            throwNotTextXxx(i10);
        }
        if (this.mTokenState < this.mStTextThreshold) {
            safeFinishToken();
        }
        if (i10 == 9) {
            return this.mCurrEntity.getReplacementChars();
        }
        return i10 == 11 ? getDTDInternalSubsetArray() : this.mTextBuffer.getTextBuffer();
    }

    @Override // javax.xml.stream.XMLStreamReader
    public int getTextLength() {
        int i10 = this.mCurrToken;
        if (((1 << i10) & MASK_GET_TEXT_XXX) == 0) {
            throwNotTextXxx(i10);
        }
        if (this.mTokenState < this.mStTextThreshold) {
            safeFinishToken();
        }
        return this.mTextBuffer.size();
    }

    @Override // javax.xml.stream.XMLStreamReader
    public int getTextStart() {
        int i10 = this.mCurrToken;
        if (((1 << i10) & MASK_GET_TEXT_XXX) == 0) {
            throwNotTextXxx(i10);
        }
        if (this.mTokenState < this.mStTextThreshold) {
            safeFinishToken();
        }
        return this.mTextBuffer.getTextStart();
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getVersion() {
        int i10 = this.mDocXmlVersion;
        if (i10 == 256) {
            return "1.0";
        }
        if (i10 == 272) {
            return XmlConsts.XML_V_11_STR;
        }
        return null;
    }

    public int handleEOF(boolean z10) throws XMLStreamException {
        this.mSecondaryToken = 8;
        this.mCurrToken = 8;
        this.mTextBuffer.recycle(true);
        if (z10) {
            throwUnexpectedEOF(ParsingErrorMsgs.SUFFIX_IN_PROLOG);
        }
        return this.mCurrToken;
    }

    public void handleGreedyEntityProblem(WstxInputSource wstxInputSource) throws XMLStreamException {
        throwParseError("Improper GE/element nesting: entity &" + wstxInputSource.getEntityId() + " contains closing tag for <" + (this.mElementStack.isEmpty() ? "[ROOT]" : this.mElementStack.getTopElementDesc()) + ">");
    }

    @Override // com.ctc.wstx.sr.StreamScanner
    public void handleIncompleteEntityProblem(WstxInputSource wstxInputSource) throws XMLStreamException {
        throwParseError("Unexpected end of entity expansion for entity &{0}; was expecting a close tag for element <{1}>", wstxInputSource.getEntityId(), this.mElementStack.isEmpty() ? "[ROOT]" : this.mElementStack.getTopElementDesc());
    }

    public int handleMultiDocStart(int i10) {
        this.mParseState = 3;
        this.mTokenState = 4;
        this.mSecondaryToken = i10;
        return 8;
    }

    public void handleMultiDocXmlDecl() throws XMLStreamException {
        this.mDocStandalone = 0;
        this.mDocXmlEncoding = null;
        String strCheckKeyword = checkKeyword(getNextInCurrAfterWS(ParsingErrorMsgs.SUFFIX_IN_XML_DECL), "version");
        if (strCheckKeyword != null) {
            throwParseError(ErrorConsts.ERR_UNEXP_KEYWORD, strCheckKeyword, "version");
        }
        char cSkipEquals = skipEquals("version", ParsingErrorMsgs.SUFFIX_IN_XML_DECL);
        TextBuffer textBuffer = this.mTextBuffer;
        textBuffer.resetInitialized();
        parseQuoted("version", cSkipEquals, textBuffer);
        if (textBuffer.equalsString("1.0")) {
            this.mDocXmlVersion = 256;
            this.mXml11 = false;
        } else if (textBuffer.equalsString(XmlConsts.XML_V_11_STR)) {
            this.mDocXmlVersion = XmlConsts.XML_V_11;
            this.mXml11 = true;
        } else {
            this.mDocXmlVersion = 0;
            this.mXml11 = false;
            throwParseError("Unexpected xml version '" + textBuffer.toString() + "'; expected '1.0' or '1.1'");
        }
        char nextInCurrAfterWS = getNextInCurrAfterWS(ParsingErrorMsgs.SUFFIX_IN_XML_DECL);
        if (nextInCurrAfterWS != '?') {
            if (nextInCurrAfterWS == 'e') {
                String strCheckKeyword2 = checkKeyword(nextInCurrAfterWS, XmlConsts.XML_DECL_KW_ENCODING);
                if (strCheckKeyword2 != null) {
                    throwParseError(ErrorConsts.ERR_UNEXP_KEYWORD, strCheckKeyword2, XmlConsts.XML_DECL_KW_ENCODING);
                }
                char cSkipEquals2 = skipEquals(XmlConsts.XML_DECL_KW_ENCODING, ParsingErrorMsgs.SUFFIX_IN_XML_DECL);
                textBuffer.resetWithEmpty();
                parseQuoted(XmlConsts.XML_DECL_KW_ENCODING, cSkipEquals2, textBuffer);
                this.mDocXmlEncoding = textBuffer.toString();
                nextInCurrAfterWS = getNextInCurrAfterWS(ParsingErrorMsgs.SUFFIX_IN_XML_DECL);
            } else if (nextInCurrAfterWS != 's') {
                throwUnexpectedChar(nextInCurrAfterWS, " in xml declaration; expected either 'encoding' or 'standalone' pseudo-attribute");
            }
            if (nextInCurrAfterWS == 's') {
                String strCheckKeyword3 = checkKeyword(nextInCurrAfterWS, "standalone");
                if (strCheckKeyword3 != null) {
                    throwParseError(ErrorConsts.ERR_UNEXP_KEYWORD, strCheckKeyword3, "standalone");
                }
                char cSkipEquals3 = skipEquals("standalone", ParsingErrorMsgs.SUFFIX_IN_XML_DECL);
                textBuffer.resetWithEmpty();
                parseQuoted("standalone", cSkipEquals3, textBuffer);
                if (textBuffer.equalsString(XmlConsts.XML_SA_YES)) {
                    this.mDocStandalone = 1;
                } else if (textBuffer.equalsString(XmlConsts.XML_SA_NO)) {
                    this.mDocStandalone = 2;
                } else {
                    throwParseError("Unexpected xml 'standalone' pseudo-attribute value '" + textBuffer.toString() + "'; expected 'yes' or 'no'");
                }
                nextInCurrAfterWS = getNextInCurrAfterWS(ParsingErrorMsgs.SUFFIX_IN_XML_DECL);
            }
        }
        if (nextInCurrAfterWS != '?') {
            throwUnexpectedChar(nextInCurrAfterWS, " in xml declaration; expected '?>' as the end marker");
        }
        char nextCharFromCurrent = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_XML_DECL);
        if (nextCharFromCurrent != '>') {
            throwUnexpectedChar(nextCharFromCurrent, " in xml declaration; expected '>' to close the declaration");
        }
    }

    public void handleRootElem(char c10) throws XMLStreamException {
        String str;
        this.mParseState = 1;
        initValidation();
        handleStartElem(c10);
        if (this.mRootLName == null || !hasConfigFlags(32) || this.mElementStack.matches(this.mRootPrefix, this.mRootLName)) {
            return;
        }
        if (this.mRootPrefix == null) {
            str = this.mRootLName;
        } else {
            str = this.mRootPrefix + ":" + this.mRootLName;
        }
        reportValidationProblem(ErrorConsts.ERR_VLD_WRONG_ROOT, str, this.mRootLName);
    }

    @Override // com.ctc.wstx.sr.StreamScanner
    public void handleUndeclaredEntity(String str) throws XMLStreamException {
        throwParseError(this.mDocStandalone == 1 ? ErrorConsts.ERR_WF_GE_UNDECLARED_SA : ErrorConsts.ERR_WF_GE_UNDECLARED, str, null);
    }

    public final boolean hasConfigFlags(int i10) {
        return (this.mConfigFlags & i10) == i10;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public boolean hasName() {
        int i10 = this.mCurrToken;
        return i10 == 1 || i10 == 2;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public boolean hasNext() {
        return this.mCurrToken != 8 || this.mParseState == 3;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public boolean hasText() {
        return ((1 << this.mCurrToken) & MASK_GET_TEXT) != 0;
    }

    public void initValidation() throws XMLStreamException {
    }

    @Override // javax.xml.stream.XMLStreamReader
    public boolean isAttributeSpecified(int i10) {
        if (this.mCurrToken == 1) {
            return this.mAttrCollector.isSpecified(i10);
        }
        throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_STELEM);
    }

    @Override // javax.xml.stream.XMLStreamReader
    public boolean isCharacters() {
        return 4 == getEventType();
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public boolean isEmptyElement() throws XMLStreamException {
        if (this.mCurrToken == 1) {
            return this.mStEmptyElem;
        }
        return false;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public boolean isEndElement() {
        return this.mCurrToken == 2;
    }

    @Override // com.ctc.wstx.sr.StreamReaderImpl
    public boolean isNamespaceAware() {
        return this.mCfgNsEnabled;
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public boolean isPropertySupported(String str) {
        return this.mConfig.isPropertySupported(str);
    }

    @Override // javax.xml.stream.XMLStreamReader
    public boolean isStandalone() {
        return this.mDocStandalone == 1;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public boolean isStartElement() {
        return this.mCurrToken == 1;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public boolean isWhiteSpace() {
        int i10 = this.mCurrToken;
        if (i10 != 4 && i10 != 12) {
            return i10 == 6;
        }
        if (this.mTokenState < this.mStTextThreshold) {
            safeFinishToken();
        }
        if (this.mWsStatus == 0) {
            this.mWsStatus = this.mTextBuffer.isAllWhitespace() ? 1 : 2;
        }
        return this.mWsStatus == 1;
    }

    /* JADX WARN: Code duplicated, block: B:38:0x0083  */
    @Override // javax.xml.stream.XMLStreamReader
    public final int next() throws XMLStreamException {
        XMLStreamException xMLStreamException = this.mPendingException;
        if (xMLStreamException != null) {
            this.mPendingException = null;
            throw xMLStreamException;
        }
        int i10 = this.mParseState;
        if (i10 != 1) {
            if (i10 == 0) {
                nextFromProlog(true);
            } else if (i10 == 2) {
                if (nextFromProlog(false)) {
                    this.mSecondaryToken = 0;
                }
            } else {
                if (i10 != 3) {
                    if (this.mSecondaryToken != 8) {
                        throw new NoSuchElementException();
                    }
                    this.mSecondaryToken = 0;
                    return 8;
                }
                this.mCurrToken = nextFromMultiDocState();
            }
            return this.mCurrToken;
        }
        int iNextFromTree = nextFromTree();
        this.mCurrToken = iNextFromTree;
        if (this.mTokenState < this.mStTextThreshold && (!this.mCfgLazyParsing || (this.mValidateText && (iNextFromTree == 4 || iNextFromTree == 12)))) {
            finishToken(false);
        }
        if (iNextFromTree == 12) {
            if (this.mValidateText) {
                this.mElementStack.validateText(this.mTextBuffer, false);
            }
            if (this.mCfgCoalesceText || this.mCfgReportTextAsChars) {
                return 4;
            }
            this.mCurrTextLength = this.mTextBuffer.size() + this.mCurrTextLength;
            verifyLimit("Text size", this.mConfig.getMaxTextLength(), this.mCurrTextLength);
            return iNextFromTree;
        }
        if (iNextFromTree != 4) {
            if (iNextFromTree != 1 && iNextFromTree != 2) {
                return iNextFromTree;
            }
            this.mCurrTextLength = 0;
            return iNextFromTree;
        }
        if (this.mValidateText) {
            int i11 = this.mInputPtr;
            if (i11 + 1 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                if (cArr[i11] == '<' && cArr[i11 + 1] == '/') {
                    this.mElementStack.validateText(this.mTextBuffer, true);
                } else {
                    this.mElementStack.validateText(this.mTextBuffer, false);
                }
            } else {
                this.mElementStack.validateText(this.mTextBuffer, false);
            }
        }
        this.mCurrTextLength = this.mTextBuffer.size() + this.mCurrTextLength;
        verifyLimit("Text size", this.mConfig.getMaxTextLength(), this.mCurrTextLength);
        return iNextFromTree;
    }

    /* JADX WARN: Failed to find 'out' block for switch in B:4:0x0008. Please report as an issue. */
    @Override // javax.xml.stream.XMLStreamReader
    public int nextTag() throws XMLStreamException {
        while (true) {
            int next = next();
            if (next != 12) {
                switch (next) {
                    case 1:
                    case 2:
                        break;
                    case 3:
                    case 5:
                    case 6:
                        break;
                    case 4:
                        break;
                    default:
                        throwParseError("Received event " + ErrorConsts.tokenTypeDesc(next) + ", instead of START_ELEMENT or END_ELEMENT.");
                        break;
                }
                return next;
            }
            if (this.mTokenState < this.mStTextThreshold) {
                finishToken(false);
            }
            if (this.mWsStatus == 0) {
                this.mWsStatus = this.mTextBuffer.isAllWhitespace() ? 1 : 2;
            }
            if (this.mWsStatus != 1) {
                throwParseError("Received non-all-whitespace CHARACTERS or CDATA event in nextTag().");
                throwParseError("Received event " + ErrorConsts.tokenTypeDesc(next) + ", instead of START_ELEMENT or END_ELEMENT.");
            }
        }
    }

    public final void parseQuoted(String str, char c10, TextBuffer textBuffer) throws XMLStreamException {
        char nextChar;
        if (c10 != '\"' && c10 != '\'') {
            throwUnexpectedChar(c10, " in xml declaration; waited ' or \" to start a value for pseudo-attribute '" + str + "'");
        }
        char[] currentSegment = textBuffer.getCurrentSegment();
        int i10 = 0;
        while (true) {
            int i11 = this.mInputPtr;
            if (i11 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i11 + 1;
                nextChar = cArr[i11];
            } else {
                nextChar = getNextChar(ParsingErrorMsgs.SUFFIX_IN_XML_DECL);
            }
            if (nextChar == c10) {
                textBuffer.setCurrentLength(i10);
                return;
            }
            if (nextChar < ' ' || nextChar == '<') {
                if (nextChar == 0) {
                    throwNullChar();
                } else {
                    throwUnexpectedChar(nextChar, ParsingErrorMsgs.SUFFIX_IN_XML_DECL);
                }
            }
            if (i10 >= currentSegment.length) {
                currentSegment = textBuffer.finishCurrentSegment();
                i10 = 0;
            }
            currentSegment[i10] = nextChar;
            i10++;
        }
    }

    /* JADX WARN: Code duplicated, block: B:38:0x0095  */
    /* JADX WARN: Code duplicated, block: B:40:0x009b  */
    /* JADX WARN: Code duplicated, block: B:45:0x00c2  */
    /* JADX WARN: Code duplicated, block: B:48:0x00a5 A[SYNTHETIC] */
    public boolean readCDataSecondary(int i10) throws XMLStreamException {
        int i11;
        int i12;
        char[] cArr;
        int i13;
        TextBuffer textBuffer;
        char[] cArr2 = this.mInputBuffer;
        int i14 = this.mInputEnd;
        int i15 = this.mInputPtr;
        char[] currentSegment = this.mTextBuffer.getCurrentSegment();
        int currentSegmentSize = this.mTextBuffer.getCurrentSegmentSize();
        while (true) {
            if (i15 >= i14) {
                loadMore(ParsingErrorMsgs.SUFFIX_IN_CDATA);
                cArr2 = this.mInputBuffer;
                i15 = this.mInputPtr;
                i14 = this.mInputEnd;
            }
            int i16 = i15 + 1;
            char c10 = cArr2[i15];
            if (c10 < ' ') {
                if (c10 == '\n') {
                    markLF(i16);
                } else {
                    if (c10 == '\r') {
                        this.mInputPtr = i16;
                        if (!skipCRLF(c10)) {
                            if (this.mNormalizeLFs) {
                            }
                            int i17 = this.mInputPtr;
                            char[] cArr3 = this.mInputBuffer;
                            i11 = i17;
                            i12 = this.mInputEnd;
                            cArr = cArr3;
                        } else if (!this.mNormalizeLFs) {
                            int i18 = currentSegmentSize + 1;
                            currentSegment[currentSegmentSize] = c10;
                            if (i18 >= currentSegment.length) {
                                currentSegment = this.mTextBuffer.finishCurrentSegment();
                                currentSegmentSize = 0;
                            } else {
                                currentSegmentSize = i18;
                            }
                        }
                        c10 = '\n';
                        int i19 = this.mInputPtr;
                        char[] cArr4 = this.mInputBuffer;
                        i11 = i19;
                        i12 = this.mInputEnd;
                        cArr = cArr4;
                    } else if (c10 != '\t') {
                        throwInvalidSpace(c10);
                    }
                    i13 = currentSegmentSize + 1;
                    currentSegment[currentSegmentSize] = c10;
                    if (i13 >= currentSegment.length) {
                        textBuffer = this.mTextBuffer;
                        if (!this.mCfgCoalesceText) {
                            textBuffer.setCurrentLength(currentSegment.length);
                            if (textBuffer.size() >= i10) {
                                this.mInputPtr = i11;
                                return false;
                            }
                        }
                        char[] cArrFinishCurrentSegment = textBuffer.finishCurrentSegment();
                        verifyLimit("Text size", this.mConfig.getMaxTextLength(), this.mTextBuffer.size());
                        currentSegment = cArrFinishCurrentSegment;
                        currentSegmentSize = 0;
                    } else {
                        currentSegmentSize = i13;
                    }
                    cArr2 = cArr;
                    i14 = i12;
                    i15 = i11;
                }
            } else if (c10 == ']') {
                this.mInputPtr = i16;
                if (checkCDataEnd(currentSegment, currentSegmentSize)) {
                    return true;
                }
                i15 = this.mInputPtr;
                cArr2 = this.mInputBuffer;
                i14 = this.mInputEnd;
                currentSegment = this.mTextBuffer.getCurrentSegment();
                currentSegmentSize = this.mTextBuffer.getCurrentSegmentSize();
            }
            i12 = i14;
            i11 = i16;
            cArr = cArr2;
            i13 = currentSegmentSize + 1;
            currentSegment[currentSegmentSize] = c10;
            if (i13 >= currentSegment.length) {
                textBuffer = this.mTextBuffer;
                if (!this.mCfgCoalesceText) {
                    textBuffer.setCurrentLength(currentSegment.length);
                    if (textBuffer.size() >= i10) {
                        this.mInputPtr = i11;
                        return false;
                    }
                }
                char[] cArrFinishCurrentSegment2 = textBuffer.finishCurrentSegment();
                verifyLimit("Text size", this.mConfig.getMaxTextLength(), this.mTextBuffer.size());
                currentSegment = cArrFinishCurrentSegment2;
                currentSegmentSize = 0;
            } else {
                currentSegmentSize = i13;
            }
            cArr2 = cArr;
            i14 = i12;
            i15 = i11;
        }
    }

    /* JADX WARN: Code duplicated, block: B:18:0x003f  */
    /* JADX WARN: Code duplicated, block: B:20:0x0043  */
    /* JADX WARN: Code duplicated, block: B:22:0x0049  */
    /* JADX WARN: Code duplicated, block: B:25:0x0055  */
    /* JADX WARN: Code duplicated, block: B:29:0x0066  */
    /* JADX WARN: Code duplicated, block: B:32:0x0073  */
    /* JADX WARN: Code duplicated, block: B:34:0x007f  */
    /* JADX WARN: Code duplicated, block: B:38:0x0093  */
    /* JADX WARN: Code duplicated, block: B:40:0x0097 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:47:0x0099 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:48:0x005f A[SYNTHETIC] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:37:0x0088 -> B:12:0x0018). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:34:0x007f
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public void readCoalescedText(int r8, boolean r9) throws javax.xml.stream.XMLStreamException {
        /*
            r7 = this;
            r0 = 0
            r1 = 1
            r2 = 2147483647(0x7fffffff, float:NaN)
            r3 = 4
            if (r8 == r3) goto L39
            r4 = 6
            if (r8 != r4) goto Lc
            goto L39
        Lc:
            r4 = 12
            if (r8 != r4) goto L1a
            int r8 = r7.mTokenState
            r4 = 2
            if (r8 > r4) goto L18
            r7.readCDataSecondary(r2)
        L18:
            r8 = 1
            goto L3d
        L1a:
            java.lang.IllegalStateException r8 = new java.lang.IllegalStateException
            java.lang.StringBuilder r9 = new java.lang.StringBuilder
            java.lang.String r0 = "Internal error: unexpected token "
            r9.<init>(r0)
            int r0 = r7.mCurrToken
            java.lang.String r0 = r7.tokenTypeDesc(r0)
            r9.append(r0)
            java.lang.String r0 = "; expected CHARACTERS, CDATA or SPACE."
            r9.append(r0)
            java.lang.String r9 = r9.toString()
            r8.<init>(r9)
            throw r8
        L39:
            r7.readTextSecondary(r2, r9)
        L3c:
            r8 = 0
        L3d:
            if (r9 == 0) goto L43
            javax.xml.stream.XMLStreamException r4 = r7.mPendingException
            if (r4 != 0) goto L99
        L43:
            int r4 = r7.mInputPtr
            int r5 = r7.mInputEnd
            if (r4 < r5) goto L55
            com.ctc.wstx.util.TextBuffer r4 = r7.mTextBuffer
            r4.ensureNotShared()
            boolean r4 = r7.loadMore()
            if (r4 != 0) goto L55
            goto L99
        L55:
            char[] r4 = r7.mInputBuffer
            int r5 = r7.mInputPtr
            char r4 = r4[r5]
            r6 = 60
            if (r4 != r6) goto L93
            int r8 = r7.mInputEnd
            int r8 = r8 - r5
            r4 = 9
            if (r8 >= r4) goto L73
            com.ctc.wstx.util.TextBuffer r8 = r7.mTextBuffer
            r8.ensureNotShared()
            r8 = 3
            boolean r8 = r7.ensureInput(r8)
            if (r8 != 0) goto L73
            goto L99
        L73:
            char[] r8 = r7.mInputBuffer
            int r4 = r7.mInputPtr
            int r5 = r4 + 1
            char r5 = r8[r5]
            r6 = 33
            if (r5 != r6) goto L99
            int r5 = r4 + 2
            char r8 = r8[r5]
            r5 = 91
            if (r8 == r5) goto L88
            goto L99
        L88:
            int r4 = r4 + 3
            r7.mInputPtr = r4
            r7.checkCData()
            r7.readCDataSecondary(r2)
            goto L18
        L93:
            r5 = 38
            if (r4 != r5) goto L9c
            if (r8 != 0) goto L9c
        L99:
            r7.mTokenState = r3
            return
        L9c:
            r7.readTextSecondary(r2, r9)
            goto L3c
        */
        throw new UnsupportedOperationException("Method not decompiled: com.ctc.wstx.sr.BasicStreamReader.readCoalescedText(int, boolean):void");
    }

    public final void readEndElem() throws XMLStreamException {
        char nextCharFromCurrent;
        char nextCharFromCurrent2;
        char nextCharFromCurrent3;
        this.mTokenState = 4;
        if (this.mElementStack.isEmpty()) {
            reportExtraEndElem();
            return;
        }
        int i10 = this.mInputPtr;
        if (i10 < this.mInputEnd) {
            char[] cArr = this.mInputBuffer;
            this.mInputPtr = i10 + 1;
            nextCharFromCurrent = cArr[i10];
        } else {
            nextCharFromCurrent = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_CLOSE_ELEMENT);
        }
        if (!isNameStartChar(nextCharFromCurrent) && nextCharFromCurrent != ':') {
            if (nextCharFromCurrent <= ' ') {
                throwUnexpectedChar(nextCharFromCurrent, "; missing element name?");
            }
            throwUnexpectedChar(nextCharFromCurrent, "; expected an element name.");
        }
        String prefix = this.mElementStack.getPrefix();
        String localName = this.mElementStack.getLocalName();
        if (prefix != null && prefix.length() > 0) {
            int length = prefix.length();
            int i11 = 0;
            while (true) {
                if (nextCharFromCurrent != prefix.charAt(i11)) {
                    reportWrongEndPrefix(prefix, localName, i11);
                    return;
                }
                i11++;
                if (i11 >= length) {
                    int i12 = this.mInputPtr;
                    if (i12 < this.mInputEnd) {
                        char[] cArr2 = this.mInputBuffer;
                        this.mInputPtr = i12 + 1;
                        nextCharFromCurrent3 = cArr2[i12];
                    } else {
                        nextCharFromCurrent3 = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_CLOSE_ELEMENT);
                    }
                    if (nextCharFromCurrent3 == ':') {
                        int i13 = this.mInputPtr;
                        if (i13 >= this.mInputEnd) {
                            nextCharFromCurrent = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_CLOSE_ELEMENT);
                            break;
                        }
                        char[] cArr3 = this.mInputBuffer;
                        this.mInputPtr = i13 + 1;
                        nextCharFromCurrent = cArr3[i13];
                        break;
                    }
                    reportWrongEndPrefix(prefix, localName, i11);
                    return;
                }
                int i14 = this.mInputPtr;
                if (i14 < this.mInputEnd) {
                    char[] cArr4 = this.mInputBuffer;
                    this.mInputPtr = i14 + 1;
                    nextCharFromCurrent = cArr4[i14];
                } else {
                    nextCharFromCurrent = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_CLOSE_ELEMENT);
                }
            }
        }
        int length2 = localName.length();
        int i15 = 0;
        while (nextCharFromCurrent == localName.charAt(i15)) {
            i15++;
            if (i15 >= length2) {
                int i16 = this.mInputPtr;
                if (i16 < this.mInputEnd) {
                    char[] cArr5 = this.mInputBuffer;
                    this.mInputPtr = i16 + 1;
                    nextCharFromCurrent2 = cArr5[i16];
                } else {
                    nextCharFromCurrent2 = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_CLOSE_ELEMENT);
                }
                if (nextCharFromCurrent2 <= ' ') {
                    nextCharFromCurrent2 = getNextInCurrAfterWS(ParsingErrorMsgs.SUFFIX_IN_CLOSE_ELEMENT, nextCharFromCurrent2);
                } else if (nextCharFromCurrent2 != '>' && (nextCharFromCurrent2 == ':' || isNameChar(nextCharFromCurrent2))) {
                    reportWrongEndElem(prefix, localName, length2);
                }
                if (nextCharFromCurrent2 != '>') {
                    throwUnexpectedChar(nextCharFromCurrent2, " in end tag Expected '>'.");
                }
                int iValidateEndElement = this.mElementStack.validateEndElement();
                this.mVldContent = iValidateEndElement;
                this.mValidateText = iValidateEndElement == 3;
                if (this.mCurrDepth == this.mInputTopDepth) {
                    handleGreedyEntityProblem(this.mInput);
                }
                this.mCurrDepth--;
                return;
            }
            int i17 = this.mInputPtr;
            if (i17 < this.mInputEnd) {
                char[] cArr6 = this.mInputBuffer;
                this.mInputPtr = i17 + 1;
                nextCharFromCurrent = cArr6[i17];
            } else {
                nextCharFromCurrent = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_CLOSE_ELEMENT);
            }
        }
        reportWrongEndElem(prefix, localName, i15);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x002f  */
    /* JADX WARN: Code duplicated, block: B:15:0x0037  */
    /* JADX WARN: Code duplicated, block: B:16:0x003c  */
    /* JADX WARN: Code duplicated, block: B:18:0x0040  */
    /* JADX WARN: Code duplicated, block: B:20:0x0048  */
    /* JADX WARN: Code duplicated, block: B:22:0x004c  */
    /* JADX WARN: Code duplicated, block: B:24:0x0053  */
    /* JADX WARN: Code duplicated, block: B:25:0x005b  */
    /* JADX WARN: Code duplicated, block: B:27:0x005f  */
    /* JADX WARN: Code duplicated, block: B:31:0x006e  */
    /* JADX WARN: Code duplicated, block: B:34:0x0081  */
    /* JADX WARN: Code duplicated, block: B:37:0x0089  */
    /* JADX WARN: Code duplicated, block: B:39:0x008d  */
    /* JADX WARN: Code duplicated, block: B:41:0x0093  */
    /* JADX WARN: Code duplicated, block: B:55:0x00c1  */
    /* JADX WARN: Code duplicated, block: B:57:0x00c7  */
    /* JADX WARN: Code duplicated, block: B:60:0x00dc  */
    /* JADX WARN: Code duplicated, block: B:63:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:64:0x00e8  */
    /* JADX WARN: Code duplicated, block: B:81:0x012c  */
    /* JADX WARN: Code duplicated, block: B:84:0x0133  */
    /* JADX WARN: Code duplicated, block: B:85:0x0149  */
    /* JADX WARN: Code duplicated, block: B:88:0x0072 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:89:0x0085 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:91:0x00b2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:92:0x00e5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:94:0x0132 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:95:0x00f8 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:96:0x00ac A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:97:0x0122 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:98:0x0033 A[SYNTHETIC] */
    public final boolean readTextSecondary(int i10, boolean z10) throws XMLStreamException {
        int i11;
        char c10;
        int i12;
        char c11;
        int i13;
        int i14;
        char[] cArr_expandOutputForText;
        int i15;
        int iResolveCharOnlyEntity;
        int i16;
        char[] currentSegment = this.mTextBuffer.getCurrentSegment();
        int currentSegmentSize = this.mTextBuffer.getCurrentSegmentSize();
        int i17 = this.mInputPtr;
        char[] cArr = this.mInputBuffer;
        int i18 = this.mInputEnd;
        while (true) {
            if (i17 >= i18) {
                this.mInputPtr = i17;
                if (!loadMore()) {
                    break;
                }
                i17 = this.mInputPtr;
                cArr = this.mInputBuffer;
                i18 = this.mInputEnd;
                char[] cArr2 = cArr;
                i11 = i17 + 1;
                c10 = cArr2[i17];
                if (c10 >= '?') {
                    if (c10 < ' ') {
                        if (c10 == '<') {
                            if (c10 == '&') {
                                if (c10 == '>' && i11 > 2 && cArr2[i17 - 2] == ']' && cArr2[i17 - 1] == ']') {
                                    this.mInputPtr = i11;
                                    this.mTextBuffer.setCurrentLength(currentSegmentSize);
                                    this.mPendingException = throwWfcException(ErrorConsts.ERR_BRACKET_IN_TEXT, z10);
                                    break;
                                }
                            } else {
                                this.mInputPtr = i11;
                                if (this.mCfgReplaceEntities) {
                                    iResolveCharOnlyEntity = resolveCharOnlyEntity(true);
                                    if (iResolveCharOnlyEntity == 0) {
                                        this.mInputPtr--;
                                        break;
                                    }
                                } else if ((i18 - i11 >= 3 || (iResolveCharOnlyEntity = resolveSimpleEntity(true)) == 0) && (iResolveCharOnlyEntity = fullyResolveEntity(true)) == 0) {
                                    cArr = this.mInputBuffer;
                                    i18 = this.mInputEnd;
                                    i17 = this.mInputPtr;
                                }
                                if (iResolveCharOnlyEntity > 65535) {
                                    int i19 = iResolveCharOnlyEntity - 65536;
                                    if (currentSegmentSize >= currentSegment.length) {
                                        currentSegment = this.mTextBuffer.finishCurrentSegment();
                                        currentSegmentSize = 0;
                                    }
                                    i16 = currentSegmentSize + 1;
                                    currentSegment[currentSegmentSize] = (char) ((i19 >> 10) + InvalidCharHandler.FailingHandler.SURR1_FIRST);
                                    if (i16 >= currentSegment.length) {
                                        currentSegment = _expandOutputForText(i11, currentSegment, NetworkUtil.UNAVAILABLE);
                                        if (currentSegment == null) {
                                            return false;
                                        }
                                        currentSegmentSize = 0;
                                    } else {
                                        currentSegmentSize = i16;
                                    }
                                    iResolveCharOnlyEntity = (i19 & 1023) + 56320;
                                }
                                char c12 = (char) iResolveCharOnlyEntity;
                                i12 = this.mInputPtr;
                                c11 = c12;
                                i13 = this.mInputEnd;
                                i14 = currentSegmentSize + 1;
                                currentSegment[currentSegmentSize] = c11;
                                if (i14 >= currentSegment.length) {
                                    cArr_expandOutputForText = _expandOutputForText(i12, currentSegment, i10);
                                    if (cArr_expandOutputForText == null) {
                                        return false;
                                    }
                                    verifyLimit("Text size", this.mConfig.getMaxTextLength(), this.mTextBuffer.size());
                                    currentSegment = cArr_expandOutputForText;
                                    currentSegmentSize = 0;
                                } else {
                                    currentSegmentSize = i14;
                                }
                                i17 = i12;
                                cArr = cArr2;
                                i18 = i13;
                            }
                        } else {
                            this.mInputPtr = i17;
                            break;
                        }
                    } else if (c10 == '\n') {
                        markLF(i11);
                    } else {
                        if (c10 == '\r') {
                            if (c10 != '\t') {
                                this.mTextBuffer.setCurrentLength(currentSegmentSize);
                                this.mInputPtr = i11;
                                this.mPendingException = throwInvalidSpace(c10, z10);
                                break;
                            }
                        } else {
                            this.mInputPtr = i11;
                            if (skipCRLF(c10)) {
                                if (this.mNormalizeLFs) {
                                }
                                char c13 = c10;
                                i13 = this.mInputEnd;
                                c11 = c13;
                                i12 = this.mInputPtr;
                            } else if (!this.mNormalizeLFs) {
                                i15 = currentSegmentSize + 1;
                                currentSegment[currentSegmentSize] = c10;
                                if (i15 >= currentSegment.length) {
                                    currentSegment = this.mTextBuffer.finishCurrentSegment();
                                    currentSegmentSize = 0;
                                } else {
                                    currentSegmentSize = i15;
                                }
                            }
                            c10 = '\n';
                            char c14 = c10;
                            i13 = this.mInputEnd;
                            c11 = c14;
                            i12 = this.mInputPtr;
                        }
                        i14 = currentSegmentSize + 1;
                        currentSegment[currentSegmentSize] = c11;
                        if (i14 >= currentSegment.length) {
                            cArr_expandOutputForText = _expandOutputForText(i12, currentSegment, i10);
                            if (cArr_expandOutputForText == null) {
                                return false;
                            }
                            verifyLimit("Text size", this.mConfig.getMaxTextLength(), this.mTextBuffer.size());
                            currentSegment = cArr_expandOutputForText;
                            currentSegmentSize = 0;
                        } else {
                            currentSegmentSize = i14;
                        }
                        i17 = i12;
                        cArr = cArr2;
                        i18 = i13;
                    }
                }
                i12 = i11;
                c11 = c10;
                i13 = i18;
                i14 = currentSegmentSize + 1;
                currentSegment[currentSegmentSize] = c11;
                if (i14 >= currentSegment.length) {
                    cArr_expandOutputForText = _expandOutputForText(i12, currentSegment, i10);
                    if (cArr_expandOutputForText == null) {
                        return false;
                    }
                    verifyLimit("Text size", this.mConfig.getMaxTextLength(), this.mTextBuffer.size());
                    currentSegment = cArr_expandOutputForText;
                    currentSegmentSize = 0;
                } else {
                    currentSegmentSize = i14;
                }
                i17 = i12;
                cArr = cArr2;
                i18 = i13;
            } else {
                char[] cArr3 = cArr;
                i11 = i17 + 1;
                c10 = cArr3[i17];
                if (c10 >= '?') {
                    if (c10 < ' ') {
                        if (c10 == '<') {
                            if (c10 == '&') {
                                if (c10 == '>') {
                                    this.mInputPtr = i11;
                                    this.mTextBuffer.setCurrentLength(currentSegmentSize);
                                    this.mPendingException = throwWfcException(ErrorConsts.ERR_BRACKET_IN_TEXT, z10);
                                    break;
                                }
                            } else {
                                this.mInputPtr = i11;
                                if (this.mCfgReplaceEntities) {
                                    iResolveCharOnlyEntity = resolveCharOnlyEntity(true);
                                    if (iResolveCharOnlyEntity == 0) {
                                        this.mInputPtr--;
                                        break;
                                    }
                                } else if (i18 - i11 >= 3) {
                                    cArr = this.mInputBuffer;
                                    i18 = this.mInputEnd;
                                    i17 = this.mInputPtr;
                                } else {
                                    cArr = this.mInputBuffer;
                                    i18 = this.mInputEnd;
                                    i17 = this.mInputPtr;
                                }
                                if (iResolveCharOnlyEntity > 65535) {
                                    int i110 = iResolveCharOnlyEntity - 65536;
                                    if (currentSegmentSize >= currentSegment.length) {
                                        currentSegment = this.mTextBuffer.finishCurrentSegment();
                                        currentSegmentSize = 0;
                                    }
                                    i16 = currentSegmentSize + 1;
                                    currentSegment[currentSegmentSize] = (char) ((i110 >> 10) + InvalidCharHandler.FailingHandler.SURR1_FIRST);
                                    if (i16 >= currentSegment.length) {
                                        currentSegment = _expandOutputForText(i11, currentSegment, NetworkUtil.UNAVAILABLE);
                                        if (currentSegment == null) {
                                            return false;
                                        }
                                        currentSegmentSize = 0;
                                    } else {
                                        currentSegmentSize = i16;
                                    }
                                    iResolveCharOnlyEntity = (i110 & 1023) + 56320;
                                }
                                char c15 = (char) iResolveCharOnlyEntity;
                                i12 = this.mInputPtr;
                                c11 = c15;
                                i13 = this.mInputEnd;
                                i14 = currentSegmentSize + 1;
                                currentSegment[currentSegmentSize] = c11;
                                if (i14 >= currentSegment.length) {
                                    cArr_expandOutputForText = _expandOutputForText(i12, currentSegment, i10);
                                    if (cArr_expandOutputForText == null) {
                                        return false;
                                    }
                                    verifyLimit("Text size", this.mConfig.getMaxTextLength(), this.mTextBuffer.size());
                                    currentSegment = cArr_expandOutputForText;
                                    currentSegmentSize = 0;
                                } else {
                                    currentSegmentSize = i14;
                                }
                                i17 = i12;
                                cArr = cArr3;
                                i18 = i13;
                            }
                        } else {
                            this.mInputPtr = i17;
                            break;
                        }
                    } else if (c10 == '\n') {
                        markLF(i11);
                    } else {
                        if (c10 == '\r') {
                            if (c10 != '\t') {
                                this.mTextBuffer.setCurrentLength(currentSegmentSize);
                                this.mInputPtr = i11;
                                this.mPendingException = throwInvalidSpace(c10, z10);
                                break;
                            }
                        } else {
                            this.mInputPtr = i11;
                            if (skipCRLF(c10)) {
                                if (this.mNormalizeLFs) {
                                }
                                char c16 = c10;
                                i13 = this.mInputEnd;
                                c11 = c16;
                                i12 = this.mInputPtr;
                            } else if (!this.mNormalizeLFs) {
                                i15 = currentSegmentSize + 1;
                                currentSegment[currentSegmentSize] = c10;
                                if (i15 >= currentSegment.length) {
                                    currentSegment = this.mTextBuffer.finishCurrentSegment();
                                    currentSegmentSize = 0;
                                } else {
                                    currentSegmentSize = i15;
                                }
                            }
                            c10 = '\n';
                            char c17 = c10;
                            i13 = this.mInputEnd;
                            c11 = c17;
                            i12 = this.mInputPtr;
                        }
                        i14 = currentSegmentSize + 1;
                        currentSegment[currentSegmentSize] = c11;
                        if (i14 >= currentSegment.length) {
                            cArr_expandOutputForText = _expandOutputForText(i12, currentSegment, i10);
                            if (cArr_expandOutputForText == null) {
                                return false;
                            }
                            verifyLimit("Text size", this.mConfig.getMaxTextLength(), this.mTextBuffer.size());
                            currentSegment = cArr_expandOutputForText;
                            currentSegmentSize = 0;
                        } else {
                            currentSegmentSize = i14;
                        }
                        i17 = i12;
                        cArr = cArr3;
                        i18 = i13;
                    }
                }
                i12 = i11;
                c11 = c10;
                i13 = i18;
                i14 = currentSegmentSize + 1;
                currentSegment[currentSegmentSize] = c11;
                if (i14 >= currentSegment.length) {
                    cArr_expandOutputForText = _expandOutputForText(i12, currentSegment, i10);
                    if (cArr_expandOutputForText == null) {
                        return false;
                    }
                    verifyLimit("Text size", this.mConfig.getMaxTextLength(), this.mTextBuffer.size());
                    currentSegment = cArr_expandOutputForText;
                    currentSegmentSize = 0;
                } else {
                    currentSegmentSize = i14;
                }
                i17 = i12;
                cArr = cArr3;
                i18 = i13;
            }
        }
        this.mTextBuffer.setCurrentLength(currentSegmentSize);
        return true;
    }

    public void reportInvalidContent(int i10) throws XMLStreamException {
        throwParseError("Internal error: sub-class should override method");
    }

    @Override // javax.xml.stream.XMLStreamReader
    public void require(int i10, String str, String str2) throws XMLStreamException {
        int i11 = this.mCurrToken;
        if (i11 != i10 && i11 == 12 && (this.mCfgCoalesceText || this.mCfgReportTextAsChars)) {
            i11 = 4;
        }
        if (i10 != i11) {
            throwParseError("Expected type " + tokenTypeDesc(i10) + ", current type " + tokenTypeDesc(i11));
        }
        if (str2 != null) {
            if (i11 != 1 && i11 != 2 && i11 != 9) {
                throwParseError("Expected non-null local name, but current token not a START_ELEMENT, END_ELEMENT or ENTITY_REFERENCE (was " + tokenTypeDesc(this.mCurrToken) + ")");
            }
            String localName = getLocalName();
            if (localName != str2 && !localName.equals(str2)) {
                throwParseError(x.d("Expected local name '", str2, "'; current local name '", localName, "'."));
            }
        }
        if (str != null) {
            if (i11 != 1 && i11 != 2) {
                throwParseError("Expected non-null NS URI, but current token not a START_ELEMENT or END_ELEMENT (was " + tokenTypeDesc(i11) + ")");
            }
            String nsURI = this.mElementStack.getNsURI();
            if (str.length() != 0) {
                if (str == nsURI || str.equals(nsURI)) {
                    return;
                }
                throwParseError(x.d("Expected namespace '", str, "'; have '", nsURI, "'."));
                return;
            }
            if (nsURI == null || nsURI.length() <= 0) {
                return;
            }
            throwParseError("Expected empty namespace, instead have '" + nsURI + "'.");
        }
    }

    public void safeEnsureFinishToken() {
        if (this.mTokenState < this.mStTextThreshold) {
            safeFinishToken();
        }
    }

    public void safeFinishToken() {
        try {
            finishToken(this.mCurrToken == 4);
        } catch (XMLStreamException e10) {
            throwLazyError(e10);
        }
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    @Deprecated
    public void setFeature(String str, Object obj) {
        throw new IllegalArgumentException(MessageFormat.format(ErrorConsts.ERR_UNKNOWN_FEATURE, str));
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public boolean setProperty(String str, Object obj) {
        boolean property = this.mConfig.setProperty(str, obj);
        if (property && WstxInputProperties.P_BASE_URL.equals(str)) {
            this.mInput.overrideSource(this.mConfig.getBaseURL());
        }
        return property;
    }

    @Override // org.codehaus.stax2.validation.Validatable
    public ValidationProblemHandler setValidationProblemHandler(ValidationProblemHandler validationProblemHandler) {
        return null;
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public void skipElement() throws XMLStreamException {
        if (this.mCurrToken != 1) {
            throw new IllegalStateException(ErrorConsts.ERR_STATE_NOT_STELEM);
        }
        int i10 = 1;
        while (true) {
            int next = next();
            if (next == 1) {
                i10++;
            } else if (next == 2 && (i10 = i10 - 1) == 0) {
                return;
            }
        }
    }

    public final char skipEquals(String str, String str2) throws XMLStreamException {
        char nextInCurrAfterWS = getNextInCurrAfterWS(str2);
        if (nextInCurrAfterWS != '=') {
            throwUnexpectedChar(nextInCurrAfterWS, " in xml declaration; expected '=' to follow pseudo-attribute '" + str + "'");
        }
        return getNextInCurrAfterWS(str2);
    }

    public final boolean skipWS(char c10) throws XMLStreamException {
        if (c10 > ' ') {
            return false;
        }
        while (true) {
            if (c10 == '\n' || c10 == '\r') {
                skipCRLF(c10);
            } else if (c10 != ' ' && c10 != '\t') {
                throwInvalidSpace(c10);
            }
            if (this.mInputPtr >= this.mInputEnd && !loadMoreFromCurrent()) {
                return true;
            }
            char[] cArr = this.mInputBuffer;
            int i10 = this.mInputPtr;
            c10 = cArr[i10];
            if (c10 > ' ') {
                return true;
            }
            this.mInputPtr = i10 + 1;
        }
    }

    @Override // javax.xml.stream.XMLStreamReader
    public boolean standaloneSet() {
        return this.mDocStandalone != 0;
    }

    @Override // org.codehaus.stax2.validation.Validatable
    public XMLValidator stopValidatingAgainst(XMLValidationSchema xMLValidationSchema) throws XMLStreamException {
        return null;
    }

    @Override // org.codehaus.stax2.validation.Validatable
    public XMLValidator stopValidatingAgainst(XMLValidator xMLValidator) throws XMLStreamException {
        return null;
    }

    public void throwNotTextualOrElem(int i10) {
        throw new IllegalStateException(MessageFormat.format(ErrorConsts.ERR_STATE_NOT_ELEM_OR_TEXT, tokenTypeDesc(i10)));
    }

    public void throwUnexpectedEOF() throws WstxException {
        throwUnexpectedEOF("; was expecting a close tag for element <" + this.mElementStack.getTopElementDesc() + ">");
    }

    @Override // org.codehaus.stax2.validation.Validatable
    public XMLValidator validateAgainst(XMLValidationSchema xMLValidationSchema) throws XMLStreamException {
        return null;
    }

    @Override // com.ctc.wstx.sr.StreamReaderImpl
    public Object withStartElement(ElemCallback elemCallback, Location location) {
        if (this.mCurrToken != 1) {
            return null;
        }
        return elemCallback.withStartElement(location, getName(), this.mElementStack.createNonTransientNsContext(location), this.mAttrCollector.buildAttrOb(), this.mStEmptyElem);
    }
}
