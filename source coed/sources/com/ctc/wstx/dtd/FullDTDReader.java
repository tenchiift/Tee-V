package com.ctc.wstx.dtd;

import a0.a;
import a0.g;
import androidx.appcompat.app.q;
import androidx.appcompat.app.r;
import androidx.appcompat.widget.p;
import androidx.appcompat.widget.y;
import androidx.transition.j;
import com.ctc.wstx.api.InvalidCharHandler;
import com.ctc.wstx.api.ReaderConfig;
import com.ctc.wstx.cfg.ErrorConsts;
import com.ctc.wstx.cfg.ParsingErrorMsgs;
import com.ctc.wstx.ent.EntityDecl;
import com.ctc.wstx.ent.IntEntity;
import com.ctc.wstx.ent.ParsedExtEntity;
import com.ctc.wstx.ent.UnparsedExtEntity;
import com.ctc.wstx.evt.WNotationDeclaration;
import com.ctc.wstx.exc.WstxIOException;
import com.ctc.wstx.io.WstxInputData;
import com.ctc.wstx.io.WstxInputLocation;
import com.ctc.wstx.io.WstxInputSource;
import com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDParser;
import com.ctc.wstx.util.InternCache;
import com.ctc.wstx.util.PrefixedName;
import com.ctc.wstx.util.SymbolTable;
import com.ctc.wstx.util.TextBuffer;
import com.ctc.wstx.util.WordResolver;
import com.huawei.openalliance.ad.constant.w;
import java.io.IOException;
import java.io.Writer;
import java.net.URL;
import java.text.MessageFormat;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.Set;
import java.util.TreeSet;
import javax.xml.stream.Location;
import javax.xml.stream.XMLReporter;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.events.NotationDeclaration;
import org.codehaus.stax2.XMLStreamLocation2;
import org.codehaus.stax2.validation.XMLValidationProblem;

/* JADX INFO: loaded from: classes.dex */
public class FullDTDReader extends MinimalDTDReader {
    static final Boolean ENTITY_EXP_GE = Boolean.FALSE;
    static final Boolean ENTITY_EXP_PE = Boolean.TRUE;
    static final boolean INTERN_SHARED_NAMES = false;
    final PrefixedName mAccessKey;
    boolean mAnyDTDppFeatures;
    final boolean mCfgFullyValidating;
    final boolean mCfgSupportDTDPP;
    boolean mCheckForbiddenPEs;
    final int mConfigFlags;
    DefaultAttrValue mCurrAttrDefault;
    String mCurrDeclaration;
    String mDefaultNsURI;
    LinkedHashMap<PrefixedName, DTDElement> mElements;
    final DTDEventListener mEventListener;
    boolean mExpandingPE;
    DTDWriter mFlattenWriter;
    HashMap<String, EntityDecl> mGeneralEntities;
    int mIncludeCount;
    HashMap<String, String> mNamespaces;
    HashMap<String, Location> mNotationForwardRefs;
    HashMap<String, NotationDeclaration> mNotations;
    HashMap<String, EntityDecl> mParamEntities;
    final HashMap<String, EntityDecl> mPredefdGEs;
    final HashMap<String, NotationDeclaration> mPredefdNotations;
    final HashMap<String, EntityDecl> mPredefdPEs;
    Set<String> mRefdGEs;
    Set<String> mRefdPEs;
    HashMap<String, String> mSharedEnumValues;
    HashMap<PrefixedName, PrefixedName> mSharedNames;
    transient TextBuffer mTextBuffer;
    boolean mUsesPredefdEntities;
    boolean mUsesPredefdNotations;
    TextBuffer mValueBuffer;

    private FullDTDReader(WstxInputSource wstxInputSource, ReaderConfig readerConfig, DTDSubset dTDSubset, boolean z10, int i10) {
        this(wstxInputSource, readerConfig, true, dTDSubset, z10, i10);
        wstxInputSource.initInputLocation(this, this.mCurrDepth, 0);
    }

    private FullDTDReader(WstxInputSource wstxInputSource, ReaderConfig readerConfig, boolean z10, int i10) {
        this(wstxInputSource, readerConfig, false, null, z10, i10);
    }

    private FullDTDReader(WstxInputSource wstxInputSource, ReaderConfig readerConfig, boolean z10, DTDSubset dTDSubset, boolean z11, int i10) {
        super(wstxInputSource, readerConfig, z10);
        this.mUsesPredefdEntities = false;
        this.mUsesPredefdNotations = false;
        this.mSharedNames = null;
        this.mSharedEnumValues = null;
        this.mCurrAttrDefault = null;
        this.mExpandingPE = false;
        this.mValueBuffer = null;
        this.mIncludeCount = 0;
        this.mCheckForbiddenPEs = false;
        this.mAnyDTDppFeatures = false;
        this.mDefaultNsURI = "";
        this.mNamespaces = null;
        this.mFlattenWriter = null;
        this.mTextBuffer = null;
        this.mAccessKey = new PrefixedName(null, null);
        this.mDocXmlVersion = i10;
        this.mXml11 = readerConfig.isXml11();
        int configFlags = readerConfig.getConfigFlags();
        this.mConfigFlags = configFlags;
        this.mCfgSupportDTDPP = (configFlags & 524288) != 0;
        this.mCfgFullyValidating = z11;
        this.mUsesPredefdEntities = false;
        this.mParamEntities = null;
        this.mRefdPEs = null;
        this.mRefdGEs = null;
        this.mGeneralEntities = null;
        HashMap<String, EntityDecl> parameterEntityMap = dTDSubset == null ? null : dTDSubset.getParameterEntityMap();
        if (parameterEntityMap == null || parameterEntityMap.isEmpty()) {
            this.mPredefdPEs = null;
        } else {
            this.mPredefdPEs = parameterEntityMap;
        }
        HashMap<String, EntityDecl> generalEntityMap = dTDSubset == null ? null : dTDSubset.getGeneralEntityMap();
        if (generalEntityMap == null || generalEntityMap.isEmpty()) {
            this.mPredefdGEs = null;
        } else {
            this.mPredefdGEs = generalEntityMap;
        }
        HashMap<String, NotationDeclaration> notationMap = dTDSubset == null ? null : dTDSubset.getNotationMap();
        if (notationMap == null || notationMap.isEmpty()) {
            this.mPredefdNotations = null;
        } else {
            this.mPredefdNotations = notationMap;
        }
        this.mEventListener = this.mConfig.getDTDEventListener();
    }

    private void _reportBadDirective(String str) throws XMLStreamException {
        String strB = a.b("Unrecognized DTD directive '<!", str, " >'; expected ATTLIST, ELEMENT, ENTITY or NOTATION");
        if (this.mCfgSupportDTDPP) {
            strB = a9.a.d(strB, " (or, for DTD++, TARGETNS)");
        }
        _reportWFCViolation(strB);
    }

    private void _reportUndefinedNotationRefs() throws XMLStreamException {
        int size = this.mNotationForwardRefs.size();
        _reportVCViolation(j.g(p.b(size, "", " referenced notation"), size != 1 ? "s" : "", " undefined: first one '", this.mNotationForwardRefs.keySet().iterator().next(), "'"));
    }

    private void _reportVCViolation(String str) throws XMLStreamException {
        if (this.mCfgFullyValidating) {
            reportValidationProblem(str, 2);
        } else {
            reportValidationProblem(str, 1);
        }
    }

    private void _reportWFCViolation(String str) throws XMLStreamException {
        throwParseError(str);
    }

    private void _reportWFCViolation(String str, Object obj) throws XMLStreamException {
        throwParseError(str, obj, null);
    }

    private void _reportWarning(XMLReporter xMLReporter, String str, String str2, Location location) throws XMLStreamException {
        if (xMLReporter != null) {
            xMLReporter.report(str2, str, new XMLValidationProblem(location, str2, 1, str), location);
        }
    }

    private String attrDesc(Object obj, PrefixedName prefixedName) {
        return "Attribute '" + prefixedName + "' (of element <" + obj + ">)";
    }

    private void checkInclusion() throws XMLStreamException {
        String dTDKeyword;
        if (!this.mIsExternal && this.mInput == this.mRootInput) {
            _reportWFCViolation("Internal DTD subset can not use (INCLUDE/IGNORE) directives (except via external entities)");
        }
        char cSkipDtdWs = skipDtdWs(true);
        if (cSkipDtdWs != 'I') {
            dTDKeyword = readDTDKeyword(String.valueOf(cSkipDtdWs));
        } else {
            char cDtdNextFromCurr = dtdNextFromCurr();
            if (cDtdNextFromCurr == 'G') {
                String strCheckDTDKeyword = checkDTDKeyword("NORE");
                if (strCheckDTDKeyword == null) {
                    handleIgnored();
                    return;
                }
                dTDKeyword = "IG".concat(strCheckDTDKeyword);
            } else if (cDtdNextFromCurr == 'N') {
                String strCheckDTDKeyword2 = checkDTDKeyword("CLUDE");
                if (strCheckDTDKeyword2 == null) {
                    handleIncluded();
                    return;
                }
                dTDKeyword = "IN".concat(strCheckDTDKeyword2);
            } else {
                this.mInputPtr--;
                dTDKeyword = readDTDKeyword("I");
            }
        }
        _reportWFCViolation(a.b("Unrecognized directive '", dTDKeyword, "'; expected either 'IGNORE' or 'INCLUDE'"));
    }

    private boolean checkPublicSystemKeyword(char c10) throws XMLStreamException {
        String dTDKeyword;
        if (c10 == 'P') {
            String strCheckDTDKeyword = checkDTDKeyword("UBLIC");
            if (strCheckDTDKeyword == null) {
                return true;
            }
            dTDKeyword = "P".concat(strCheckDTDKeyword);
        } else if (c10 == 'S') {
            String strCheckDTDKeyword2 = checkDTDKeyword("YSTEM");
            if (strCheckDTDKeyword2 == null) {
                return false;
            }
            dTDKeyword = "S".concat(strCheckDTDKeyword2);
        } else {
            if (!isNameStartChar(c10)) {
                throwDTDUnexpectedChar(c10, "; expected 'PUBLIC' or 'SYSTEM' keyword");
            }
            dTDKeyword = readDTDKeyword(String.valueOf(c10));
        }
        _reportWFCViolation(a.b("Unrecognized keyword '", dTDKeyword, "'; expected 'PUBLIC' or 'SYSTEM'"));
        return false;
    }

    private static char combineArities(char c10, char c11) {
        if (c10 != c11) {
            if (c10 == ' ') {
                return c11;
            }
            if (c11 != ' ') {
                return '*';
            }
        }
        return c10;
    }

    private char dtdNextIfAvailable() throws XMLStreamException {
        char c10;
        int i10 = this.mInputPtr;
        if (i10 < this.mInputEnd) {
            char[] cArr = this.mInputBuffer;
            this.mInputPtr = i10 + 1;
            c10 = cArr[i10];
        } else {
            int iPeekNext = peekNext();
            if (iPeekNext < 0) {
                return (char) 0;
            }
            this.mInputPtr++;
            c10 = (char) iPeekNext;
        }
        if (c10 == 0) {
            throwNullChar();
        }
        return c10;
    }

    private String elemDesc(Object obj) {
        return "Element <" + obj + ">)";
    }

    private String entityDesc(WstxInputSource wstxInputSource) {
        return "Entity &" + wstxInputSource.getEntityId() + w.aG;
    }

