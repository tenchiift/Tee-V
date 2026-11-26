package com.ctc.wstx.sr;

import a9.a;
import com.ctc.wstx.api.InvalidCharHandler;
import com.ctc.wstx.api.ReaderConfig;
import com.ctc.wstx.cfg.ErrorConsts;
import com.ctc.wstx.cfg.InputConfigFlags;
import com.ctc.wstx.cfg.ParsingErrorMsgs;
import com.ctc.wstx.dtd.MinimalDTDReader;
import com.ctc.wstx.ent.EntityDecl;
import com.ctc.wstx.ent.IntEntity;
import com.ctc.wstx.exc.WstxEOFException;
import com.ctc.wstx.exc.WstxException;
import com.ctc.wstx.exc.WstxIOException;
import com.ctc.wstx.exc.WstxLazyException;
import com.ctc.wstx.exc.WstxParsingException;
import com.ctc.wstx.exc.WstxUnexpectedCharException;
import com.ctc.wstx.exc.WstxValidationException;
import com.ctc.wstx.io.DefaultInputResolver;
import com.ctc.wstx.io.WstxInputData;
import com.ctc.wstx.io.WstxInputLocation;
import com.ctc.wstx.io.WstxInputSource;
import com.ctc.wstx.util.ExceptionUtil;
import com.ctc.wstx.util.SymbolTable;
import com.ctc.wstx.util.TextBuffer;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.net.URL;
import java.text.MessageFormat;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;
import javax.xml.stream.Location;
import javax.xml.stream.XMLInputFactory;
import javax.xml.stream.XMLReporter;
import javax.xml.stream.XMLResolver;
import javax.xml.stream.XMLStreamException;
import org.codehaus.stax2.XMLReporter2;
import org.codehaus.stax2.XMLStreamLocation2;
import org.codehaus.stax2.validation.XMLValidationProblem;

/* JADX INFO: loaded from: classes.dex */
public abstract class StreamScanner extends WstxInputData implements InputProblemReporter, InputConfigFlags, ParsingErrorMsgs {
    public static final char CHAR_CR_LF_OR_NULL = '\r';
    protected static final char CHAR_FIRST_PURE_TEXT = '?';
    protected static final char CHAR_LOWEST_LEGAL_LOCALNAME_CHAR = '-';
    public static final int INT_CR_LF_OR_NULL = 13;
    private static final byte PUBID_CHAR_VALID_B = 1;
    private static final int VALID_PUBID_CHAR_COUNT = 128;
    private static final byte[] sPubidValidity = new byte[128];
    protected boolean mAllowXml11EscapedCharsInXml10;
    protected Map<String, IntEntity> mCachedEntities;
    protected final boolean mCfgNsEnabled;
    protected boolean mCfgReplaceEntities;
    protected boolean mCfgTreatCharRefsAsEntities;
    protected final ReaderConfig mConfig;
    protected int mCurrDepth;
    protected EntityDecl mCurrEntity;
    protected String mCurrName;
    protected int mEntityExpansionCount;
    protected XMLResolver mEntityResolver;
    protected WstxInputSource mInput;
    protected int mInputTopDepth;
    protected boolean mNormalizeLFs;
    protected final WstxInputSource mRootInput;
    final SymbolTable mSymbols;
    protected char[] mNameBuffer = null;
    protected long mTokenInputTotal = 0;
    protected int mTokenInputRow = 1;
    protected int mTokenInputCol = 0;
    protected String mDocInputEncoding = null;
    protected String mDocXmlEncoding = null;
    protected int mDocXmlVersion = 0;

    static {
        for (int i10 = 0; i10 <= 25; i10++) {
            byte[] bArr = sPubidValidity;
            bArr[i10 + 65] = 1;
            bArr[i10 + 97] = 1;
        }
        for (int i11 = 48; i11 <= 57; i11++) {
            sPubidValidity[i11] = 1;
        }
        byte[] bArr2 = sPubidValidity;
        bArr2[10] = 1;
        bArr2[13] = 1;
        bArr2[32] = 1;
        bArr2[45] = 1;
        bArr2[39] = 1;
        bArr2[40] = 1;
        bArr2[41] = 1;
        bArr2[43] = 1;
        bArr2[44] = 1;
        bArr2[46] = 1;
        bArr2[47] = 1;
        bArr2[58] = 1;
        bArr2[61] = 1;
        bArr2[63] = 1;
        bArr2[59] = 1;
        bArr2[33] = 1;
        bArr2[42] = 1;
        bArr2[35] = 1;
        bArr2[64] = 1;
        bArr2[36] = 1;
        bArr2[95] = 1;
        bArr2[37] = 1;
    }

    public StreamScanner(WstxInputSource wstxInputSource, ReaderConfig readerConfig, XMLResolver xMLResolver) {
        this.mEntityResolver = null;
        this.mInput = wstxInputSource;
        this.mRootInput = wstxInputSource;
        this.mConfig = readerConfig;
        this.mSymbols = readerConfig.getSymbols();
        int configFlags = readerConfig.getConfigFlags();
        this.mCfgNsEnabled = (configFlags & 1) != 0;
        this.mCfgReplaceEntities = (configFlags & 4) != 0;
        this.mAllowXml11EscapedCharsInXml10 = readerConfig.willAllowXml11EscapedCharsInXml10();
        this.mNormalizeLFs = readerConfig.willNormalizeLFs();
        this.mInputBuffer = null;
        this.mInputEnd = 0;
        this.mInputPtr = 0;
        this.mEntityResolver = xMLResolver;
        boolean zWillTreatCharRefsAsEnts = readerConfig.willTreatCharRefsAsEnts();
        this.mCfgTreatCharRefsAsEntities = zWillTreatCharRefsAsEnts;
        if (zWillTreatCharRefsAsEnts) {
            this.mCachedEntities = new HashMap();
        } else {
            this.mCachedEntities = Collections.EMPTY_MAP;
        }
    }

    private void expandEntity(EntityDecl entityDecl, boolean z10) throws XMLStreamException {
        String name = entityDecl.getName();
        if (this.mInput.isOrIsExpandedFrom(name)) {
            throwRecursionError(name);
        }
        WstxInputSource wstxInputSourceExpand = null;
        if (!entityDecl.isParsed()) {
            throwParseError("Illegal reference to unparsed external entity \"{0}\"", name, null);
        }
        boolean zIsExternal = entityDecl.isExternal();
        if (zIsExternal) {
            if (!z10) {
                throwParseError("Encountered a reference to external parsed entity \"{0}\" when expanding attribute value: not legal as per XML 1.0/1.1 #3.1", name, null);
            }
            if (!this.mConfig.willSupportExternalEntities()) {
                throwParseError("Encountered a reference to external entity \"{0}\", but stream reader has feature \"{1}\" disabled", name, XMLInputFactory.IS_SUPPORTING_EXTERNAL_ENTITIES);
            }
        }
        long maxEntityCount = this.mConfig.getMaxEntityCount();
        int i10 = this.mEntityExpansionCount + 1;
        this.mEntityExpansionCount = i10;
        verifyLimit("Maximum entity expansion count", maxEntityCount, i10);
        WstxInputSource wstxInputSource = this.mInput;
        wstxInputSource.saveContext(this);
        try {
            wstxInputSourceExpand = entityDecl.expand(wstxInputSource, this.mEntityResolver, this.mConfig, this.mDocXmlVersion);
        } catch (FileNotFoundException e10) {
            throwParseError("(was {0}) {1}", e10.getClass().getName(), e10.getMessage());
        } catch (IOException e11) {
            throw constructFromIOE(e11);
        }
        initInputSource(wstxInputSourceExpand, zIsExternal, name);
    }