    private void expandPE() throws XMLStreamException {
        char cDtdNextFromCurr;
        String dTDName;
        char cDtdNextFromCurr2;
        char cDtdNextFromCurr3;
        if (this.mCheckForbiddenPEs) {
            throwForbiddenPE();
        }
        DTDWriter dTDWriter = this.mFlattenWriter;
        if (dTDWriter != null) {
            dTDWriter.flush(this.mInputBuffer, this.mInputPtr - 1);
            this.mFlattenWriter.disableOutput();
            int i10 = this.mInputPtr;
            if (i10 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i10 + 1;
                cDtdNextFromCurr3 = cArr[i10];
            } else {
                cDtdNextFromCurr3 = dtdNextFromCurr();
            }
            dTDName = readDTDName(cDtdNextFromCurr3);
            try {
                int i11 = this.mInputPtr;
                if (i11 < this.mInputEnd) {
                    char[] cArr2 = this.mInputBuffer;
                    this.mInputPtr = i11 + 1;
                    cDtdNextFromCurr2 = cArr2[i11];
                } else {
                    cDtdNextFromCurr2 = dtdNextFromCurr();
                }
                this.mFlattenWriter.enableOutput(this.mInputPtr);
            } catch (Throwable th2) {
                this.mFlattenWriter.enableOutput(this.mInputPtr);
                throw th2;
            }
        } else {
            int i12 = this.mInputPtr;
            if (i12 < this.mInputEnd) {
                char[] cArr3 = this.mInputBuffer;
                this.mInputPtr = i12 + 1;
                cDtdNextFromCurr = cArr3[i12];
            } else {
                cDtdNextFromCurr = dtdNextFromCurr();
            }
            dTDName = readDTDName(cDtdNextFromCurr);
            int i13 = this.mInputPtr;
            if (i13 < this.mInputEnd) {
                char[] cArr4 = this.mInputBuffer;
                this.mInputPtr = i13 + 1;
                cDtdNextFromCurr2 = cArr4[i13];
            } else {
                cDtdNextFromCurr2 = dtdNextFromCurr();
            }
        }
        if (cDtdNextFromCurr2 != ';') {
            throwDTDUnexpectedChar(cDtdNextFromCurr2, "; expected ';' to end parameter entity name");
        }
        this.mExpandingPE = true;
        expandEntity(dTDName, true, ENTITY_EXP_PE);
    }

    private PrefixedName findSharedName(String str, String str2) {
        HashMap<PrefixedName, PrefixedName> map = this.mSharedNames;
        if (map == null) {
            map = new HashMap<>();
            this.mSharedNames = map;
        } else {
            PrefixedName prefixedName = this.mAccessKey;
            prefixedName.reset(str, str2);
            PrefixedName prefixedName2 = map.get(prefixedName);
            if (prefixedName2 != null) {
                return prefixedName2;
            }
        }
        PrefixedName prefixedName3 = new PrefixedName(str, str2);
        map.put(prefixedName3, prefixedName3);
        return prefixedName3;
    }

    public static DTDSubset flattenExternalSubset(WstxInputSource wstxInputSource, Writer writer, boolean z10, boolean z11, boolean z12) throws Throwable {
        FullDTDReader fullDTDReader = new FullDTDReader(wstxInputSource, ReaderConfig.createFullDefaults().createNonShared(new SymbolTable()), null, true, 0);
        fullDTDReader.setFlattenWriter(writer, z10, z11, z12);
        DTDSubset dtd = fullDTDReader.parseDTD();
        fullDTDReader.flushFlattenWriter();
        writer.flush();
        return dtd;
    }

    private void flushFlattenWriter() throws XMLStreamException {
        this.mFlattenWriter.flush(this.mInputBuffer, this.mInputPtr);
    }

    private LinkedHashMap<PrefixedName, DTDElement> getElementMap() {
        LinkedHashMap<PrefixedName, DTDElement> linkedHashMap = this.mElements;
        if (linkedHashMap != null) {
            return linkedHashMap;
        }
        LinkedHashMap<PrefixedName, DTDElement> linkedHashMap2 = new LinkedHashMap<>();
        this.mElements = linkedHashMap2;
        return linkedHashMap2;
    }

    private char getNextExpanded() throws XMLStreamException {
        char nextChar;
        while (true) {
            int i10 = this.mInputPtr;
            if (i10 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i10 + 1;
                nextChar = cArr[i10];
            } else {
                nextChar = getNextChar(getErrorMsg());
            }
            if (nextChar != '%') {
                return nextChar;
            }
            expandPE();
        }
    }

    private TextBuffer getTextBuffer() {
        TextBuffer textBuffer = this.mTextBuffer;
        if (textBuffer == null) {
            TextBuffer textBufferCreateTemporaryBuffer = TextBuffer.createTemporaryBuffer();
            this.mTextBuffer = textBufferCreateTemporaryBuffer;
            textBufferCreateTemporaryBuffer.resetInitialized();
        } else {
            textBuffer.resetWithEmpty();
        }
        return this.mTextBuffer;
    }

    private void handleAttlistDecl() throws XMLStreamException {
        PrefixedName dTDQName = readDTDQName(skipObligatoryDtdWs());
        XMLStreamLocation2 startLocation = getStartLocation();
        LinkedHashMap<PrefixedName, DTDElement> elementMap = getElementMap();
        DTDElement dTDElementCreatePlaceholder = elementMap.get(dTDQName);
        if (dTDElementCreatePlaceholder == null) {
            dTDElementCreatePlaceholder = DTDElement.createPlaceholder(this.mConfig, startLocation, dTDQName);
            elementMap.put(dTDQName, dTDElementCreatePlaceholder);
        }
        int i10 = 0;
        while (true) {
            char nextExpanded = getNextExpanded();
            if (WstxInputData.isSpaceChar(nextExpanded)) {
                this.mInputPtr--;
                nextExpanded = skipDtdWs(true);
            }
            if (nextExpanded == '>') {
                return;
            }
            handleAttrDecl(dTDElementCreatePlaceholder, nextExpanded, i10, startLocation);
            i10++;
        }
    }

    /* JADX WARN: Code duplicated, block: B:67:0x011e  */
    private void handleAttrDecl(DTDElement dTDElement, char c10, int i10, Location location) throws XMLStreamException {
        WordResolver enumerated;
        int i11;
        FullDTDReader fullDTDReader;
        Location location2;
        DefaultAttrValue defaultAttrValue;
        PrefixedName prefixedName;
        DTDAttribute dTDAttributeAddAttribute;
        DTDElement dTDElement2;
        FullDTDReader fullDTDReader2;
        Location location3;
        FullDTDReader fullDTDReader3;
        DefaultAttrValue defaultAttrValueConstructImplied;
        PrefixedName dTDQName = readDTDQName(c10);
        char cSkipObligatoryDtdWs = skipObligatoryDtdWs();
        if (cSkipObligatoryDtdWs == '(') {
            enumerated = parseEnumerated(dTDElement, dTDQName, false);
            i11 = 1;
        } else {
            String dTDName = readDTDName(cSkipObligatoryDtdWs);
            char cCharAt = dTDName.charAt(0);
            if (cCharAt == 'C') {
                if (dTDName != "CDATA") {
                }
                enumerated = null;
                i11 = 0;
            } else if (cCharAt != 'E') {
                if (cCharAt != 'I') {
                    if (cCharAt == 'N') {
                        if (dTDName == DTDParser.TYPE_NOTATION) {
                            char cSkipObligatoryDtdWs2 = skipObligatoryDtdWs();
                            if (cSkipObligatoryDtdWs2 != '(') {
                                throwDTDUnexpectedChar(cSkipObligatoryDtdWs2, "Excepted '(' to start the list of NOTATION ids");
                            }
                            enumerated = parseEnumerated(dTDElement, dTDQName, true);
                            i11 = 7;
                        } else if (dTDName == DTDParser.TYPE_NMTOKEN) {
                            enumerated = null;
                            i11 = 8;
                        } else if (dTDName == DTDParser.TYPE_NMTOKENS) {
                            enumerated = null;
                            i11 = 9;
                        }
                    }
                } else if (dTDName == DTDParser.TYPE_ID) {
                    enumerated = null;
                    i11 = 2;
                } else if (dTDName == DTDParser.TYPE_IDREF) {
                    enumerated = null;
                    i11 = 3;
                } else if (dTDName == DTDParser.TYPE_IDREFS) {
                    enumerated = null;
                    i11 = 4;
                }
            } else if (dTDName == DTDParser.TYPE_ENTITY) {
                enumerated = null;
                i11 = 5;
            } else if (dTDName == DTDParser.TYPE_ENTITIES) {
                enumerated = null;
                i11 = 6;
            }
            StringBuilder sbB = r.b("Unrecognized attribute type '", dTDName, "'");
            sbB.append(ErrorConsts.ERR_DTD_ATTR_TYPE);
            throwDTDAttrError(sbB.toString(), dTDElement, dTDQName);
            enumerated = null;
            i11 = 0;
        }
        char cSkipObligatoryDtdWs3 = skipObligatoryDtdWs();
        if (cSkipObligatoryDtdWs3 == '#') {
            String dTDName2 = readDTDName(getNextExpanded());
            if (dTDName2 == "REQUIRED") {
                defaultAttrValueConstructImplied = DefaultAttrValue.constructRequired();
            } else {
                if (dTDName2 == "IMPLIED") {
                    defaultAttrValueConstructImplied = DefaultAttrValue.constructImplied();
                } else {
                    if (dTDName2 != "FIXED") {
                        throwDTDAttrError("Unrecognized attribute default value directive #" + dTDName2 + ErrorConsts.ERR_DTD_DEFAULT_TYPE, dTDElement, dTDQName);
                        return;
                    }
                    DefaultAttrValue defaultAttrValueConstructFixed = DefaultAttrValue.constructFixed();
                    location3 = location;
                    parseAttrDefaultValue(defaultAttrValueConstructFixed, skipObligatoryDtdWs(), dTDQName, location3, true);
                    fullDTDReader3 = this;
                    defaultAttrValueConstructImplied = defaultAttrValueConstructFixed;
                }
                DefaultAttrValue defaultAttrValue2 = defaultAttrValueConstructImplied;
                fullDTDReader = fullDTDReader3;
                location2 = location3;
                defaultAttrValue = defaultAttrValue2;
            }
            location3 = location;
            fullDTDReader3 = this;
            DefaultAttrValue defaultAttrValue3 = defaultAttrValueConstructImplied;
            fullDTDReader = fullDTDReader3;
            location2 = location3;
            defaultAttrValue = defaultAttrValue3;
        } else {
            DefaultAttrValue defaultAttrValueConstructOptional = DefaultAttrValue.constructOptional();
            fullDTDReader = this;
            fullDTDReader.parseAttrDefaultValue(defaultAttrValueConstructOptional, cSkipObligatoryDtdWs3, dTDQName, location, false);
            defaultAttrValue = defaultAttrValueConstructOptional;
        }
        if (i11 == 2) {
            location2 = location;
            if (!defaultAttrValue.hasDefaultValue()) {
                location2 = location;
                if (fullDTDReader.mConfig.willDoXmlIdTyping() && dTDQName.isXmlReservedAttr(fullDTDReader.mCfgNsEnabled, "id")) {
                    checkXmlIdAttr(i11);
                }
            } else if (fullDTDReader.mCfgFullyValidating) {
                throwDTDAttrError("has type ID; can not have a default (or #FIXED) value (XML 1.0/#3.3.1)", dTDElement, dTDQName);
            }
        } else {
            location2 = location;
            if (fullDTDReader.mConfig.willDoXmlIdTyping()) {
                checkXmlIdAttr(i11);
            }
        }
        if (dTDQName.isXmlReservedAttr(fullDTDReader.mCfgNsEnabled, "space")) {
            checkXmlSpaceAttr(i11, enumerated);
        }
        if (!fullDTDReader.mCfgNsEnabled || !dTDQName.isaNsDeclaration()) {
            FullDTDReader fullDTDReader4 = fullDTDReader;
            prefixedName = dTDQName;
            dTDAttributeAddAttribute = dTDElement.addAttribute(fullDTDReader4, prefixedName, i11, defaultAttrValue, enumerated, fullDTDReader.mCfgFullyValidating);
            dTDElement2 = dTDElement;
            fullDTDReader2 = fullDTDReader4;
        } else {
            if (!defaultAttrValue.hasDefaultValue()) {
                return;
            }
            FullDTDReader fullDTDReader5 = fullDTDReader;
            prefixedName = dTDQName;
            dTDAttributeAddAttribute = dTDElement.addNsDefault(fullDTDReader5, prefixedName, i11, defaultAttrValue, fullDTDReader.mCfgFullyValidating);
            dTDElement2 = dTDElement;
            fullDTDReader2 = fullDTDReader5;
        }
        PrefixedName prefixedName2 = prefixedName;
        if (dTDAttributeAddAttribute == null) {
            XMLReporter xMLReporter = fullDTDReader2.mConfig.getXMLReporter();
            if (xMLReporter != null) {
                _reportWarning(xMLReporter, ErrorConsts.WT_ATTR_DECL, MessageFormat.format(ErrorConsts.W_DTD_ATTR_REDECL, prefixedName2, dTDElement2), location2);
                return;
            }
            return;
        }
        if (defaultAttrValue.hasDefaultValue()) {
            dTDAttributeAddAttribute.normalizeDefault();
            if (fullDTDReader2.mCfgFullyValidating) {
                dTDAttributeAddAttribute.validateDefault(this, true);
            }
        }
    }