    private EntityDecl expandUnresolvedEntity(String str) throws XMLStreamException {
        String str2;
        XMLResolver undeclaredEntityResolver = this.mConfig.getUndeclaredEntityResolver();
        if (undeclaredEntityResolver != null) {
            if (this.mInput.isOrIsExpandedFrom(str)) {
                throwRecursionError(str);
            }
            WstxInputSource wstxInputSource = this.mInput;
            wstxInputSource.saveContext(this);
            int i10 = this.mDocXmlVersion;
            int i11 = i10 == 0 ? 256 : i10;
            try {
                str2 = str;
                WstxInputSource wstxInputSourceResolveEntityUsing = DefaultInputResolver.resolveEntityUsing(wstxInputSource, str2, null, null, undeclaredEntityResolver, this.mConfig, i11);
                if (this.mCfgTreatCharRefsAsEntities) {
                    return new IntEntity(WstxInputLocation.getEmptyLocation(), wstxInputSourceResolveEntityUsing.getEntityId(), wstxInputSourceResolveEntityUsing.getSource(), new char[0], WstxInputLocation.getEmptyLocation());
                }
                if (wstxInputSourceResolveEntityUsing != null) {
                    initInputSource(wstxInputSourceResolveEntityUsing, true, str2);
                    return null;
                }
            } catch (IOException e10) {
                throw constructFromIOE(e10);
            }
        } else {
            str2 = str;
        }
        handleUndeclaredEntity(str2);
        return null;
    }

    private void reportIllegalChar(int i10) throws XMLStreamException {
        throwParseError("Illegal character entity: expansion character (code 0x{0})", Integer.toHexString(i10), null);
    }

    private void reportInvalidSurrogatePair(int i10, int i11) throws XMLStreamException {
        throwParseError("Invalid surrogate pair: first surrogate character (code 0x{0}), second surrogate character (code 0x{1})", Integer.toHexString(i10), Integer.toHexString(i11));
    }

    private void reportNoSurrogatePair(int i10) throws XMLStreamException {
        throwParseError("Cannot find surrogate pair: high surrogate character (code 0x{0})", Integer.toHexString(i10), null);
    }

    private void reportUnicodeOverflow() throws XMLStreamException {
        throwParseError("Illegal character entity: value higher than max allowed (0x{0})", Integer.toHexString(1114111), null);
    }