    private void handleDeclaration(char c10) throws XMLStreamException {
        String dTDKeyword;
        this.mCurrDepth = 1;
        try {
            if (c10 == 'A') {
                String strCheckDTDKeyword = checkDTDKeyword("TTLIST");
                if (strCheckDTDKeyword == null) {
                    this.mCurrDeclaration = "ATTLIST";
                    handleAttlistDecl();
                } else {
                    dTDKeyword = "A".concat(strCheckDTDKeyword);
                    _reportBadDirective(dTDKeyword);
                }
            } else if (c10 == 'E') {
                char cDtdNextFromCurr = dtdNextFromCurr();
                if (cDtdNextFromCurr == 'N') {
                    String strCheckDTDKeyword2 = checkDTDKeyword("TITY");
                    if (strCheckDTDKeyword2 == null) {
                        this.mCurrDeclaration = DTDParser.TYPE_ENTITY;
                        handleEntityDecl(false);
                    } else {
                        dTDKeyword = "EN".concat(strCheckDTDKeyword2);
                        _reportBadDirective(dTDKeyword);
                    }
                } else {
                    if (cDtdNextFromCurr == 'L') {
                        String strCheckDTDKeyword3 = checkDTDKeyword("EMENT");
                        if (strCheckDTDKeyword3 == null) {
                            this.mCurrDeclaration = "ELEMENT";
                            handleElementDecl();
                        } else {
                            dTDKeyword = "EL".concat(strCheckDTDKeyword3);
                        }
                    } else {
                        dTDKeyword = readDTDKeyword("E" + cDtdNextFromCurr);
                    }
                    _reportBadDirective(dTDKeyword);
                }
            } else if (c10 == 'N') {
                String strCheckDTDKeyword4 = checkDTDKeyword("OTATION");
                if (strCheckDTDKeyword4 == null) {
                    this.mCurrDeclaration = DTDParser.TYPE_NOTATION;
                    handleNotationDecl();
                } else {
                    dTDKeyword = "N".concat(strCheckDTDKeyword4);
                    _reportBadDirective(dTDKeyword);
                }
            } else {
                if (c10 == 'T' && this.mCfgSupportDTDPP) {
                    String strCheckDTDKeyword5 = checkDTDKeyword("ARGETNS");
                    if (strCheckDTDKeyword5 == null) {
                        this.mCurrDeclaration = "TARGETNS";
                        handleTargetNsDecl();
                    } else {
                        dTDKeyword = "T".concat(strCheckDTDKeyword5);
                    }
                } else {
                    dTDKeyword = readDTDKeyword(String.valueOf(c10));
                }
                _reportBadDirective(dTDKeyword);
            }
            if (this.mInput.getScopeId() > 0) {
                handleGreedyEntityProblem(this.mInput);
            }
            this.mCurrDepth = 0;
            this.mCurrDeclaration = null;
        } catch (Throwable th2) {
            this.mCurrDepth = 0;
            this.mCurrDeclaration = null;
            throw th2;
        }
    }

    private void handleElementDecl() throws XMLStreamException {
        StructValidator pcdataInstance;
        String dTDKeyword;
        DTDElement dTDElementCreateDefined;
        PrefixedName dTDQName = readDTDQName(skipObligatoryDtdWs());
        XMLStreamLocation2 startLocation = getStartLocation();
        char cSkipObligatoryDtdWs = skipObligatoryDtdWs();
        int i10 = 0;
        if (cSkipObligatoryDtdWs != '(') {
            if (isNameStartChar(cSkipObligatoryDtdWs)) {
                if (cSkipObligatoryDtdWs == 'A') {
                    String strCheckDTDKeyword = checkDTDKeyword("NY");
                    if (strCheckDTDKeyword != null) {
                        dTDKeyword = "A".concat(strCheckDTDKeyword);
                    }
                } else if (cSkipObligatoryDtdWs == 'E') {
                    String strCheckDTDKeyword2 = checkDTDKeyword("MPTY");
                    if (strCheckDTDKeyword2 == null) {
                        pcdataInstance = EmptyValidator.getPcdataInstance();
                    } else {
                        dTDKeyword = "E".concat(strCheckDTDKeyword2);
                    }
                } else {
                    this.mInputPtr--;
                    dTDKeyword = readDTDKeyword(String.valueOf(cSkipObligatoryDtdWs));
                }
                _reportWFCViolation("Unrecognized DTD content spec keyword '" + dTDKeyword + "' (for element <" + dTDQName + ">); expected ANY or EMPTY");
            } else {
                throwDTDUnexpectedChar(cSkipObligatoryDtdWs, ": expected '(' to start content specification for element <" + dTDQName + ">");
            }
            pcdataInstance = null;
            i10 = 4;
        } else if (skipDtdWs(true) == '#') {
            pcdataInstance = readMixedSpec(dTDQName, this.mCfgFullyValidating);
            i10 = 4;
        } else {
            this.mInputPtr--;
            ContentSpec contentSpec = readContentSpec(dTDQName, this.mCfgFullyValidating, 0);
            StructValidator simpleValidator = contentSpec.getSimpleValidator();
            if (simpleValidator == null) {
                simpleValidator = new DFAValidator(DFAState.constructDFA(contentSpec));
            }
            pcdataInstance = simpleValidator;
            i10 = 1;
        }
        char cSkipDtdWs = skipDtdWs(true);
        if (cSkipDtdWs != '>') {
            throwDTDUnexpectedChar(cSkipDtdWs, "; expected '>' to finish the element declaration for <" + dTDQName + ">");
        }
        LinkedHashMap<PrefixedName, DTDElement> elementMap = getElementMap();
        DTDElement dTDElement = elementMap.get(dTDQName);
        if (dTDElement != null) {
            if (dTDElement.isDefined()) {
                if (!this.mCfgFullyValidating) {
                    return;
                } else {
                    DTDSubsetImpl.throwElementException(dTDElement, startLocation);
                }
            }
            dTDElementCreateDefined = dTDElement.define(startLocation, pcdataInstance, i10);
        } else {
            dTDElementCreateDefined = DTDElement.createDefined(this.mConfig, startLocation, dTDQName, pcdataInstance, i10);
        }
        elementMap.put(dTDQName, dTDElementCreateDefined);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v22 */
    /* JADX WARN: Type inference failed for: r3v23 */
    /* JADX WARN: Type inference failed for: r3v24 */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v4 */
    /* JADX WARN: Type inference failed for: r3v6 */
    /* JADX WARN: Type inference failed for: r3v7 */
    /* JADX WARN: Type inference failed for: r3v8 */
    /* JADX WARN: Type inference failed for: r3v9 */
    private void handleEntityDecl(boolean z10) throws Throwable {
        ?? r10;
        XMLStreamLocation2 xMLStreamLocation2;
        EntityDecl entityDeclHandleExternalEntityDecl;
        ?? r11;
        HashMap linkedHashMap;
        Object obj;
        char cDtdNextFromCurr = dtdNextFromCurr();
        boolean z11 = false;
        boolean z12 = false;
        while (true) {
            if (cDtdNextFromCurr == '%') {
                char cDtdNextIfAvailable = dtdNextIfAvailable();
                if (cDtdNextIfAvailable == 0 || WstxInputData.isSpaceChar(cDtdNextIfAvailable)) {
                    if (cDtdNextIfAvailable == '\n' || cDtdNextIfAvailable == '\r') {
                        skipCRLF(cDtdNextIfAvailable);
                    }
                    z11 = true;
                    break;
                }
                if (!isNameStartChar(cDtdNextIfAvailable)) {
                    throwDTDUnexpectedChar(cDtdNextIfAvailable, "; expected a space (for PE declaration) or PE reference name");
                }
                this.mInputPtr--;
                expandPE();
                cDtdNextFromCurr = dtdNextChar();
                z12 = true;
            } else {
                if (!WstxInputData.isSpaceChar(cDtdNextFromCurr)) {
                    break;
                }
                cDtdNextFromCurr = dtdNextFromCurr();
                z12 = true;
            }
        }
        if (!z12) {
            throwDTDUnexpectedChar(cDtdNextFromCurr, "; expected a space separating ENTITY keyword and entity name");
        }
        if (z11) {
            cDtdNextFromCurr = skipDtdWs(true);
        }
        if (z10 && !z11) {
            this.mFlattenWriter.enableOutput(this.mInputPtr);
            this.mFlattenWriter.output("<!ENTITY ");
            this.mFlattenWriter.output(cDtdNextFromCurr);
        }
        String dTDName = readDTDName(cDtdNextFromCurr);
        XMLStreamLocation2 startLocation = getStartLocation();
        try {
            char cSkipObligatoryDtdWs = skipObligatoryDtdWs();
            ?? r12 = 39;
            try {
                if (cSkipObligatoryDtdWs == '\'' || cSkipObligatoryDtdWs == '\"') {
                    r12 = z11;
                    dtdNextFromCurr();
                    WstxInputLocation lastCharLocation = getLastCharLocation();
                    this.mInputPtr--;
                    xMLStreamLocation2 = startLocation;
                    try {
                        IntEntity intEntity = new IntEntity(xMLStreamLocation2, dTDName, getSource(), parseEntityValue(dTDName, lastCharLocation, cSkipObligatoryDtdWs), lastCharLocation);
                        dTDName = dTDName;
                        entityDeclHandleExternalEntityDecl = intEntity;
                        r11 = r12;
                    } catch (IOException e10) {
                        throw new WstxIOException(e10);
                    }
                } else {
                    if (!isNameStartChar(cSkipObligatoryDtdWs)) {
                        throwDTDUnexpectedChar(cSkipObligatoryDtdWs, "; expected either quoted value, or keyword 'PUBLIC' or 'SYSTEM'");
                    }
                    boolean z13 = z11;
                    entityDeclHandleExternalEntityDecl = handleExternalEntityDecl(this.mInput, z13, dTDName, cSkipObligatoryDtdWs, startLocation);
                    xMLStreamLocation2 = startLocation;
                    r11 = z13;
                }
                if (this.mIsExternal) {
                    entityDeclHandleExternalEntityDecl.markAsExternallyDeclared();
                }
                if (z10 && r11 != 0) {
                    this.mFlattenWriter.enableOutput(this.mInputPtr);
                }
                if (r11 != 0) {
                    linkedHashMap = this.mParamEntities;
                    if (linkedHashMap == null) {
                        linkedHashMap = new HashMap();
                        this.mParamEntities = linkedHashMap;
                    }
                } else {
                    linkedHashMap = this.mGeneralEntities;
                    if (linkedHashMap == null) {
                        linkedHashMap = new LinkedHashMap();
                        this.mGeneralEntities = linkedHashMap;
                    }
                }
                if (linkedHashMap.size() <= 0 || (obj = linkedHashMap.get(dTDName)) == null) {
                    linkedHashMap.put(dTDName, entityDeclHandleExternalEntityDecl);
                } else {
                    XMLReporter xMLReporter = this.mConfig.getXMLReporter();
                    if (xMLReporter != null) {
                        StringBuilder sbB = r.b(" entity '", dTDName, "' defined more than once: first declaration at ");
                        sbB.append(((EntityDecl) obj).getLocation());
                        String string = sbB.toString();
                        _reportWarning(xMLReporter, ErrorConsts.WT_ENT_DECL, r11 != 0 ? y.e("Parameter", string) : y.e("General", string), xMLStreamLocation2);
                    }
                }
                if (this.mEventListener == null || entityDeclHandleExternalEntityDecl.isParsed()) {
                    return;
                }
                try {
                    this.mEventListener.dtdUnparsedEntityDecl(dTDName, entityDeclHandleExternalEntityDecl.getPublicId(), entityDeclHandleExternalEntityDecl.getSystemId(), entityDeclHandleExternalEntityDecl.getNotationName(), this.mInput.getSource());
                } catch (IOException e11) {
                    throw new WstxIOException(e11);
                }
            } catch (Throwable th2) {
                th = th2;
                r10 = r12;
                if (z10 && r10 != 0) {
                    this.mFlattenWriter.enableOutput(this.mInputPtr);
                }
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            r10 = z11;
        }
    }

    /* JADX WARN: Code duplicated, block: B:46:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:49:0x00d7  */
    /* JADX WARN: Code duplicated, block: B:51:0x00df  */
    private EntityDecl handleExternalEntityDecl(WstxInputSource wstxInputSource, boolean z10, String str, char c10, Location location) throws XMLStreamException {
        char cSkipObligatoryDtdWs;
        String str2;
        char cSkipDtdWs;
        Location location2;
        String notationEntry = null;
        if (checkPublicSystemKeyword(c10)) {
            char cSkipObligatoryDtdWs2 = skipObligatoryDtdWs();
            if (cSkipObligatoryDtdWs2 != '\"' && cSkipObligatoryDtdWs2 != '\'') {
                throwDTDUnexpectedChar(cSkipObligatoryDtdWs2, "; expected a quote to start the public identifier");
            }
            String publicId = parsePublicId(cSkipObligatoryDtdWs2, getErrorMsg());
            cSkipObligatoryDtdWs = getNextExpanded();
            if (cSkipObligatoryDtdWs <= ' ') {
                cSkipObligatoryDtdWs = skipDtdWs(true);
            } else if (cSkipObligatoryDtdWs != '>') {
                this.mInputPtr--;
                cSkipObligatoryDtdWs = skipObligatoryDtdWs();
            }
            if (cSkipObligatoryDtdWs == '>') {
                _reportWFCViolation("Unexpected end of ENTITY declaration (expected a system id after public id): trying to use an SGML DTD instead of XML one?");
            }
            str2 = publicId;
        } else {
            cSkipObligatoryDtdWs = skipObligatoryDtdWs();
            str2 = null;
        }
        if (cSkipObligatoryDtdWs != '\"' && cSkipObligatoryDtdWs != '\'') {
            throwDTDUnexpectedChar(cSkipObligatoryDtdWs, "; expected a quote to start the system identifier");
        }
        String systemId = parseSystemId(cSkipObligatoryDtdWs, this.mNormalizeLFs, getErrorMsg());
        try {
            if (!z10) {
                int iPeekNext = peekNext();
                if (iPeekNext == 62) {
                    this.mInputPtr++;
                    cSkipDtdWs = '>';
                } else if (iPeekNext < 0) {
                    cSkipDtdWs = skipDtdWs(true);
                } else if (iPeekNext == 37) {
                    cSkipDtdWs = getNextExpanded();
                } else {
                    this.mInputPtr++;
                    char c11 = (char) iPeekNext;
                    if (!WstxInputData.isSpaceChar(c11)) {
                        throwDTDUnexpectedChar(c11, "; expected a separating space or closing '>'");
                    }
                    cSkipDtdWs = skipDtdWs(true);
                }
                if (cSkipDtdWs != '>') {
                    if (!isNameStartChar(cSkipDtdWs)) {
                        throwDTDUnexpectedChar(cSkipDtdWs, "; expected either NDATA keyword, or closing '>'");
                    }
                    String strCheckDTDKeyword = checkDTDKeyword("DATA");
                    if (strCheckDTDKeyword != null) {
                        _reportWFCViolation(a.b("Unrecognized keyword '", strCheckDTDKeyword, "'; expected NOTATION (or closing '>')"));
                    }
                    location2 = location;
                    notationEntry = readNotationEntry(skipObligatoryDtdWs(), null, location2);
                    cSkipDtdWs = skipDtdWs(true);
                }
                String str3 = notationEntry;
                if (cSkipDtdWs != '>') {
                    throwDTDUnexpectedChar(cSkipDtdWs, "; expected closing '>'");
                }
                URL source = wstxInputSource.getSource();
                return str3 == null ? new ParsedExtEntity(location2, str, source, str2, systemId) : new UnparsedExtEntity(location, str, source, str2, systemId, str3);
            }
            cSkipDtdWs = skipDtdWs(true);
            URL source2 = wstxInputSource.getSource();
            if (str3 == null) {
            }
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
        location2 = location;
        String str4 = notationEntry;
        if (cSkipDtdWs != '>') {
            throwDTDUnexpectedChar(cSkipDtdWs, "; expected closing '>'");
        }
    }

    private void handleIgnored() throws XMLStreamException {
        char nextChar;
        char cSkipDtdWs = skipDtdWs(false);
        if (cSkipDtdWs != '[') {
            throwDTDUnexpectedChar(cSkipDtdWs, "; expected '[' to follow 'IGNORE' directive");
        }
        String errorMsg = getErrorMsg();
        int i10 = 1;
        while (true) {
            int i11 = this.mInputPtr;
            if (i11 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i11 + 1;
                nextChar = cArr[i11];
            } else {
                nextChar = getNextChar(errorMsg);
            }
            if (nextChar < ' ') {
                if (nextChar == '\n' || nextChar == '\r') {
                    skipCRLF(nextChar);
                } else if (nextChar != '\t') {
                    throwInvalidSpace(nextChar);
                }
            } else if (nextChar == ']') {
                if (getNextChar(errorMsg) == ']' && getNextChar(errorMsg) == '>') {
                    i10--;
                    if (i10 < 1) {
                        return;
                    }
                } else {
                    this.mInputPtr--;
                }
            } else if (nextChar == '<') {
                if (getNextChar(errorMsg) == '!' && getNextChar(errorMsg) == '[') {
                    i10++;
                } else {
                    this.mInputPtr--;
                }
            }
        }
    }

    private void handleIncluded() throws XMLStreamException {
        char cSkipDtdWs = skipDtdWs(false);
        if (cSkipDtdWs != '[') {
            throwDTDUnexpectedChar(cSkipDtdWs, "; expected '[' to follow 'INCLUDE' directive");
        }
        this.mIncludeCount++;
    }

    private void handleNotationDecl() throws XMLStreamException {
        String publicId;
        NotationDeclaration notationDeclaration;
        String dTDName = readDTDName(skipObligatoryDtdWs());
        boolean zCheckPublicSystemKeyword = checkPublicSystemKeyword(skipObligatoryDtdWs());
        char cSkipObligatoryDtdWs = skipObligatoryDtdWs();
        String systemId = null;
        if (zCheckPublicSystemKeyword) {
            if (cSkipObligatoryDtdWs != '\"' && cSkipObligatoryDtdWs != '\'') {
                throwDTDUnexpectedChar(cSkipObligatoryDtdWs, "; expected a quote to start the public identifier");
            }
            publicId = parsePublicId(cSkipObligatoryDtdWs, getErrorMsg());
            cSkipObligatoryDtdWs = skipDtdWs(true);
        } else {
            publicId = null;
        }
        if (cSkipObligatoryDtdWs == '\"' || cSkipObligatoryDtdWs == '\'') {
            systemId = parseSystemId(cSkipObligatoryDtdWs, this.mNormalizeLFs, getErrorMsg());
            cSkipObligatoryDtdWs = skipDtdWs(true);
        } else if (!zCheckPublicSystemKeyword) {
            throwDTDUnexpectedChar(cSkipObligatoryDtdWs, "; expected a quote to start the system identifier");
        }
        String str = systemId;
        if (cSkipObligatoryDtdWs != '>') {
            throwDTDUnexpectedChar(cSkipObligatoryDtdWs, "; expected closing '>' after NOTATION declaration");
        }
        try {
            URL source = this.mInput.getSource();
            DTDEventListener dTDEventListener = this.mEventListener;
            if (dTDEventListener != null) {
                dTDEventListener.dtdNotationDecl(dTDName, publicId, str, source);
            }
            WNotationDeclaration wNotationDeclaration = new WNotationDeclaration(getStartLocation(), dTDName, publicId, str, source);
            HashMap<String, NotationDeclaration> map = this.mPredefdNotations;
            if (map != null && (notationDeclaration = map.get(dTDName)) != null) {
                DTDSubsetImpl.throwNotationException(notationDeclaration, wNotationDeclaration);
            }
            HashMap linkedHashMap = this.mNotations;
            if (linkedHashMap == null) {
                linkedHashMap = new LinkedHashMap();
                this.mNotations = linkedHashMap;
            } else {
                NotationDeclaration notationDeclaration2 = (NotationDeclaration) linkedHashMap.get(dTDName);
                if (notationDeclaration2 != null) {
                    DTDSubsetImpl.throwNotationException(notationDeclaration2, wNotationDeclaration);
                }
            }
            HashMap<String, Location> map2 = this.mNotationForwardRefs;
            if (map2 != null) {
                map2.remove(dTDName);
            }
            linkedHashMap.put(dTDName, wNotationDeclaration);
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    private void handleSuppressedDeclaration() throws Throwable {
        String dTDKeyword;
        char cDtdNextFromCurr = dtdNextFromCurr();
        if (cDtdNextFromCurr == 'N') {
            String strCheckDTDKeyword = checkDTDKeyword("TITY");
            if (strCheckDTDKeyword == null) {
                handleEntityDecl(true);
                return;
            } else {
                dTDKeyword = "EN".concat(strCheckDTDKeyword);
                this.mFlattenWriter.enableOutput(this.mInputPtr);
            }
        } else {
            this.mFlattenWriter.enableOutput(this.mInputPtr);
            this.mFlattenWriter.output("<!E");
            this.mFlattenWriter.output(cDtdNextFromCurr);
            if (cDtdNextFromCurr == 'L') {
                String strCheckDTDKeyword2 = checkDTDKeyword("EMENT");
                if (strCheckDTDKeyword2 == null) {
                    handleElementDecl();
                    return;
                }
                dTDKeyword = "EL".concat(strCheckDTDKeyword2);
            } else {
                dTDKeyword = readDTDKeyword("E");
            }
        }
        _reportBadDirective(dTDKeyword);
    }

    private void handleTargetNsDecl() throws XMLStreamException {
        String dTDLocalName;
        this.mAnyDTDppFeatures = true;
        char cSkipObligatoryDtdWs = skipObligatoryDtdWs();
        if (isNameStartChar(cSkipObligatoryDtdWs)) {
            dTDLocalName = readDTDLocalName(cSkipObligatoryDtdWs, false);
            cSkipObligatoryDtdWs = skipObligatoryDtdWs();
        } else {
            dTDLocalName = null;
        }
        if (cSkipObligatoryDtdWs != '\"' && cSkipObligatoryDtdWs != '\'') {
            if (cSkipObligatoryDtdWs == '>') {
                _reportWFCViolation("Missing namespace URI for TARGETNS directive");
            }
            throwDTDUnexpectedChar(cSkipObligatoryDtdWs, "; expected a single or double quote to enclose the namespace URI");
        }
        String systemId = parseSystemId(cSkipObligatoryDtdWs, false, "in namespace URI");
        if ((this.mConfigFlags & 2048) != 0) {
            systemId = InternCache.getInstance().intern(systemId);
        }
        char cSkipDtdWs = skipDtdWs(true);
        if (cSkipDtdWs != '>') {
            throwDTDUnexpectedChar(cSkipDtdWs, "; expected '>' to end TARGETNS directive");
        }
        if (dTDLocalName == null) {
            this.mDefaultNsURI = systemId;
            return;
        }
        if (this.mNamespaces == null) {
            this.mNamespaces = new HashMap<>();
        }
        this.mNamespaces.put(dTDLocalName, systemId);
    }

    private void loadMoreScoped(WstxInputSource wstxInputSource, String str, Location location) throws XMLStreamException {
        boolean z10 = this.mInput == wstxInputSource;
        loadMore(getErrorMsg());
        if (!z10 || this.mInput == wstxInputSource) {
            return;
        }
        _reportWFCViolation("Unterminated entity value for entity '" + str + "' (definition started at " + location + ")");
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0082  */
    /* JADX WARN: Code duplicated, block: B:75:0x0139  */
    private void parseAttrDefaultValue(DefaultAttrValue defaultAttrValue, char c10, PrefixedName prefixedName, Location location, boolean z10) throws XMLStreamException {
        char c11;
        if (c10 != '\"' && c10 != '\'') {
            throwDTDUnexpectedChar(c10, (!z10 ? "; expected a single or double quote to enclose the default value, or one of keywords (#REQUIRED, #IMPLIED, #FIXED)" : "; expected a single or double quote to enclose the default value") + " (for attribute '" + prefixedName + "')");
        }
        WstxInputSource wstxInputSource = this.mInput;
        TextBuffer textBufferCreateTemporaryBuffer = this.mValueBuffer;
        if (textBufferCreateTemporaryBuffer == null) {
            textBufferCreateTemporaryBuffer = TextBuffer.createTemporaryBuffer();
        }
        textBufferCreateTemporaryBuffer.resetInitialized();
        char[] currentSegment = textBufferCreateTemporaryBuffer.getCurrentSegment();
        int length = currentSegment.length;
        int i10 = 0;
        while (true) {
            if (this.mInputPtr >= this.mInputEnd) {
                boolean z11 = this.mInput == wstxInputSource;
                loadMore(getErrorMsg());
                if (z11 && this.mInput != wstxInputSource) {
                    _reportWFCViolation("Unterminated attribute default value for attribute '" + prefixedName + "' (definition started at " + location + ")");
                }
            }
            char[] cArr = this.mInputBuffer;
            int i11 = this.mInputPtr;
            this.mInputPtr = i11 + 1;
            char c12 = cArr[i11];
            if (c12 < '?') {
                if (c12 <= ' ') {
                    if (c12 == '\n') {
                        markLF();
                    } else if (c12 == '\r') {
                        if (getNextChar(ParsingErrorMsgs.SUFFIX_IN_DEF_ATTR_VALUE) != '\n') {
                            this.mInputPtr--;
                        }
                        markLF();
                    } else if (c12 != ' ' && c12 != '\t') {
                        throwInvalidSpace(c12);
                    }
                    c12 = ' ';
                } else if (c12 != c10) {
                    if (c12 == '&') {
                        int iResolveSimpleEntity = inputInBuffer() >= 3 ? resolveSimpleEntity(true) : resolveCharOnlyEntity(true);
                        if (iResolveSimpleEntity == 0) {
                            String entityName = parseEntityName(getNextChar(ParsingErrorMsgs.SUFFIX_IN_ENTITY_REF));
                            try {
                                this.mCurrAttrDefault = defaultAttrValue;
                                this.mExpandingPE = false;
                                expandEntity(entityName, false, ENTITY_EXP_GE);
                                this.mCurrAttrDefault = null;
                            } catch (Throwable th2) {
                                this.mCurrAttrDefault = null;
                                throw th2;
                            }
                        } else {
                            if (iResolveSimpleEntity <= 65535) {
                                c11 = (char) iResolveSimpleEntity;
                            } else {
                                if (i10 >= currentSegment.length) {
                                    currentSegment = textBufferCreateTemporaryBuffer.finishCurrentSegment();
                                    i10 = 0;
                                }
                                int i12 = iResolveSimpleEntity - 65536;
                                currentSegment[i10] = (char) ((i12 >> 10) + InvalidCharHandler.FailingHandler.SURR1_FIRST);
                                c11 = (char) ((i12 & 1023) + 56320);
                                i10++;
                            }
                            c12 = c11;
                        }
                    } else if (c12 == '<') {
                        throwDTDUnexpectedChar(c12, ParsingErrorMsgs.SUFFIX_IN_DEF_ATTR_VALUE);
                    }
                    if (i10 >= length) {
                        currentSegment = textBufferCreateTemporaryBuffer.finishCurrentSegment();
                        length = currentSegment.length;
                        i10 = 0;
                    }
                    currentSegment[i10] = c12;
                    i10++;
                } else if (this.mInput == wstxInputSource) {
                    textBufferCreateTemporaryBuffer.setCurrentLength(i10);
                    defaultAttrValue.setValue(textBufferCreateTemporaryBuffer.contentsAsString());
                    this.mValueBuffer = textBufferCreateTemporaryBuffer;
                    return;
                }
            }
            if (i10 >= length) {
                currentSegment = textBufferCreateTemporaryBuffer.finishCurrentSegment();
                length = currentSegment.length;
                i10 = 0;
            }
            currentSegment[i10] = c12;
            i10++;
        }
    }

    private char[] parseEntityValue(String str, Location location, char c10) throws XMLStreamException {
        WstxInputSource wstxInputSource = this.mInput;
        TextBuffer textBufferCreateTemporaryBuffer = this.mValueBuffer;
        if (textBufferCreateTemporaryBuffer == null) {
            textBufferCreateTemporaryBuffer = TextBuffer.createTemporaryBuffer();
        }
        textBufferCreateTemporaryBuffer.resetInitialized();
        char[] currentSegment = textBufferCreateTemporaryBuffer.getCurrentSegment();
        int currentSegmentSize = textBufferCreateTemporaryBuffer.getCurrentSegmentSize();
        while (true) {
            if (this.mInputPtr >= this.mInputEnd) {
                loadMoreScoped(wstxInputSource, str, location);
            }
            char[] cArr = this.mInputBuffer;
            int i10 = this.mInputPtr;
            this.mInputPtr = i10 + 1;
            char c11 = cArr[i10];
            int i11 = 0;
            if (c11 < '?') {
                boolean z10 = true;
                if (c11 == c10) {
                    if (this.mInput == wstxInputSource) {
                        break;
                    }
                } else if (c11 == '&') {
                    int iResolveCharOnlyEntity = resolveCharOnlyEntity(false);
                    if (iResolveCharOnlyEntity == 0) {
                        while (true) {
                            if (currentSegmentSize >= currentSegment.length) {
                                currentSegment = textBufferCreateTemporaryBuffer.finishCurrentSegment();
                                currentSegmentSize = 0;
                            }
                            currentSegmentSize++;
                            currentSegment[currentSegmentSize] = c11;
                            if (this.mInputPtr >= this.mInputEnd) {
                                loadMoreScoped(wstxInputSource, str, location);
                            }
                            char[] cArr2 = this.mInputBuffer;
                            int i12 = this.mInputPtr;
                            this.mInputPtr = i12 + 1;
                            c11 = cArr2[i12];
                            if (c11 == ';') {
                                break;
                            }
                            if (z10) {
                                if (isNameStartChar(c11)) {
                                    z10 = false;
                                } else {
                                    z10 = false;
                                }
                            } else if (!isNameChar(c11)) {
                            }
                            if (c11 != ':' || this.mCfgNsEnabled) {
                                if (z10) {
                                    throwDTDUnexpectedChar(c11, "; expected entity name after '&'");
                                }
                                throwDTDUnexpectedChar(c11, "; expected semi-colon after entity name");
                            }
                        }
                        currentSegmentSize = currentSegmentSize;
                    } else if (iResolveCharOnlyEntity <= 65535) {
                        c11 = (char) iResolveCharOnlyEntity;
                    } else {
                        if (currentSegmentSize >= currentSegment.length) {
                            currentSegment = textBufferCreateTemporaryBuffer.finishCurrentSegment();
                            currentSegmentSize = 0;
                        }
                        int i13 = iResolveCharOnlyEntity - 65536;
                        currentSegment[currentSegmentSize] = (char) ((i13 >> 10) + InvalidCharHandler.FailingHandler.SURR1_FIRST);
                        c11 = (char) ((i13 & 1023) + 56320);
                        currentSegmentSize++;
                    }
                } else if (c11 == '%') {
                    expandPE();
                } else if (c11 < ' ') {
                    if (c11 == '\n') {
                        markLF();
                    } else if (c11 == '\r') {
                        if (skipCRLF(c11)) {
                            if (!this.mNormalizeLFs) {
                                if (currentSegmentSize >= currentSegment.length) {
                                    currentSegment = textBufferCreateTemporaryBuffer.finishCurrentSegment();
                                    currentSegmentSize = 0;
                                }
                                currentSegment[currentSegmentSize] = c11;
                                currentSegmentSize++;
                            }
                        } else if (this.mNormalizeLFs) {
                        }
                        c11 = '\n';
                    } else if (c11 != '\t') {
                        throwInvalidSpace(c11);
                    }
                }
            }
            if (currentSegmentSize >= currentSegment.length) {
                currentSegment = textBufferCreateTemporaryBuffer.finishCurrentSegment();
            } else {
                i11 = currentSegmentSize;
            }
            currentSegmentSize = i11 + 1;
            currentSegment[i11] = c11;
        }
        textBufferCreateTemporaryBuffer.setCurrentLength(currentSegmentSize);
        char cSkipDtdWs = skipDtdWs(true);
        if (cSkipDtdWs != '>') {
            throwDTDUnexpectedChar(cSkipDtdWs, "; expected closing '>' after ENTITY declaration");
        }
        char[] cArrContentsAsArray = textBufferCreateTemporaryBuffer.contentsAsArray();
        this.mValueBuffer = textBufferCreateTemporaryBuffer;
        return cArrContentsAsArray;
    }

    private WordResolver parseEnumerated(DTDElement dTDElement, PrefixedName prefixedName, boolean z10) throws XMLStreamException {
        HashMap<String, String> map;
        TreeSet treeSet = new TreeSet();
        char cSkipDtdWs = skipDtdWs(true);
        if (cSkipDtdWs == ')') {
            throwDTDUnexpectedChar(cSkipDtdWs, " (empty list; missing identifier(s))?");
        }
        if (z10) {
            map = null;
        } else {
            map = this.mSharedEnumValues;
            if (map == null && !z10) {
                map = new HashMap<>();
                this.mSharedEnumValues = map;
            }
        }
        treeSet.add(z10 ? readNotationEntry(cSkipDtdWs, prefixedName, dTDElement.getLocation()) : readEnumEntry(cSkipDtdWs, map));
        while (true) {
            char cSkipDtdWs2 = skipDtdWs(true);
            if (cSkipDtdWs2 == ')') {
                return WordResolver.constructInstance(treeSet);
            }
            if (cSkipDtdWs2 != '|') {
                throwDTDUnexpectedChar(cSkipDtdWs2, "; missing '|' separator?");
            }
            char cSkipDtdWs3 = skipDtdWs(true);
            String notationEntry = z10 ? readNotationEntry(cSkipDtdWs3, prefixedName, dTDElement.getLocation()) : readEnumEntry(cSkipDtdWs3, map);
            if (!treeSet.add(notationEntry) && this.mCfgFullyValidating) {
                throwDTDAttrError(a.b("Duplicate enumeration value '", notationEntry, "'"), dTDElement, prefixedName);
            }
        }
    }

    private char readArity() throws XMLStreamException {
        char nextChar;
        int i10 = this.mInputPtr;
        if (i10 < this.mInputEnd) {
            char[] cArr = this.mInputBuffer;
            this.mInputPtr = i10 + 1;
            nextChar = cArr[i10];
        } else {
            nextChar = getNextChar(getErrorMsg());
        }
        if (nextChar == '?' || nextChar == '*' || nextChar == '+') {
            return nextChar;
        }
        this.mInputPtr--;
        return ' ';
    }

    private ContentSpec readContentSpec(PrefixedName prefixedName, boolean z10, int i10) throws XMLStreamException {
        verifyLimit("Maximum DTD nesting depth (WstxInputProperties.P_MAX_DTD_DEPTH)", this.mConfig.getMaxDtdDepth(), i10);
        ArrayList arrayList = new ArrayList();
        boolean z11 = false;
        boolean z12 = false;
        while (true) {
            char cSkipDtdWs = skipDtdWs(true);
            if (cSkipDtdWs == ')') {
                break;
            }
            if (cSkipDtdWs == '|' || cSkipDtdWs == ',') {
                boolean z13 = cSkipDtdWs == '|';
                if (!z11) {
                    z12 = z13;
                    z11 = true;
                } else if (z12 != z13) {
                    _reportWFCViolation("Can not mix content spec separators ('|' and ','); need to use parenthesis groups");
                }
                cSkipDtdWs = skipDtdWs(true);
            } else if (!arrayList.isEmpty()) {
                throwDTDUnexpectedChar(cSkipDtdWs, " (missing separator '|' or ','?)");
            }
            if (cSkipDtdWs == '(') {
                arrayList.add(readContentSpec(prefixedName, z10, 1 + i10));
            } else {
                if (cSkipDtdWs == '|' || cSkipDtdWs == ',') {
                    throwDTDUnexpectedChar(cSkipDtdWs, " (missing element name?)");
                }
                arrayList.add(z10 ? TokenContentSpec.construct(readArity(), readDTDQName(cSkipDtdWs)) : TokenContentSpec.getDummySpec());
            }
        }
        if (arrayList.isEmpty()) {
            _reportWFCViolation("Empty content specification for '" + prefixedName + "' (need at least one entry)");
        }
        char arity = readArity();
        if (!z10) {
            return TokenContentSpec.getDummySpec();
        }
        if (arrayList.size() != 1) {
            return z12 ? ChoiceContentSpec.constructChoice(this.mCfgNsEnabled, arity, arrayList) : SeqContentSpec.construct(this.mCfgNsEnabled, arity, arrayList);
        }
        ContentSpec contentSpec = (ContentSpec) arrayList.get(0);
        char arity2 = contentSpec.getArity();
        if (arity != arity2) {
            contentSpec.setArity(combineArities(arity, arity2));
        }
        return contentSpec;
    }

    private String readDTDLocalName(char c10, boolean z10) throws XMLStreamException {
        if (z10 && !isNameStartChar(c10)) {
            throwDTDUnexpectedChar(c10, ParsingErrorMsgs.SUFFIX_EOF_EXP_NAME);
        }
        return parseLocalName(c10);
    }

    private String readDTDName(char c10) throws XMLStreamException {
        if (!isNameStartChar(c10)) {
            throwDTDUnexpectedChar(c10, ParsingErrorMsgs.SUFFIX_EOF_EXP_NAME);
        }
        return parseFullName(c10);
    }

    private String readDTDNmtoken(char c10) throws XMLStreamException {
        char[] nameBuffer = getNameBuffer(64);
        int length = nameBuffer.length;
        int i10 = 0;
        while (true) {
            if (!isNameChar(c10) && c10 != ':') {
                if (i10 == 0) {
                    throwDTDUnexpectedChar(c10, "; expected a NMTOKEN character to start a NMTOKEN");
                }
                this.mInputPtr--;
                break;
            }
            if (i10 >= length) {
                nameBuffer = expandBy50Pct(nameBuffer);
                length = nameBuffer.length;
            }
            int i11 = i10 + 1;
            nameBuffer[i10] = c10;
            int i12 = this.mInputPtr;
            if (i12 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i12 + 1;
                c10 = cArr[i12];
                i10 = i11;
            } else {
                c10 = dtdNextIfAvailable();
                i10 = i11;
                if (c10 == 0) {
                    break;
                }
            }
        }
        return new String(nameBuffer, 0, i10);
    }

    private PrefixedName readDTDQName(char c10) throws XMLStreamException {
        String localName;
        String str = null;
        if (this.mCfgNsEnabled) {
            localName = parseLocalName(c10);
            char cDtdNextIfAvailable = dtdNextIfAvailable();
            if (cDtdNextIfAvailable != 0) {
                if (cDtdNextIfAvailable == ':') {
                    str = localName;
                    localName = parseLocalName(dtdNextFromCurr());
                } else {
                    this.mInputPtr--;
                }
            }
        } else {
            localName = parseFullName(c10);
        }
        return findSharedName(str, localName);
    }

    private String readEnumEntry(char c10, HashMap<String, String> map) throws XMLStreamException {
        String dTDNmtoken = readDTDNmtoken(c10);
        String str = map.get(dTDNmtoken);
        if (str != null) {
            return str;
        }
        map.put(dTDNmtoken, dTDNmtoken);
        return dTDNmtoken;
    }

    public static DTDSubset readExternalSubset(WstxInputSource wstxInputSource, ReaderConfig readerConfig, DTDSubset dTDSubset, boolean z10, int i10) throws XMLStreamException {
        return new FullDTDReader(wstxInputSource, readerConfig, dTDSubset, z10, i10).parseDTD();
    }

    public static DTDSubset readInternalSubset(WstxInputData wstxInputData, WstxInputSource wstxInputSource, ReaderConfig readerConfig, boolean z10, int i10) throws XMLStreamException {
        FullDTDReader fullDTDReader = new FullDTDReader(wstxInputSource, readerConfig, z10, i10);
        fullDTDReader.copyBufferStateFrom(wstxInputData);
        try {
            return fullDTDReader.parseDTD();
        } finally {
            wstxInputData.copyBufferStateFrom(fullDTDReader);
        }
    }

    private StructValidator readMixedSpec(PrefixedName prefixedName, boolean z10) throws XMLStreamException {
        char nextChar;
        String strCheckDTDKeyword = checkDTDKeyword("PCDATA");
        if (strCheckDTDKeyword != null) {
            _reportWFCViolation(a.b("Unrecognized directive #", strCheckDTDKeyword, "'; expected #PCDATA (or element name)"));
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        while (true) {
            char cSkipDtdWs = skipDtdWs(true);
            if (cSkipDtdWs == ')') {
                break;
            }
            if (cSkipDtdWs == '|') {
                cSkipDtdWs = skipDtdWs(true);
            } else if (cSkipDtdWs == ',') {
                throwDTDUnexpectedChar(cSkipDtdWs, " (sequences not allowed within mixed content)");
            } else if (cSkipDtdWs == '(') {
                throwDTDUnexpectedChar(cSkipDtdWs, " (sub-content specs not allowed within mixed content)");
            } else {
                throwDTDUnexpectedChar(cSkipDtdWs, "; expected either '|' to separate elements, or ')' to close the list");
            }
            PrefixedName dTDQName = readDTDQName(cSkipDtdWs);
            if (linkedHashMap.put(dTDQName, TokenContentSpec.construct(' ', dTDQName)) != null && this.mCfgFullyValidating) {
                throwDTDElemError("duplicate child element <" + dTDQName + "> in mixed content model", prefixedName);
            }
        }
        int i10 = this.mInputPtr;
        if (i10 < this.mInputEnd) {
            char[] cArr = this.mInputBuffer;
            this.mInputPtr = i10 + 1;
            nextChar = cArr[i10];
        } else {
            nextChar = getNextChar(getErrorMsg());
        }
        if (nextChar != '*') {
            if (linkedHashMap.size() > 0) {
                _reportWFCViolation("Missing trailing '*' after a non-empty mixed content specification");
            }
            this.mInputPtr--;
        }
        if (!z10) {
            return null;
        }
        if (linkedHashMap.isEmpty()) {
            return EmptyValidator.getPcdataInstance();
        }
        ChoiceContentSpec choiceContentSpecConstructMixed = ChoiceContentSpec.constructMixed(this.mCfgNsEnabled, linkedHashMap.values());
        StructValidator simpleValidator = choiceContentSpecConstructMixed.getSimpleValidator();
        return simpleValidator == null ? new DFAValidator(DFAState.constructDFA(choiceContentSpecConstructMixed)) : simpleValidator;
    }

    private String readNotationEntry(char c10, PrefixedName prefixedName, Location location) throws XMLStreamException {
        NotationDeclaration notationDeclaration;
        String dTDName = readDTDName(c10);
        HashMap<String, NotationDeclaration> map = this.mPredefdNotations;
        if (map != null && (notationDeclaration = map.get(dTDName)) != null) {
            this.mUsesPredefdNotations = true;
            return notationDeclaration.getName();
        }
        HashMap<String, NotationDeclaration> map2 = this.mNotations;
        NotationDeclaration notationDeclaration2 = map2 == null ? null : map2.get(dTDName);
        if (notationDeclaration2 != null) {
            return notationDeclaration2.getName();
        }
        if (this.mCfgFullyValidating) {
            if (this.mNotationForwardRefs == null) {
                this.mNotationForwardRefs = new LinkedHashMap();
            }
            this.mNotationForwardRefs.put(dTDName, location);
        }
        return dTDName;
    }

    private char skipDtdWs(boolean z10) throws XMLStreamException {
        char nextChar;
        while (true) {
            int i10 = this.mInputPtr;
            if (i10 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i10 + 1;
                nextChar = cArr[i10];
            } else {
                nextChar = getNextChar(getErrorMsg());
            }
            if (nextChar > ' ') {
                if (nextChar != '%' || !z10) {
                    break;
                }
                expandPE();
            } else if (nextChar == '\n' || nextChar == '\r') {
                skipCRLF(nextChar);
            } else if (nextChar != ' ' && nextChar != '\t') {
                throwInvalidSpace(nextChar);
            }
        }
        return nextChar;
    }

    private char skipObligatoryDtdWs() throws XMLStreamException {
        char nextChar;
        if (peekNext() == -1) {
            nextChar = getNextChar(getErrorMsg());
            if (nextChar > ' ' && nextChar != '%') {
                return nextChar;
            }
        } else {
            char[] cArr = this.mInputBuffer;
            int i10 = this.mInputPtr;
            this.mInputPtr = i10 + 1;
            nextChar = cArr[i10];
            if (nextChar > ' ' && nextChar != '%') {
                throwDTDUnexpectedChar(nextChar, "; expected a separating white space");
            }
        }
        while (true) {
            if (nextChar == '%') {
                expandPE();
            } else {
                if (nextChar > ' ') {
                    return nextChar;
                }
                if (nextChar == '\n' || nextChar == '\r') {
                    skipCRLF(nextChar);
                } else if (nextChar != ' ' && nextChar != '\t') {
                    throwInvalidSpace(nextChar);
                }
            }
            int i11 = this.mInputPtr;
            if (i11 < this.mInputEnd) {
                char[] cArr2 = this.mInputBuffer;
                this.mInputPtr = i11 + 1;
                nextChar = cArr2[i11];
            } else {
                nextChar = getNextChar(getErrorMsg());
            }
        }
    }

    private void throwDTDAttrError(String str, DTDElement dTDElement, PrefixedName prefixedName) throws XMLStreamException {
        _reportWFCViolation(q.c(new StringBuilder(), attrDesc(dTDElement, prefixedName), ": ", str));
    }

    private void throwDTDElemError(String str, Object obj) throws XMLStreamException {
        _reportWFCViolation(q.c(new StringBuilder(), elemDesc(obj), ": ", str));
    }

    private void throwDTDUnexpectedChar(int i10, String str) throws XMLStreamException {
        if (str == null) {
            throwUnexpectedChar(i10, getErrorMsg());
        }
        throwUnexpectedChar(i10, getErrorMsg() + str);
    }

    private void throwForbiddenPE() throws XMLStreamException {
        _reportWFCViolation("Can not have parameter entities in the internal subset, except for defining complete declarations (XML 1.0, #2.8, WFC 'PEs In Internal Subset')");
    }

    public String checkDTDKeyword(String str) throws XMLStreamException {
        int length = str.length();
        char cDtdNextIfAvailable = ' ';
        int i10 = 0;
        while (i10 < length) {
            int i11 = this.mInputPtr;
            if (i11 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i11 + 1;
                cDtdNextIfAvailable = cArr[i11];
            } else {
                cDtdNextIfAvailable = dtdNextIfAvailable();
                if (cDtdNextIfAvailable == 0) {
                    return str.substring(0, i10);
                }
            }
            if (cDtdNextIfAvailable != str.charAt(i10)) {
                break;
            }
            i10++;
        }
        if (i10 == length) {
            cDtdNextIfAvailable = dtdNextIfAvailable();
            if (cDtdNextIfAvailable == 0) {
                return null;
            }
            if (!isNameChar(cDtdNextIfAvailable)) {
                this.mInputPtr--;
                return null;
            }
        }
        StringBuilder sb2 = new StringBuilder(str.substring(0, i10));
        sb2.append(cDtdNextIfAvailable);
        while (true) {
            char cDtdNextIfAvailable2 = dtdNextIfAvailable();
            if (cDtdNextIfAvailable2 == 0) {
                break;
            }
            if (!isNameChar(cDtdNextIfAvailable2) && cDtdNextIfAvailable2 != ':') {
                this.mInputPtr--;
                break;
            }
            sb2.append(cDtdNextIfAvailable2);
        }
        return sb2.toString();
    }

    public void checkXmlIdAttr(int i10) throws XMLStreamException {
        if (i10 != 2) {
            _reportVCViolation(ErrorConsts.ERR_DTD_XML_ID);
        }
    }

    public void checkXmlSpaceAttr(int i10, WordResolver wordResolver) throws XMLStreamException {
        boolean z10 = false;
        boolean z11 = i10 == 1;
        if (z11) {
            int size = wordResolver.size();
            if (size == 1 ? wordResolver.find("preserve") != null || wordResolver.find("default") != null : size == 2 && wordResolver.find("preserve") != null && wordResolver.find("default") != null) {
                z10 = true;
            }
        } else {
            z10 = z11;
        }
        if (z10) {
            return;
        }
        _reportVCViolation(ErrorConsts.ERR_DTD_XML_SPACE);
    }

    @Override // com.ctc.wstx.sr.StreamScanner
    public boolean ensureInput(int i10) throws XMLStreamException {
        int i11 = this.mInputEnd;
        int i12 = i11 - this.mInputPtr;
        if (i12 >= i10) {
            return true;
        }
        DTDWriter dTDWriter = this.mFlattenWriter;
        if (dTDWriter != null) {
            dTDWriter.flush(this.mInputBuffer, i11);
        }
        try {
            if (!this.mInput.readMore(this, i10)) {
                return false;
            }
            DTDWriter dTDWriter2 = this.mFlattenWriter;
            if (dTDWriter2 != null) {
                dTDWriter2.setFlattenStart(i12);
            }
            return true;
        } catch (IOException e10) {
            throwFromIOE(e10);
            return false;
        }
    }

    @Override // com.ctc.wstx.dtd.MinimalDTDReader
    public EntityDecl findEntity(String str) {
        EntityDecl entityDecl;
        HashMap<String, EntityDecl> map = this.mPredefdGEs;
        return (map == null || (entityDecl = map.get(str)) == null) ? this.mGeneralEntities.get(str) : entityDecl;
    }

    @Override // com.ctc.wstx.dtd.MinimalDTDReader, com.ctc.wstx.sr.StreamScanner
    public EntityDecl findEntity(String str, Object obj) {
        if (obj == ENTITY_EXP_PE) {
            HashMap<String, EntityDecl> map = this.mPredefdPEs;
            EntityDecl entityDecl = map == null ? null : map.get(str);
            if (entityDecl != null) {
                this.mUsesPredefdEntities = true;
                this.mRefdPEs = null;
                return entityDecl;
            }
            HashMap<String, EntityDecl> map2 = this.mParamEntities;
            if (map2 != null && (entityDecl = map2.get(str)) != null && !this.mUsesPredefdEntities) {
                Set hashSet = this.mRefdPEs;
                if (hashSet == null) {
                    hashSet = new HashSet();
                    this.mRefdPEs = hashSet;
                }
                hashSet.add(str);
            }
            return entityDecl;
        }
        if (obj != ENTITY_EXP_GE) {
            throw new IllegalStateException(ErrorConsts.ERR_INTERNAL);
        }
        HashMap<String, EntityDecl> map3 = this.mPredefdGEs;
        EntityDecl entityDecl2 = map3 == null ? null : map3.get(str);
        if (entityDecl2 != null) {
            this.mUsesPredefdEntities = true;
            this.mRefdGEs = null;
            return entityDecl2;
        }
        HashMap<String, EntityDecl> map4 = this.mGeneralEntities;
        if (map4 != null && (entityDecl2 = map4.get(str)) != null && !this.mUsesPredefdEntities) {
            if (this.mRefdGEs == null) {
                this.mRefdGEs = new HashSet();
            }
            this.mRefdGEs.add(str);
        }
        return entityDecl2;
    }

    public void handleGreedyEntityProblem(WstxInputSource wstxInputSource) throws XMLStreamException {
        if (this.mCfgFullyValidating) {
            _reportWFCViolation(a.c(new StringBuilder(), entityDesc(wstxInputSource), ": Unbalanced PE: has to be fully contained in a declaration (as per xml 1.0.3, section 2.8, VC 'Proper Declaration/PE Nesting')"));
        }
    }

    @Override // com.ctc.wstx.dtd.MinimalDTDReader, com.ctc.wstx.sr.StreamScanner
    public void handleIncompleteEntityProblem(WstxInputSource wstxInputSource) throws XMLStreamException {
        if (wstxInputSource.getScopeId() == 0) {
            _reportWFCViolation(a.c(new StringBuilder(), entityDesc(wstxInputSource), ": Incomplete PE: has to fully contain a declaration (as per xml 1.0.3, section 2.8, WFC 'PE Between Declarations')"));
        } else if (this.mCfgFullyValidating) {
            _reportVCViolation(a.c(new StringBuilder(), entityDesc(wstxInputSource), ": Incomplete PE: has to be fully contained in a declaration (as per xml 1.0.3, section 2.8, VC 'Proper Declaration/PE Nesting')"));
        }
    }

    @Override // com.ctc.wstx.dtd.MinimalDTDReader, com.ctc.wstx.sr.StreamScanner
    public void handleUndeclaredEntity(String str) throws XMLStreamException {
        _reportVCViolation(a.b("Undeclared parameter entity '", str, "'."));
        if (this.mCurrAttrDefault != null) {
            WstxInputLocation lastCharLocation = getLastCharLocation();
            if (this.mExpandingPE) {
                this.mCurrAttrDefault.addUndeclaredPE(str, lastCharLocation);
            } else {
                this.mCurrAttrDefault.addUndeclaredGE(str, lastCharLocation);
            }
        }
        DTDEventListener dTDEventListener = this.mEventListener;
        if (dTDEventListener == null || !this.mExpandingPE) {
            return;
        }
        dTDEventListener.dtdSkippedEntity("%" + str);
    }

    @Override // com.ctc.wstx.sr.StreamScanner
    public void initInputSource(WstxInputSource wstxInputSource, boolean z10, String str) throws XMLStreamException {
        DTDWriter dTDWriter = this.mFlattenWriter;
        if (dTDWriter == null) {
            super.initInputSource(wstxInputSource, z10, str);
            return;
        }
        dTDWriter.flush(this.mInputBuffer, this.mInputPtr);
        this.mFlattenWriter.disableOutput();
        try {
            super.initInputSource(wstxInputSource, z10, str);
        } finally {
            this.mFlattenWriter.enableOutput(this.mInputPtr);
        }
    }

    @Override // com.ctc.wstx.sr.StreamScanner
    public boolean loadMore() throws XMLStreamException {
        WstxInputSource wstxInputSource = this.mInput;
        DTDWriter dTDWriter = this.mFlattenWriter;
        if (dTDWriter != null) {
            dTDWriter.flush(this.mInputBuffer, this.mInputEnd);
        }
        while (true) {
            long j = this.mCurrInputProcessed;
            int i10 = this.mInputEnd;
            this.mCurrInputProcessed = j + ((long) i10);
            this.mCurrInputRowStart -= i10;
            try {
                if (wstxInputSource.readInto(this) > 0) {
                    DTDWriter dTDWriter2 = this.mFlattenWriter;
                    if (dTDWriter2 != null) {
                        dTDWriter2.setFlattenStart(this.mInputPtr);
                    }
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
                DTDWriter dTDWriter3 = this.mFlattenWriter;
                if (dTDWriter3 != null) {
                    dTDWriter3.setFlattenStart(this.mInputPtr);
                }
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

    @Override // com.ctc.wstx.sr.StreamScanner
    public boolean loadMoreFromCurrent() throws XMLStreamException {
        DTDWriter dTDWriter = this.mFlattenWriter;
        if (dTDWriter != null) {
            dTDWriter.flush(this.mInputBuffer, this.mInputEnd);
        }
        long j = this.mCurrInputProcessed;
        int i10 = this.mInputEnd;
        this.mCurrInputProcessed = j + ((long) i10);
        this.mCurrInputRowStart -= i10;
        try {
            if (this.mInput.readInto(this) <= 0) {
                return false;
            }
            DTDWriter dTDWriter2 = this.mFlattenWriter;
            if (dTDWriter2 == null) {
                return true;
            }
            dTDWriter2.setFlattenStart(this.mInputPtr);
            return true;
        } catch (IOException e10) {
            throwFromIOE(e10);
            return false;
        }
    }

    /* JADX WARN: Code duplicated, block: B:24:0x004e  */
    /* JADX WARN: Code duplicated, block: B:52:0x00cb  */
    /* JADX WARN: Code duplicated, block: B:57:0x00d7  */
    /* JADX WARN: Code duplicated, block: B:59:0x00da  */
    /* JADX WARN: Code duplicated, block: B:71:0x0110  */
    /* JADX WARN: Code duplicated, block: B:77:0x0126  */
    /* JADX WARN: Code duplicated, block: B:82:0x001c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:83:0x0018 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:84:0x004a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:85:0x0046 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:86:0x0042 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:88:0x0031 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:89:0x0122 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:91:0x0122 A[SYNTHETIC] */
    public DTDSubset parseDTD() throws Throwable {
        int i10;
        DTDWriter dTDWriter;
        boolean z10;
        char cDtdNextFromCurr;
        while (true) {
            boolean z11 = false;
            this.mCheckForbiddenPEs = false;
            int nextAfterWS = getNextAfterWS();
            if (nextAfterWS >= 0) {
                if (nextAfterWS == 37) {
                    expandPE();
                } else {
                    long j = this.mCurrInputProcessed;
                    int i11 = this.mInputPtr;
                    this.mTokenInputTotal = j + ((long) i11);
                    this.mTokenInputRow = this.mCurrInputRow;
                    this.mTokenInputCol = i11 - this.mCurrInputRowStart;
                    if (nextAfterWS == 60) {
                        if (!this.mIsExternal && this.mInput == this.mRootInput) {
                            z11 = true;
                        }
                        this.mCheckForbiddenPEs = z11;
                        if (this.mFlattenWriter == null) {
                            parseDirective();
                        } else {
                            parseDirectiveFlattened();
                        }
                    } else {
                        if (nextAfterWS != 93) {
                            i10 = this.mIncludeCount;
                            if (i10 != 0 && !this.mIsExternal) {
                                break;
                            }
                            if (i10 <= 0) {
                                dTDWriter = this.mFlattenWriter;
                                if (dTDWriter != null || dTDWriter.includeConditionals()) {
                                    z10 = false;
                                } else {
                                    z10 = true;
                                }
                                if (z10) {
                                    this.mFlattenWriter.flush(this.mInputBuffer, this.mInputPtr - 1);
                                    this.mFlattenWriter.disableOutput();
                                }
                                try {
                                    cDtdNextFromCurr = dtdNextFromCurr();
                                    if (cDtdNextFromCurr == ']' || (cDtdNextFromCurr = dtdNextFromCurr()) != '>') {
                                        throwDTDUnexpectedChar(cDtdNextFromCurr, "; expected ']]>' to close conditional include section");
                                        if (z10) {
                                            this.mFlattenWriter.enableOutput(this.mInputPtr);
                                        }
                                    } else {
                                        this.mIncludeCount--;
                                        if (z10) {
                                            this.mFlattenWriter.enableOutput(this.mInputPtr);
                                        }
                                    }
                                } catch (Throwable th2) {
                                    if (z10) {
                                        this.mFlattenWriter.enableOutput(this.mInputPtr);
                                    }
                                    throw th2;
                                }
                            }
                        }
                        if (this.mIsExternal) {
                            throwDTDUnexpectedChar(nextAfterWS, "; expected a '<' to start a directive");
                        }
                        throwDTDUnexpectedChar(nextAfterWS, "; expected a '<' to start a directive, or \"]>\" to end internal subset");
                    }
                }
            } else {
                if (this.mIsExternal) {
                    break;
                }
                throwUnexpectedEOF(ParsingErrorMsgs.SUFFIX_IN_DTD_INTERNAL);
                if (nextAfterWS == 37) {
                    expandPE();
                } else {
                    long j10 = this.mCurrInputProcessed;
                    int i12 = this.mInputPtr;
                    this.mTokenInputTotal = j10 + ((long) i12);
                    this.mTokenInputRow = this.mCurrInputRow;
                    this.mTokenInputCol = i12 - this.mCurrInputRowStart;
                    if (nextAfterWS == 60) {
                        if (!this.mIsExternal) {
                            z11 = true;
                        }
                        this.mCheckForbiddenPEs = z11;
                        if (this.mFlattenWriter == null) {
                            parseDirective();
                        } else {
                            parseDirectiveFlattened();
                        }
                    } else {
                        if (nextAfterWS != 93) {
                            i10 = this.mIncludeCount;
                            if (i10 != 0) {
                            }
                            if (i10 <= 0) {
                                dTDWriter = this.mFlattenWriter;
                                if (dTDWriter != null) {
                                    z10 = false;
                                } else {
                                    z10 = false;
                                }
                                if (z10) {
                                    this.mFlattenWriter.flush(this.mInputBuffer, this.mInputPtr - 1);
                                    this.mFlattenWriter.disableOutput();
                                }
                                cDtdNextFromCurr = dtdNextFromCurr();
                                if (cDtdNextFromCurr == ']') {
                                }
                                throwDTDUnexpectedChar(cDtdNextFromCurr, "; expected ']]>' to close conditional include section");
                                if (z10) {
                                    this.mFlattenWriter.enableOutput(this.mInputPtr);
                                }
                            }
                        }
                        if (this.mIsExternal) {
                            throwDTDUnexpectedChar(nextAfterWS, "; expected a '<' to start a directive");
                        }
                        throwDTDUnexpectedChar(nextAfterWS, "; expected a '<' to start a directive, or \"]>\" to end internal subset");
                    }
                }
            }
        }
        int i13 = this.mIncludeCount;
        if (i13 > 0) {
            throwUnexpectedEOF(getErrorMsg() + "; expected closing marker for " + (i13 == 1 ? "an INCLUDE block" : g.c(new StringBuilder(""), this.mIncludeCount, " INCLUDE blocks")));
        }
        HashMap<String, Location> map = this.mNotationForwardRefs;
        if (map != null && map.size() > 0) {
            _reportUndefinedNotationRefs();
        }
        if (this.mIsExternal) {
            return DTDSubsetImpl.constructInstance((this.mUsesPredefdEntities || this.mUsesPredefdNotations) ? false : true, this.mGeneralEntities, this.mRefdGEs, null, this.mRefdPEs, this.mNotations, this.mElements, this.mCfgFullyValidating);
        }
        return DTDSubsetImpl.constructInstance(false, this.mGeneralEntities, null, this.mParamEntities, null, this.mNotations, this.mElements, this.mCfgFullyValidating);
    }

    public void parseDirective() throws XMLStreamException {
        char cDtdNextFromCurr = dtdNextFromCurr();
        if (cDtdNextFromCurr == '?') {
            readPI();
            return;
        }
        if (cDtdNextFromCurr != '!') {
            throwDTDUnexpectedChar(cDtdNextFromCurr, "; expected '!' to start a directive");
        }
        char cDtdNextFromCurr2 = dtdNextFromCurr();
        if (cDtdNextFromCurr2 != '-') {
            if (cDtdNextFromCurr2 == '[') {
                checkInclusion();
                return;
            } else if (cDtdNextFromCurr2 < 'A' || cDtdNextFromCurr2 > 'Z') {
                throwDTDUnexpectedChar(cDtdNextFromCurr2, ErrorConsts.ERR_DTD_MAINLEVEL_KEYWORD);
                return;
            } else {
                handleDeclaration(cDtdNextFromCurr2);
                return;
            }
        }
        char cDtdNextFromCurr3 = dtdNextFromCurr();
        if (cDtdNextFromCurr3 != '-') {
            throwDTDUnexpectedChar(cDtdNextFromCurr3, "; expected '-' for a comment");
        }
        DTDEventListener dTDEventListener = this.mEventListener;
        if (dTDEventListener == null || !dTDEventListener.dtdReportComments()) {
            skipComment();
        } else {
            readComment(this.mEventListener);
        }
    }

    public void parseDirectiveFlattened() throws Throwable {
        this.mFlattenWriter.flush(this.mInputBuffer, this.mInputPtr - 1);
        this.mFlattenWriter.disableOutput();
        char cDtdNextFromCurr = dtdNextFromCurr();
        if (cDtdNextFromCurr == '?') {
            this.mFlattenWriter.enableOutput(this.mInputPtr);
            this.mFlattenWriter.output("<?");
            readPI();
            return;
        }
        if (cDtdNextFromCurr != '!') {
            throwDTDUnexpectedChar(cDtdNextFromCurr, ErrorConsts.ERR_DTD_MAINLEVEL_KEYWORD);
        }
        char cDtdNextFromCurr2 = dtdNextFromCurr();
        if (cDtdNextFromCurr2 == '-') {
            char cDtdNextFromCurr3 = dtdNextFromCurr();
            if (cDtdNextFromCurr3 != '-') {
                throwDTDUnexpectedChar(cDtdNextFromCurr3, "; expected '-' for a comment");
            }
            boolean zIncludeComments = this.mFlattenWriter.includeComments();
            if (zIncludeComments) {
                this.mFlattenWriter.enableOutput(this.mInputPtr);
                this.mFlattenWriter.output("<!--");
            }
            try {
                skipComment();
                if (zIncludeComments) {
                    return;
                } else {
                    return;
                }
            } finally {
                if (!zIncludeComments) {
                    this.mFlattenWriter.enableOutput(this.mInputPtr);
                }
            }
        }
        if (cDtdNextFromCurr2 == '[') {
            boolean zIncludeConditionals = this.mFlattenWriter.includeConditionals();
            if (zIncludeConditionals) {
                this.mFlattenWriter.enableOutput(this.mInputPtr);
                this.mFlattenWriter.output("<![");
            }
            try {
                checkInclusion();
                if (zIncludeConditionals) {
                    return;
                } else {
                    return;
                }
            } finally {
                if (!zIncludeConditionals) {
                    this.mFlattenWriter.enableOutput(this.mInputPtr);
                }
            }
        }
        if (cDtdNextFromCurr2 == 'E' && !this.mFlattenWriter.includeParamEntities()) {
            handleSuppressedDeclaration();
            return;
        }
        if (cDtdNextFromCurr2 < 'A' || cDtdNextFromCurr2 > 'Z') {
            throwDTDUnexpectedChar(cDtdNextFromCurr2, ErrorConsts.ERR_DTD_MAINLEVEL_KEYWORD);
            return;
        }
        this.mFlattenWriter.enableOutput(this.mInputPtr);
        this.mFlattenWriter.output("<!");
        this.mFlattenWriter.output(cDtdNextFromCurr2);
        handleDeclaration(cDtdNextFromCurr2);
    }

    public void readComment(DTDEventListener dTDEventListener) throws XMLStreamException {
        char cDtdNextFromCurr;
        TextBuffer textBuffer = getTextBuffer();
        char[] currentSegment = textBuffer.getCurrentSegment();
        int i10 = 0;
        while (true) {
            int i11 = this.mInputPtr;
            if (i11 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i11 + 1;
                cDtdNextFromCurr = cArr[i11];
            } else {
                cDtdNextFromCurr = dtdNextFromCurr();
            }
            if (cDtdNextFromCurr < ' ') {
                if (cDtdNextFromCurr == '\n' || cDtdNextFromCurr == '\r') {
                    skipCRLF(cDtdNextFromCurr);
                    cDtdNextFromCurr = '\n';
                } else if (cDtdNextFromCurr != '\t') {
                    throwInvalidSpace(cDtdNextFromCurr);
                }
            } else if (cDtdNextFromCurr == '-') {
                if (dtdNextFromCurr() == '-') {
                    break;
                }
                this.mInputPtr--;
                cDtdNextFromCurr = '-';
            }
            if (i10 >= currentSegment.length) {
                currentSegment = textBuffer.finishCurrentSegment();
                i10 = 0;
            }
            currentSegment[i10] = cDtdNextFromCurr;
            i10++;
        }
        if (dtdNextFromCurr() != '>') {
            throwParseError(ErrorConsts.ERR_HYPHENS_IN_COMMENT);
        }
        textBuffer.setCurrentLength(i10);
        textBuffer.fireDtdCommentEvent(dTDEventListener);
    }

    public String readDTDKeyword(String str) throws XMLStreamException {
        char cDtdNextIfAvailable;
        StringBuilder sb2 = new StringBuilder(str);
        while (true) {
            int i10 = this.mInputPtr;
            if (i10 >= this.mInputEnd) {
                cDtdNextIfAvailable = dtdNextIfAvailable();
                if (cDtdNextIfAvailable != 0) {
                    break;
                }
                break;
            }
            char[] cArr = this.mInputBuffer;
            this.mInputPtr = i10 + 1;
            cDtdNextIfAvailable = cArr[i10];
            if (!isNameChar(cDtdNextIfAvailable) && cDtdNextIfAvailable != ':') {
                this.mInputPtr--;
                break;
            }
            sb2.append(cDtdNextIfAvailable);
        }
        return sb2.toString();
    }

    public void readPI() throws XMLStreamException {
        char cDtdNextFromCurr;
        char cDtdNextFromCurr2;
        String fullName = parseFullName();
        if (fullName.length() == 0) {
            _reportWFCViolation(ErrorConsts.ERR_WF_PI_MISSING_TARGET);
        }
        if (fullName.equalsIgnoreCase("xml")) {
            _reportWFCViolation(ErrorConsts.ERR_WF_PI_XML_TARGET, fullName);
        }
        char cDtdNextFromCurr3 = dtdNextFromCurr();
        if (!WstxInputData.isSpaceChar(cDtdNextFromCurr3)) {
            if (cDtdNextFromCurr3 != '?' || dtdNextFromCurr() != '>') {
                throwUnexpectedChar(cDtdNextFromCurr3, ErrorConsts.ERR_WF_PI_XML_MISSING_SPACE);
            }
            DTDEventListener dTDEventListener = this.mEventListener;
            if (dTDEventListener != null) {
                dTDEventListener.dtdProcessingInstruction(fullName, "");
                return;
            }
            return;
        }
        if (this.mEventListener == null) {
            while (true) {
                int i10 = this.mInputPtr;
                if (i10 < this.mInputEnd) {
                    char[] cArr = this.mInputBuffer;
                    this.mInputPtr = i10 + 1;
                    cDtdNextFromCurr2 = cArr[i10];
                } else {
                    cDtdNextFromCurr2 = dtdNextFromCurr();
                }
                if (cDtdNextFromCurr2 == '?') {
                    do {
                        int i11 = this.mInputPtr;
                        if (i11 < this.mInputEnd) {
                            char[] cArr2 = this.mInputBuffer;
                            this.mInputPtr = i11 + 1;
                            cDtdNextFromCurr2 = cArr2[i11];
                        } else {
                            cDtdNextFromCurr2 = dtdNextFromCurr();
                        }
                    } while (cDtdNextFromCurr2 == '?');
                    if (cDtdNextFromCurr2 == '>') {
                        return;
                    }
                }
                if (cDtdNextFromCurr2 < ' ') {
                    if (cDtdNextFromCurr2 == '\n' || cDtdNextFromCurr2 == '\r') {
                        skipCRLF(cDtdNextFromCurr2);
                    } else if (cDtdNextFromCurr2 != '\t') {
                        throwInvalidSpace(cDtdNextFromCurr2);
                    }
                }
            }
        } else {
            while (cDtdNextFromCurr3 <= ' ') {
                if (cDtdNextFromCurr3 == '\n' || cDtdNextFromCurr3 == '\r') {
                    skipCRLF(cDtdNextFromCurr3);
                } else if (cDtdNextFromCurr3 != '\t' && cDtdNextFromCurr3 != ' ') {
                    throwInvalidSpace(cDtdNextFromCurr3);
                }
                int i12 = this.mInputPtr;
                if (i12 < this.mInputEnd) {
                    char[] cArr3 = this.mInputBuffer;
                    this.mInputPtr = i12 + 1;
                    cDtdNextFromCurr3 = cArr3[i12];
                } else {
                    cDtdNextFromCurr3 = dtdNextFromCurr();
                }
            }
            TextBuffer textBuffer = getTextBuffer();
            char[] currentSegment = textBuffer.getCurrentSegment();
            int i13 = 0;
            while (true) {
                if (cDtdNextFromCurr3 == '?') {
                    while (true) {
                        int i14 = this.mInputPtr;
                        if (i14 < this.mInputEnd) {
                            char[] cArr4 = this.mInputBuffer;
                            this.mInputPtr = i14 + 1;
                            cDtdNextFromCurr = cArr4[i14];
                        } else {
                            cDtdNextFromCurr = dtdNextFromCurr();
                        }
                        if (cDtdNextFromCurr != '?') {
                            break;
                        }
                        if (i13 >= currentSegment.length) {
                            currentSegment = textBuffer.finishCurrentSegment();
                            i13 = 0;
                        }
                        currentSegment[i13] = cDtdNextFromCurr;
                        i13++;
                    }
                    if (cDtdNextFromCurr == '>') {
                        textBuffer.setCurrentLength(i13);
                        this.mEventListener.dtdProcessingInstruction(fullName, textBuffer.contentsAsString());
                        return;
                    }
                    this.mInputPtr--;
                    cDtdNextFromCurr3 = '?';
                } else if (cDtdNextFromCurr3 < ' ') {
                    if (cDtdNextFromCurr3 == '\n' || cDtdNextFromCurr3 == '\r') {
                        skipCRLF(cDtdNextFromCurr3);
                        cDtdNextFromCurr3 = '\n';
                    } else if (cDtdNextFromCurr3 != '\t') {
                        throwInvalidSpace(cDtdNextFromCurr3);
                    }
                }
                if (i13 >= currentSegment.length) {
                    currentSegment = textBuffer.finishCurrentSegment();
                    i13 = 0;
                }
                int i15 = i13 + 1;
                currentSegment[i13] = cDtdNextFromCurr3;
                int i16 = this.mInputPtr;
                if (i16 < this.mInputEnd) {
                    char[] cArr5 = this.mInputBuffer;
                    this.mInputPtr = i16 + 1;
                    cDtdNextFromCurr3 = cArr5[i16];
                } else {
                    cDtdNextFromCurr3 = dtdNextFromCurr();
                }
                i13 = i15;
            }
        }
    }

    public void setFlattenWriter(Writer writer, boolean z10, boolean z11, boolean z12) {
        this.mFlattenWriter = new DTDWriter(writer, z10, z11, z12);
    }
}