    /* JADX WARN: Code duplicated, block: B:52:0x005e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:54:0x0019 A[SYNTHETIC] */
    private int resolveCharEnt(StringBuilder sb2, boolean z10) throws XMLStreamException {
        char nextCharFromCurrent;
        int i10;
        char nextChar = getNextChar(ParsingErrorMsgs.SUFFIX_IN_ENTITY_REF);
        if (sb2 != null) {
            sb2.append(nextChar);
        }
        int i11 = 0;
        if (nextChar == 'x') {
            while (true) {
                int i12 = this.mInputPtr;
                if (i12 < this.mInputEnd) {
                    char[] cArr = this.mInputBuffer;
                    this.mInputPtr = i12 + 1;
                    nextCharFromCurrent = cArr[i12];
                } else {
                    nextCharFromCurrent = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_ENTITY_REF);
                }
                if (nextCharFromCurrent == ';') {
                    break;
                }
                if (sb2 != null) {
                    sb2.append(nextCharFromCurrent);
                }
                int i13 = i11 << 4;
                if (nextCharFromCurrent <= '9' && nextCharFromCurrent >= '0') {
                    i10 = nextCharFromCurrent - '0';
                } else if (nextCharFromCurrent < 'a' || nextCharFromCurrent > 'f') {
                    if (nextCharFromCurrent < 'A' || nextCharFromCurrent > 'F') {
                        throwUnexpectedChar(nextCharFromCurrent, "; expected a hex digit (0-9a-fA-F).");
                        i11 = i13;
                    } else {
                        i10 = nextCharFromCurrent - '7';
                    }
                    if (i11 > 1114111) {
                        reportUnicodeOverflow();
                    }
                } else {
                    i10 = nextCharFromCurrent - 'W';
                }
                i11 = i10 + i13;
                if (i11 > 1114111) {
                    reportUnicodeOverflow();
                }
            }
        } else {
            while (nextChar != ';') {
                if (nextChar > '9' || nextChar < '0') {
                    throwUnexpectedChar(nextChar, "; expected a decimal number.");
                } else {
                    int i14 = (nextChar - '0') + (i11 * 10);
                    if (i14 > 1114111) {
                        reportUnicodeOverflow();
                    }
                    i11 = i14;
                }
                int i15 = this.mInputPtr;
                if (i15 < this.mInputEnd) {
                    char[] cArr2 = this.mInputBuffer;
                    this.mInputPtr = i15 + 1;
                    nextChar = cArr2[i15];
                } else {
                    nextChar = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_ENTITY_REF);
                }
                if (sb2 != null && nextChar != ';') {
                    sb2.append(nextChar);
                }
            }
        }
        if (z10) {
            validateChar(i11);
        }
        return i11;
    }

    private void throwNsColonException(String str) throws XMLStreamException {
        throwParseError("Illegal name \"{0}\" (PI target, entity/notation name): can not contain a colon (XML Namespaces 1.0#6)", str, null);
    }

    private void throwRecursionError(String str) throws XMLStreamException {
        throwParseError("Illegal entity expansion: entity \"{0}\" expands itself recursively.", str, null);
    }

    private final void validateChar(int i10) throws XMLStreamException {
        if (i10 >= 55296) {
            if (i10 < 57344) {
                reportIllegalChar(i10);
            }
            if (i10 > 65535) {
                if (i10 > 1114111) {
                    reportUnicodeOverflow();
                    return;
                }
                return;
            } else {
                if (i10 >= 65534) {
                    reportIllegalChar(i10);
                    return;
                }
                return;
            }
        }
        if (i10 < 32) {
            if (i10 == 0) {
                throwParseError("Invalid character reference: null character not allowed in XML content.");
            }
            if (this.mXml11 || this.mAllowXml11EscapedCharsInXml10 || i10 == 9 || i10 == 10 || i10 == 13) {
                return;
            }
            reportIllegalChar(i10);
        }
    }

    public void _reportProblem(XMLReporter xMLReporter, String str, String str2, Location location) throws XMLStreamException {
        if (location == null) {
            location = getLastCharLocation();
        }
        _reportProblem(xMLReporter, new XMLValidationProblem(location, str2, 2, str));
    }

    public void _reportProblem(XMLReporter xMLReporter, XMLValidationProblem xMLValidationProblem) throws XMLStreamException {
        if (xMLReporter != null) {
            Location location = xMLValidationProblem.getLocation();
            if (location == null) {
                location = getLastCharLocation();
                xMLValidationProblem.setLocation(location);
            }
            if (xMLValidationProblem.getType() == null) {
                xMLValidationProblem.setType(ErrorConsts.WT_VALIDATION);
            }
            if (xMLReporter instanceof XMLReporter2) {
                ((XMLReporter2) xMLReporter).report(xMLValidationProblem);
            } else {
                xMLReporter.report(xMLValidationProblem.getMessage(), xMLValidationProblem.getType(), xMLValidationProblem, location);
            }
        }
    }

    public void closeAllInput(boolean z10) throws XMLStreamException {
        WstxInputSource wstxInputSource = this.mInput;
        while (true) {
            if (z10) {
                try {
                    wstxInputSource.closeCompletely();
                } catch (IOException e10) {
                    throw constructFromIOE(e10);
                }
            } else {
                wstxInputSource.close();
            }
            if (wstxInputSource == this.mRootInput) {
                return;
            }
            WstxInputSource parent = wstxInputSource.getParent();
            if (parent == null) {
                throwNullParent(wstxInputSource);
            }
            this.mInput = parent;
            wstxInputSource = parent;
        }
    }

    public WstxException constructFromIOE(IOException iOException) {
        return new WstxIOException(iOException);
    }

    public XMLStreamException constructLimitViolation(String str, long j) throws XMLStreamException {
        return new XMLStreamException(str + " limit (" + j + ") exceeded");
    }

    public WstxException constructNullCharException() {
        return new WstxUnexpectedCharException("Illegal character (NULL, unicode 0) encountered: not valid in any content", getLastCharLocation(), (char) 0);
    }

    public WstxException constructWfcException(String str) {
        return new WstxParsingException(str, getLastCharLocation());
    }

    public boolean ensureInput(int i10) throws XMLStreamException {
        if (this.mInputEnd - this.mInputPtr >= i10) {
            return true;
        }
        try {
            return this.mInput.readMore(this, i10);
        } catch (IOException e10) {
            throw constructFromIOE(e10);
        }
    }

    public final char[] expandBy50Pct(char[] cArr) {
        int length = cArr.length;
        char[] cArr2 = new char[(length >> 1) + length];
        System.arraycopy(cArr, 0, cArr2, 0, length);
        return cArr2;
    }

    public EntityDecl expandEntity(String str, boolean z10, Object obj) throws XMLStreamException {
        this.mCurrName = str;
        EntityDecl entityDeclFindEntity = findEntity(str, obj);
        if (entityDeclFindEntity == null) {
            if (!this.mCfgReplaceEntities) {
                return null;
            }
            this.mCurrEntity = expandUnresolvedEntity(str);
            return null;
        }
        if (!this.mCfgReplaceEntities && this.mCfgTreatCharRefsAsEntities && !(this instanceof MinimalDTDReader)) {
            return entityDeclFindEntity;
        }
        expandEntity(entityDeclFindEntity, z10);
        return entityDeclFindEntity;
    }

    public abstract EntityDecl findEntity(String str, Object obj) throws XMLStreamException;

    /* JADX WARN: Code duplicated, block: B:36:0x008a  */
    public int fullyResolveEntity(boolean z10) throws XMLStreamException {
        int i10;
        char nextCharFromCurrent = getNextCharFromCurrent(ParsingErrorMsgs.SUFFIX_IN_ENTITY_REF);
        if (nextCharFromCurrent == '#') {
            StringBuilder sb2 = new StringBuilder("#");
            int iResolveCharEnt = resolveCharEnt(sb2, true);
            if (!this.mCfgTreatCharRefsAsEntities) {
                return iResolveCharEnt;
            }
            char[] cArr = new char[sb2.length()];
            sb2.getChars(0, sb2.length(), cArr, 0);
            this.mCurrEntity = getIntEntity(iResolveCharEnt, cArr);
            return 0;
        }
        String entityName = parseEntityName(nextCharFromCurrent);
        char cCharAt = entityName.charAt(0);
        if (cCharAt == 'a') {
            if (entityName.equals("amp")) {
                i10 = 38;
            } else if (entityName.equals("apos")) {
                i10 = 39;
            } else {
                i10 = 0;
            }
        } else if (cCharAt == 'g') {
            if (entityName.length() == 2 && entityName.charAt(1) == 't') {
                i10 = 62;
            } else {
                i10 = 0;
            }
        } else if (cCharAt == 'l') {
            if (entityName.length() == 2 && entityName.charAt(1) == 't') {
                i10 = 60;
            } else {
                i10 = 0;
            }
        } else if (cCharAt == 'q' && entityName.equals("quot")) {
            i10 = 34;
        } else {
            i10 = 0;
        }
        if (i10 == 0) {
            EntityDecl entityDeclExpandEntity = expandEntity(entityName, z10, null);
            if (this.mCfgTreatCharRefsAsEntities) {
                this.mCurrEntity = entityDeclExpandEntity;
            }
            return 0;
        }
        if (!this.mCfgTreatCharRefsAsEntities) {
            return i10;
        }
        char[] cArr2 = new char[entityName.length()];
        entityName.getChars(0, entityName.length(), cArr2, 0);
        this.mCurrEntity = getIntEntity(i10, cArr2);
        return 0;
    }

    public ReaderConfig getConfig() {
        return this.mConfig;
    }

    public final WstxInputSource getCurrentInput() {
        return this.mInput;
    }

    public XMLStreamLocation2 getCurrentLocation() {
        WstxInputSource wstxInputSource = this.mInput;
        long j = this.mCurrInputProcessed;
        int i10 = this.mInputPtr;
        return wstxInputSource.getLocation(j + ((long) i10), this.mCurrInputRow, (i10 - this.mCurrInputRowStart) + 1);
    }

    public EntityDecl getIntEntity(int i10, char[] cArr) {
        String string;
        String str = new String(cArr);
        IntEntity intEntity = this.mCachedEntities.get(str);
        if (intEntity != null) {
            return intEntity;
        }
        if (i10 <= 65535) {
            string = Character.toString((char) i10);
        } else {
            StringBuilder sb2 = new StringBuilder(2);
            int i11 = i10 - 65536;
            sb2.append((char) ((i11 >> 10) + InvalidCharHandler.FailingHandler.SURR1_FIRST));
            sb2.append((char) ((i11 & 1023) + 56320));
            string = sb2.toString();
        }
        IntEntity intEntityCreate = IntEntity.create(new String(cArr), string);
        this.mCachedEntities.put(str, intEntityCreate);
        return intEntityCreate;
    }

    public WstxInputLocation getLastCharLocation() {
        WstxInputSource wstxInputSource = this.mInput;
        long j = this.mCurrInputProcessed;
        int i10 = this.mInputPtr;
        return wstxInputSource.getLocation((j + ((long) i10)) - 1, this.mCurrInputRow, i10 - this.mCurrInputRowStart);
    }

    public abstract Location getLocation();

    public final char[] getNameBuffer(int i10) {
        char[] cArr = this.mNameBuffer;
        if (cArr == null) {
            char[] cArr2 = new char[i10 > 48 ? i10 + 16 : 64];
            this.mNameBuffer = cArr2;
            return cArr2;
        }
        if (i10 < cArr.length) {
            return cArr;
        }
        int length = cArr.length;
        int i11 = length + (length >> 1);
        if (i10 >= i11) {
            i11 = i10 + 16;
        }
        char[] cArr3 = new char[i11];
        this.mNameBuffer = cArr3;
        return cArr3;
    }

    public final int getNext() throws XMLStreamException {
        if (this.mInputPtr >= this.mInputEnd && !loadMore()) {
            return -1;
        }
        char[] cArr = this.mInputBuffer;
        int i10 = this.mInputPtr;
        this.mInputPtr = i10 + 1;
        return cArr[i10];
    }

    public final int getNextAfterWS() throws XMLStreamException {
        if (this.mInputPtr >= this.mInputEnd && !loadMore()) {
            return -1;
        }
        char[] cArr = this.mInputBuffer;
        int i10 = this.mInputPtr;
        this.mInputPtr = i10 + 1;
        char c10 = cArr[i10];
        while (c10 <= ' ') {
            if (c10 == '\n' || c10 == '\r') {
                skipCRLF(c10);
            } else if (c10 != ' ' && c10 != '\t') {
                throwInvalidSpace(c10);
            }
            if (this.mInputPtr >= this.mInputEnd && !loadMore()) {
                return -1;
            }
            char[] cArr2 = this.mInputBuffer;
            int i11 = this.mInputPtr;
            this.mInputPtr = i11 + 1;
            c10 = cArr2[i11];
        }
        return c10;
    }

    public final char getNextChar(String str) throws XMLStreamException {
        if (this.mInputPtr >= this.mInputEnd) {
            loadMore(str);
        }
        char[] cArr = this.mInputBuffer;
        int i10 = this.mInputPtr;
        this.mInputPtr = i10 + 1;
        return cArr[i10];
    }

    public final char getNextCharAfterWS(String str) throws XMLStreamException {
        if (this.mInputPtr >= this.mInputEnd) {
            loadMore(str);
        }
        char[] cArr = this.mInputBuffer;
        int i10 = this.mInputPtr;
        this.mInputPtr = i10 + 1;
        char c10 = cArr[i10];
        while (c10 <= ' ') {
            if (c10 == '\n' || c10 == '\r') {
                skipCRLF(c10);
            } else if (c10 != ' ' && c10 != '\t') {
                throwInvalidSpace(c10);
            }
            if (this.mInputPtr >= this.mInputEnd) {
                loadMore(str);
            }
            char[] cArr2 = this.mInputBuffer;
            int i11 = this.mInputPtr;
            this.mInputPtr = i11 + 1;
            c10 = cArr2[i11];
        }
        return c10;
    }

    public final char getNextCharFromCurrent(String str) throws XMLStreamException {
        if (this.mInputPtr >= this.mInputEnd) {
            loadMoreFromCurrent(str);
        }
        char[] cArr = this.mInputBuffer;
        int i10 = this.mInputPtr;
        this.mInputPtr = i10 + 1;
        return cArr[i10];
    }

    public final char getNextInCurrAfterWS(String str) throws XMLStreamException {
        return getNextInCurrAfterWS(str, getNextCharFromCurrent(str));
    }

    public final char getNextInCurrAfterWS(String str, char c10) throws XMLStreamException {
        while (c10 <= ' ') {
            if (c10 == '\n' || c10 == '\r') {
                skipCRLF(c10);
            } else if (c10 != ' ' && c10 != '\t') {
                throwInvalidSpace(c10);
            }
            if (this.mInputPtr >= this.mInputEnd) {
                loadMoreFromCurrent(str);
            }
            char[] cArr = this.mInputBuffer;
            int i10 = this.mInputPtr;
            this.mInputPtr = i10 + 1;
            c10 = cArr[i10];
        }
        return c10;
    }

    public URL getSource() throws IOException {
        return this.mInput.getSource();
    }

    public XMLStreamLocation2 getStartLocation() {
        return this.mInput.getLocation(this.mTokenInputTotal, this.mTokenInputRow, this.mTokenInputCol + 1);
    }

    public String getSystemId() {
        return this.mInput.getSystemId();
    }

    public abstract void handleIncompleteEntityProblem(WstxInputSource wstxInputSource) throws XMLStreamException;

    public abstract void handleUndeclaredEntity(String str) throws XMLStreamException;

    public void initInputSource(WstxInputSource wstxInputSource, boolean z10, String str) throws XMLStreamException {
        this.mInputPtr = 0;
        this.mInputEnd = 0;
        this.mInputTopDepth = this.mCurrDepth;
        int entityDepth = this.mInput.getEntityDepth() + 1;
        verifyLimit("Maximum entity expansion depth", this.mConfig.getMaxEntityDepth(), entityDepth);
        this.mInput = wstxInputSource;
        wstxInputSource.initInputLocation(this, this.mCurrDepth, entityDepth);
        if (z10) {
            this.mNormalizeLFs = true;
        } else {
            this.mNormalizeLFs = false;
        }
    }

    public final int inputInBuffer() {
        return this.mInputEnd - this.mInputPtr;
    }

    public boolean loadMore() throws XMLStreamException {
        WstxInputSource wstxInputSource = this.mInput;
        while (true) {
            this.mCurrInputProcessed += (long) this.mInputEnd;
            verifyLimit("Maximum document characters", this.mConfig.getMaxCharacters(), this.mCurrInputProcessed);
            this.mCurrInputRowStart -= this.mInputEnd;
            try {
                if (wstxInputSource.readInto(this) > 0) {
                    return true;
                }
                wstxInputSource.close();
                if (wstxInputSource == this.mRootInput) {
                    return false;
                }
                WstxInputSource parent = wstxInputSource.getParent();
                if (parent == null) {
                    throwNullParent(wstxInputSource);
                }
                if (this.mCurrDepth != wstxInputSource.getScopeId()) {
                    handleIncompleteEntityProblem(wstxInputSource);
                }
                this.mInput = parent;
                parent.restoreContext(this);
                this.mInputTopDepth = parent.getScopeId();
                if (!this.mNormalizeLFs) {
                    this.mNormalizeLFs = !parent.fromInternalEntity();
                }
                if (this.mInputPtr < this.mInputEnd) {
                    return true;
                }
                wstxInputSource = parent;
            } catch (IOException e10) {
                throw constructFromIOE(e10);
            }
        }
    }

    public final boolean loadMore(String str) throws XMLStreamException {
        if (loadMore()) {
            return true;
        }
        throwUnexpectedEOF(str);
        return true;
    }

    public boolean loadMoreFromCurrent() throws XMLStreamException {
        long j = this.mCurrInputProcessed;
        int i10 = this.mInputEnd;
        this.mCurrInputProcessed = j + ((long) i10);
        this.mCurrInputRowStart -= i10;
        verifyLimit("Maximum document characters", this.mConfig.getMaxCharacters(), this.mCurrInputProcessed);
        try {
            return this.mInput.readInto(this) > 0;
        } catch (IOException e10) {
            throw constructFromIOE(e10);
        }
    }

    public final boolean loadMoreFromCurrent(String str) throws XMLStreamException {
        if (loadMoreFromCurrent()) {
            return true;
        }
        throwUnexpectedEOB(str);
        return true;
    }

    public final void markLF() {
        this.mCurrInputRow++;
        this.mCurrInputRowStart = this.mInputPtr;
    }

    public final void markLF(int i10) {
        this.mCurrInputRow++;
        this.mCurrInputRowStart = i10;
    }

    public final String parseEntityName(char c10) throws XMLStreamException {
        String fullName = parseFullName(c10);
        if (this.mInputPtr >= this.mInputEnd && !loadMoreFromCurrent()) {
            throwParseError("Missing semicolon after reference for entity \"{0}\"", fullName, null);
        }
        char[] cArr = this.mInputBuffer;
        int i10 = this.mInputPtr;
        this.mInputPtr = i10 + 1;
        char c11 = cArr[i10];
        if (c11 != ';') {
            throwUnexpectedChar(c11, "; expected a semi-colon after the reference for entity '" + fullName + "'");
        }
        return fullName;
    }

    public String parseFNameForError() throws XMLStreamException {
        char c10;
        StringBuilder sb2 = new StringBuilder(100);
        while (true) {
            int i10 = this.mInputPtr;
            if (i10 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i10 + 1;
                c10 = cArr[i10];
            } else {
                int next = getNext();
                if (next < 0) {
                    break;
                }
                c10 = (char) next;
            }
            if (c10 != ':' && !isNameChar(c10)) {
                this.mInputPtr--;
                break;
            }
            sb2.append(c10);
        }
        return sb2.toString();
    }

    public String parseFullName() throws XMLStreamException {
        if (this.mInputPtr >= this.mInputEnd) {
            loadMoreFromCurrent();
        }
        char[] cArr = this.mInputBuffer;
        int i10 = this.mInputPtr;
        this.mInputPtr = i10 + 1;
        return parseFullName(cArr[i10]);
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$ArrayArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public String parseFullName(char c10) throws XMLStreamException {
        if (!isNameStartChar(c10)) {
            if (c10 != ':') {
                if (c10 <= ' ') {
                    throwUnexpectedChar(c10, " (missing name?)");
                }
                throwUnexpectedChar(c10, " (expected a name start character)");
            } else if (this.mCfgNsEnabled) {
                throwNsColonException(parseFNameForError());
            }
        }
        int i10 = this.mInputPtr;
        int i11 = this.mInputEnd;
        int i12 = i10 - 1;
        int i13 = c10;
        while (i10 < i11) {
            char c11 = this.mInputBuffer[i10];
            if (c11 == ':') {
                if (this.mCfgNsEnabled) {
                    this.mInputPtr = i10;
                    throwNsColonException(new String(this.mInputBuffer, i12, i10 - i12) + parseFNameForError());
                }
            } else if (c11 < '-' || !isNameChar(c11)) {
                this.mInputPtr = i10;
                return this.mSymbols.findSymbol(this.mInputBuffer, i12, i10 - i12, i13);
            }
            i10++;
            i13 = (i13 * 31) + c11;
        }
        this.mInputPtr = i10;
        return parseFullName2(i12, i13);
    }

    public String parseFullName2(int i10, int i11) throws XMLStreamException {
        int i12 = this.mInputEnd - i10;
        char[] nameBuffer = getNameBuffer(i12 + 8);
        if (i12 > 0) {
            System.arraycopy(this.mInputBuffer, i10, nameBuffer, 0, i12);
        }
        int length = nameBuffer.length;
        while (true) {
            if (this.mInputPtr >= this.mInputEnd && !loadMoreFromCurrent()) {
                break;
            }
            char c10 = this.mInputBuffer[this.mInputPtr];
            if (c10 != ':') {
                if (c10 < '-' || !isNameChar(c10)) {
                    break;
                }
            } else if (this.mCfgNsEnabled) {
                throwNsColonException(new String(nameBuffer, 0, i12) + c10 + parseFNameForError());
            }
            this.mInputPtr++;
            if (i12 >= length) {
                char[] cArrExpandBy50Pct = expandBy50Pct(nameBuffer);
                this.mNameBuffer = cArrExpandBy50Pct;
                nameBuffer = cArrExpandBy50Pct;
                length = cArrExpandBy50Pct.length;
            }
            nameBuffer[i12] = c10;
            i11 = (i11 * 31) + c10;
            i12++;
        }
        return this.mSymbols.findSymbol(nameBuffer, 0, i12, i11);
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$ArrayArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public String parseLocalName(char c10) throws XMLStreamException {
        if (!isNameStartChar(c10)) {
            if (c10 == ':') {
                throwUnexpectedChar(c10, " (missing namespace prefix?)");
            }
            throwUnexpectedChar(c10, " (expected a name start character)");
        }
        int i10 = this.mInputPtr;
        int i11 = this.mInputEnd;
        int i12 = i10 - 1;
        char[] cArr = this.mInputBuffer;
        int i13 = c10;
        while (i10 < i11) {
            char c11 = cArr[i10];
            if (c11 < '-' || !isNameChar(c11)) {
                this.mInputPtr = i10;
                return this.mSymbols.findSymbol(this.mInputBuffer, i12, i10 - i12, i13);
            }
            i10++;
            i13 = (i13 * 31) + c11;
        }
        this.mInputPtr = i10;
        return parseLocalName2(i12, i13);
    }

    public String parseLocalName2(int i10, int i11) throws XMLStreamException {
        char c10;
        int i12 = this.mInputEnd - i10;
        char[] nameBuffer = getNameBuffer(i12 + 8);
        if (i12 > 0) {
            System.arraycopy(this.mInputBuffer, i10, nameBuffer, 0, i12);
        }
        int length = nameBuffer.length;
        while (true) {
            if ((this.mInputPtr >= this.mInputEnd && !loadMoreFromCurrent()) || (c10 = this.mInputBuffer[this.mInputPtr]) < '-' || !isNameChar(c10)) {
                break;
            }
            this.mInputPtr++;
            if (i12 >= length) {
                char[] cArrExpandBy50Pct = expandBy50Pct(nameBuffer);
                this.mNameBuffer = cArrExpandBy50Pct;
                nameBuffer = cArrExpandBy50Pct;
                length = cArrExpandBy50Pct.length;
            }
            nameBuffer[i12] = c10;
            i11 = (i11 * 31) + c10;
            i12++;
        }
        return this.mSymbols.findSymbol(nameBuffer, 0, i12, i11);
    }

    public final String parsePublicId(char c10, String str) throws XMLStreamException {
        char nextChar;
        char[] nameBuffer = getNameBuffer(-1);
        int i10 = 0;
        boolean z10 = false;
        while (true) {
            int i11 = this.mInputPtr;
            if (i11 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i11 + 1;
                nextChar = cArr[i11];
            } else {
                nextChar = getNextChar(str);
            }
            if (nextChar == c10) {
                break;
            }
            if (nextChar == '\n') {
                markLF();
            } else if (nextChar == '\r') {
                if (peekNext() == 10) {
                    this.mInputPtr++;
                }
            } else if (nextChar != ' ') {
                if (nextChar >= 128 || sPubidValidity[nextChar] != 1) {
                    throwUnexpectedChar(nextChar, " in public identifier");
                }
                if (i10 >= nameBuffer.length) {
                    nameBuffer = expandBy50Pct(nameBuffer);
                }
                if (z10) {
                    if (i10 > 0) {
                        int i12 = i10 + 1;
                        nameBuffer[i10] = ' ';
                        if (i12 >= nameBuffer.length) {
                            nameBuffer = expandBy50Pct(nameBuffer);
                        }
                        i10 = i12;
                    }
                    z10 = false;
                }
                nameBuffer[i10] = nextChar;
                i10++;
            }
            z10 = true;
        }
        return i10 == 0 ? "" : new String(nameBuffer, 0, i10);
    }

    public final String parseSystemId(char c10, boolean z10, String str) throws XMLStreamException {
        char nextChar;
        char[] nameBuffer = getNameBuffer(-1);
        int i10 = 0;
        while (true) {
            int i11 = this.mInputPtr;
            if (i11 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i11 + 1;
                nextChar = cArr[i11];
            } else {
                nextChar = getNextChar(str);
            }
            if (nextChar == c10) {
                break;
            }
            if (nextChar == '\n') {
                markLF();
            } else if (nextChar == '\r') {
                if (peekNext() == 10) {
                    this.mInputPtr++;
                    if (!z10) {
                        if (i10 >= nameBuffer.length) {
                            nameBuffer = expandBy50Pct(nameBuffer);
                        }
                        nameBuffer[i10] = CHAR_CR_LF_OR_NULL;
                        i10++;
                    }
                } else if (z10) {
                }
                nextChar = '\n';
            }
            if (i10 >= nameBuffer.length) {
                nameBuffer = expandBy50Pct(nameBuffer);
            }
            nameBuffer[i10] = nextChar;
            i10++;
        }
        return i10 == 0 ? "" : new String(nameBuffer, 0, i10);
    }

    public final void parseUntil(TextBuffer textBuffer, char c10, boolean z10, String str) throws XMLStreamException {
        char[] cArr;
        int i10;
        int i11;
        if (this.mInputPtr >= this.mInputEnd) {
            loadMore(str);
        }
        loop0: while (true) {
            cArr = this.mInputBuffer;
            int i12 = this.mInputEnd;
            int i13 = this.mInputPtr;
            while (true) {
                i10 = i13;
                while (true) {
                    if (i13 >= i12) {
                        break;
                    }
                    i11 = i13 + 1;
                    char c11 = cArr[i13];
                    if (c11 == c10) {
                        break loop0;
                    }
                    if (c11 == '\n') {
                        this.mInputPtr = i11;
                        markLF();
                    } else if (c11 != '\r') {
                        continue;
                    } else if (z10 || i11 >= i12) {
                        int i14 = (i11 - i10) - 1;
                        if (i14 > 0) {
                            textBuffer.append(cArr, i10, i14);
                        }
                        this.mInputPtr = i11;
                        if (getNextChar(str) != '\n') {
                            this.mInputPtr--;
                            textBuffer.append(z10 ? '\n' : CHAR_CR_LF_OR_NULL);
                        } else if (z10) {
                            textBuffer.append('\n');
                        } else {
                            textBuffer.append(CHAR_CR_LF_OR_NULL);
                            textBuffer.append('\n');
                        }
                        i13 = this.mInputPtr;
                        markLF();
                    } else {
                        if (cArr[i11] == '\n') {
                            i11 = i13 + 2;
                        }
                        this.mInputPtr = i11;
                        markLF();
                    }
                    i13 = i11;
                }
            }
            int i15 = i13 - i10;
            if (i15 > 0) {
                textBuffer.append(cArr, i10, i15);
            }
            loadMore(str);
        }
        int i16 = (i11 - i10) - 1;
        if (i16 > 0) {
            textBuffer.append(cArr, i10, i16);
        }
        this.mInputPtr = i11;
    }

    public final int peekNext() throws XMLStreamException {
        if (this.mInputPtr < this.mInputEnd || loadMoreFromCurrent()) {
            return this.mInputBuffer[this.mInputPtr];
        }
        return -1;
    }

    public final void pushback() {
        this.mInputPtr--;
    }

    public void reportProblem(String str, String str2, Object obj, Object obj2) throws XMLStreamException {
        XMLReporter xMLReporter = this.mConfig.getXMLReporter();
        if (xMLReporter != null) {
            _reportProblem(xMLReporter, str, MessageFormat.format(str2, obj, obj2), null);
        }
    }

    @Override // com.ctc.wstx.sr.InputProblemReporter
    public void reportProblem(Location location, String str, String str2, Object obj, Object obj2) throws XMLStreamException {
        XMLReporter xMLReporter = this.mConfig.getXMLReporter();
        if (xMLReporter != null) {
            if (obj != null || obj2 != null) {
                str2 = MessageFormat.format(str2, obj, obj2);
            }
            _reportProblem(xMLReporter, str, str2, location);
        }
    }

    @Override // com.ctc.wstx.sr.InputProblemReporter
    public void reportValidationProblem(String str) throws XMLStreamException {
        reportValidationProblem(new XMLValidationProblem(getLastCharLocation(), str, 2));
    }

    public void reportValidationProblem(String str, int i10) throws XMLStreamException {
        reportValidationProblem(new XMLValidationProblem(getLastCharLocation(), str, i10));
    }

    @Override // com.ctc.wstx.sr.InputProblemReporter
    public void reportValidationProblem(String str, Object obj, Object obj2) throws XMLStreamException {
        reportValidationProblem(MessageFormat.format(str, obj, obj2));
    }

    public void reportValidationProblem(Location location, String str) throws XMLStreamException {
        reportValidationProblem(new XMLValidationProblem(location, str));
    }

    @Override // com.ctc.wstx.sr.InputProblemReporter
    public void reportValidationProblem(XMLValidationProblem xMLValidationProblem) throws XMLStreamException {
        if (xMLValidationProblem.getSeverity() > 2) {
            throw WstxValidationException.create(xMLValidationProblem);
        }
        XMLReporter xMLReporter = this.mConfig.getXMLReporter();
        if (xMLReporter != null) {
            _reportProblem(xMLReporter, xMLValidationProblem);
        } else if (xMLValidationProblem.getSeverity() >= 2) {
            throw WstxValidationException.create(xMLValidationProblem);
        }
    }

    public int resolveCharOnlyEntity(boolean z10) throws XMLStreamException {
        int i10 = this.mInputEnd;
        int i11 = this.mInputPtr;
        int iInputInBuffer = i10 - i11;
        if (iInputInBuffer < 6) {
            this.mInputPtr = i11 - 1;
            if (ensureInput(6)) {
                iInputInBuffer = 6;
            } else {
                iInputInBuffer = inputInBuffer();
                if (iInputInBuffer < 3) {
                    throwUnexpectedEOF(ParsingErrorMsgs.SUFFIX_IN_ENTITY_REF);
                }
            }
            this.mInputPtr++;
        }
        char[] cArr = this.mInputBuffer;
        int i12 = this.mInputPtr;
        char c10 = cArr[i12];
        if (c10 == '#') {
            this.mInputPtr = i12 + 1;
            return resolveCharEnt(null, true);
        }
        if (!z10) {
            return 0;
        }
        if (c10 == 'a') {
            char c11 = cArr[i12 + 1];
            if (c11 == 'm') {
                if (iInputInBuffer < 4 || cArr[i12 + 2] != 'p' || cArr[i12 + 3] != ';') {
                    return 0;
                }
                this.mInputPtr = i12 + 4;
                return 38;
            }
            if (c11 != 'p' || iInputInBuffer < 5 || cArr[i12 + 2] != 'o' || cArr[i12 + 3] != 's' || cArr[i12 + 4] != ';') {
                return 0;
            }
            this.mInputPtr = i12 + 5;
            return 39;
        }
        if (c10 == 'l') {
            if (cArr[i12 + 1] != 't' || cArr[i12 + 2] != ';') {
                return 0;
            }
            this.mInputPtr = i12 + 3;
            return 60;
        }
        if (c10 == 'g') {
            if (cArr[i12 + 1] != 't' || cArr[i12 + 2] != ';') {
                return 0;
            }
            this.mInputPtr = i12 + 3;
            return 62;
        }
        if (c10 != 'q' || iInputInBuffer < 5 || cArr[i12 + 1] != 'u' || cArr[i12 + 2] != 'o' || cArr[i12 + 3] != 't' || cArr[i12 + 4] != ';') {
            return 0;
        }
        this.mInputPtr = i12 + 5;
        return 34;
    }

    public EntityDecl resolveNonCharEntity() throws XMLStreamException {
        int i10 = this.mInputEnd;
        int i11 = this.mInputPtr;
        int iInputInBuffer = i10 - i11;
        if (iInputInBuffer < 6) {
            this.mInputPtr = i11 - 1;
            if (ensureInput(6)) {
                iInputInBuffer = 6;
            } else {
                iInputInBuffer = inputInBuffer();
                if (iInputInBuffer < 3) {
                    throwUnexpectedEOF(ParsingErrorMsgs.SUFFIX_IN_ENTITY_REF);
                }
            }
            this.mInputPtr++;
        }
        char[] cArr = this.mInputBuffer;
        int i12 = this.mInputPtr;
        char c10 = cArr[i12];
        if (c10 == '#') {
            return null;
        }
        if (c10 == 'a') {
            char c11 = cArr[i12 + 1];
            if (c11 == 'm') {
                if (iInputInBuffer >= 4 && cArr[i12 + 2] == 'p' && cArr[i12 + 3] == ';') {
                    return null;
                }
            } else if (c11 == 'p' && iInputInBuffer >= 5 && cArr[i12 + 2] == 'o' && cArr[i12 + 3] == 's' && cArr[i12 + 4] == ';') {
                return null;
            }
        } else if (c10 == 'l') {
            if (cArr[i12 + 1] == 't' && cArr[i12 + 2] == ';') {
                return null;
            }
        } else if (c10 == 'g') {
            if (cArr[i12 + 1] == 't' && cArr[i12 + 2] == ';') {
                return null;
            }
        } else if (c10 == 'q' && iInputInBuffer >= 5 && cArr[i12 + 1] == 'u' && cArr[i12 + 2] == 'o' && cArr[i12 + 3] == 't' && cArr[i12 + 4] == ';') {
            return null;
        }
        this.mInputPtr = i12 + 1;
        String entityName = parseEntityName(c10);
        this.mCurrName = entityName;
        return findEntity(entityName, null);
    }

    public int resolveSimpleEntity(boolean z10) throws XMLStreamException {
        int i10;
        int i11;
        int iResolveCharEnt;
        int i12;
        int i13;
        char[] cArr = this.mInputBuffer;
        int i14 = this.mInputPtr;
        int i15 = i14 + 1;
        char c10 = cArr[i14];
        boolean zAllowsSurrogatePairEntities = this.mConfig.allowsSurrogatePairEntities();
        if (c10 == '#') {
            int i16 = this.mInputEnd;
            this.mInputPtr = i15;
            int iResolveCharEnt2 = resolveCharEnt(null, false);
            int i17 = this.mInputPtr;
            char c11 = cArr[i17 - 1];
            if (!zAllowsSurrogatePairEntities || iResolveCharEnt2 < 55296 || iResolveCharEnt2 > 56319) {
                iResolveCharEnt = 0;
            } else {
                if (c11 != ';' || (i12 = i17 + 1) >= i16) {
                    reportNoSurrogatePair(iResolveCharEnt2);
                } else {
                    c11 = cArr[i17];
                    if (c11 != '&' || (i13 = i17 + 2) >= i16) {
                        reportNoSurrogatePair(iResolveCharEnt2);
                        i17 = i12;
                    } else {
                        c11 = cArr[i12];
                        if (c11 != '#' || i17 + 3 >= i16) {
                            reportNoSurrogatePair(iResolveCharEnt2);
                            i17 = i13;
                        } else {
                            try {
                                this.mInputPtr = i13;
                                iResolveCharEnt = resolveCharEnt(null, false);
                                try {
                                    i17 = this.mInputPtr;
                                    try {
                                        c11 = cArr[i17 - 1];
                                    } catch (WstxUnexpectedCharException unused) {
                                        reportNoSurrogatePair(iResolveCharEnt2);
                                    }
                                } catch (WstxUnexpectedCharException unused2) {
                                    i17 = i13;
                                }
                            } catch (WstxUnexpectedCharException unused3) {
                                i17 = i13;
                                iResolveCharEnt = 0;
                            }
                        }
                    }
                }
                iResolveCharEnt = 0;
            }
            if (c11 == ';') {
                this.mInputPtr = i17;
                if (!zAllowsSurrogatePairEntities || iResolveCharEnt <= 0) {
                    validateChar(iResolveCharEnt2);
                    return iResolveCharEnt2;
                }
                if (iResolveCharEnt < 56320 || iResolveCharEnt > 57343) {
                    reportInvalidSurrogatePair(iResolveCharEnt2, iResolveCharEnt);
                }
                return ((iResolveCharEnt2 - InvalidCharHandler.FailingHandler.SURR1_FIRST) * 1024) + 65536 + (iResolveCharEnt - 56320);
            }
        } else if (z10) {
            if (c10 == 'a') {
                int i18 = i14 + 2;
                char c12 = cArr[i15];
                if (c12 == 'm') {
                    int i19 = i14 + 3;
                    if (cArr[i18] == 'p' && i19 < this.mInputEnd) {
                        int i20 = i14 + 4;
                        if (cArr[i19] == ';') {
                            this.mInputPtr = i20;
                            return 38;
                        }
                    }
                } else if (c12 == 'p') {
                    int i21 = i14 + 3;
                    if (cArr[i18] == 'o' && i21 < (i11 = this.mInputEnd)) {
                        int i22 = i14 + 4;
                        if (cArr[i21] == 's' && i22 < i11) {
                            int i23 = i14 + 5;
                            if (cArr[i22] == ';') {
                                this.mInputPtr = i23;
                                return 39;
                            }
                        }
                    }
                }
            } else if (c10 == 'g') {
                int i24 = i14 + 2;
                if (cArr[i15] == 't') {
                    int i25 = i14 + 3;
                    if (cArr[i24] == ';') {
                        this.mInputPtr = i25;
                        return 62;
                    }
                }
            } else if (c10 == 'l') {
                int i26 = i14 + 2;
                if (cArr[i15] == 't') {
                    int i27 = i14 + 3;
                    if (cArr[i26] == ';') {
                        this.mInputPtr = i27;
                        return 60;
                    }
                }
            } else if (c10 == 'q') {
                int i28 = i14 + 2;
                if (cArr[i15] == 'u') {
                    int i29 = i14 + 3;
                    if (cArr[i28] == 'o' && i29 < (i10 = this.mInputEnd)) {
                        int i30 = i14 + 4;
                        if (cArr[i29] == 't' && i30 < i10) {
                            int i31 = i14 + 5;
                            if (cArr[i30] == ';') {
                                this.mInputPtr = i31;
                                return 34;
                            }
                        }
                    }
                }
            }
        }
        return 0;
    }

    public final boolean skipCRLF(char c10) throws XMLStreamException {
        boolean z10;
        if (c10 == '\r' && peekNext() == 10) {
            this.mInputPtr++;
            z10 = true;
        } else {
            z10 = false;
        }
        this.mCurrInputRow++;
        this.mCurrInputRowStart = this.mInputPtr;
        return z10;
    }

    public int skipFullName(char c10) throws XMLStreamException {
        char nextChar;
        int i10 = 1;
        if (!isNameStartChar(c10)) {
            this.mInputPtr--;
            return 0;
        }
        while (true) {
            int i11 = this.mInputPtr;
            if (i11 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i11 + 1;
                nextChar = cArr[i11];
            } else {
                nextChar = getNextChar(ParsingErrorMsgs.SUFFIX_EOF_EXP_NAME);
            }
            if (nextChar != ':' && !isNameChar(nextChar)) {
                return i10;
            }
            i10++;
        }
    }

    public void throwFromIOE(IOException iOException) throws WstxException {
        throw new WstxIOException(iOException);
    }

    public void throwFromStrE(XMLStreamException xMLStreamException) throws WstxException {
        if (!(xMLStreamException instanceof WstxException)) {
            throw new WstxException(xMLStreamException);
        }
        throw ((WstxException) xMLStreamException);
    }

    public WstxException throwInvalidSpace(int i10, boolean z10) throws WstxException {
        WstxException wstxUnexpectedCharException;
        char c10 = (char) i10;
        if (c10 == 0) {
            wstxUnexpectedCharException = constructNullCharException();
        } else {
            String strD = "Illegal character (" + WstxInputData.getCharDesc(c10) + ")";
            if (this.mXml11) {
                strD = a.d(strD, " [note: in XML 1.1, it could be included via entity expansion]");
            }
            wstxUnexpectedCharException = new WstxUnexpectedCharException(strD, getLastCharLocation(), c10);
        }
        if (z10) {
            return wstxUnexpectedCharException;
        }
        throw wstxUnexpectedCharException;
    }

    public void throwInvalidSpace(int i10) throws WstxException {
        throwInvalidSpace(i10, false);
    }

    public void throwLazyError(Exception exc) {
        if (exc instanceof XMLStreamException) {
            WstxLazyException.throwLazily((XMLStreamException) exc);
        }
        ExceptionUtil.throwRuntimeException(exc);
    }

    public void throwNullChar() throws WstxException {
        throw constructNullCharException();
    }

    public void throwNullParent(WstxInputSource wstxInputSource) {
        throw new IllegalStateException(ErrorConsts.ERR_INTERNAL);
    }

    @Override // com.ctc.wstx.sr.InputProblemReporter
    public void throwParseError(String str) throws XMLStreamException {
        throwParseError(str, null, null);
    }

    @Override // com.ctc.wstx.sr.InputProblemReporter
    public void throwParseError(String str, Object obj, Object obj2) throws XMLStreamException {
        if (obj != null || obj2 != null) {
            str = MessageFormat.format(str, obj, obj2);
        }
        throw constructWfcException(str);
    }

    public void throwUnexpectedChar(int i10, String str) throws WstxException {
        char c10 = (char) i10;
        throw new WstxUnexpectedCharException("Unexpected character " + WstxInputData.getCharDesc(c10) + str, getLastCharLocation(), c10);
    }

    public void throwUnexpectedEOB(String str) throws WstxException {
        if (str == null) {
            str = "";
        }
        throw new WstxEOFException("Unexpected end of input block".concat(str), getLastCharLocation());
    }

    public void throwUnexpectedEOF(String str) throws WstxException {
        if (str == null) {
            str = "";
        }
        throw new WstxEOFException("Unexpected EOF".concat(str), getLastCharLocation());
    }

    public WstxException throwWfcException(String str, boolean z10) throws WstxException {
        WstxException wstxExceptionConstructWfcException = constructWfcException(str);
        if (z10) {
            return wstxExceptionConstructWfcException;
        }
        throw wstxExceptionConstructWfcException;
    }

    public String tokenTypeDesc(int i10) {
        return ErrorConsts.tokenTypeDesc(i10);
    }

    public void verifyLimit(String str, long j, long j10) throws XMLStreamException {
        if (j10 > j) {
            throw constructLimitViolation(str, j);
        }
    }
}
