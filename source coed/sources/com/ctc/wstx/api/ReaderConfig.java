package com.ctc.wstx.api;

import androidx.appcompat.widget.q;
import androidx.appcompat.widget.x;
import com.ctc.wstx.cfg.InputConfigFlags;
import com.ctc.wstx.dtd.DTDEventListener;
import com.ctc.wstx.ent.EntityDecl;
import com.ctc.wstx.ent.IntEntity;
import com.ctc.wstx.io.BufferRecycler;
import com.ctc.wstx.util.ArgUtil;
import com.ctc.wstx.util.DataUtil;
import com.ctc.wstx.util.SymbolTable;
import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.lang.ref.SoftReference;
import java.net.URL;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;
import javax.xml.stream.XMLInputFactory;
import javax.xml.stream.XMLReporter;
import javax.xml.stream.XMLResolver;
import org.codehaus.stax2.XMLInputFactory2;
import org.codehaus.stax2.XMLStreamProperties;
import org.codehaus.stax2.validation.DTDValidationSchema;

/* JADX INFO: loaded from: classes.dex */
public final class ReaderConfig extends CommonConfig implements InputConfigFlags {
    static final int DEFAULT_FLAGS_FULL = 2973213;
    static final int DEFAULT_FLAGS_J2ME = 2973213;
    public static final int DEFAULT_MAX_ATTRIBUTES_PER_ELEMENT = 1000;
    public static final int DEFAULT_MAX_ATTRIBUTE_LENGTH = 524288;
    public static final int DEFAULT_MAX_DTD_DEPTH = 500;
    public static final int DEFAULT_MAX_ELEMENT_DEPTH = 1000;
    public static final int DEFAULT_MAX_ENTITY_COUNT = 100000;
    public static final int DEFAULT_MAX_ENTITY_DEPTH = 500;
    static final int DEFAULT_SHORTEST_TEXT_SEGMENT = 64;
    static final int DTD_CACHE_SIZE_J2ME = 5;
    static final int DTD_CACHE_SIZE_J2SE = 12;
    static final int MIN_INPUT_BUFFER_LENGTH = 8;
    static final int PROP_ALLOW_SURROGATE_PAIR_ENTITIES = 70;
    static final int PROP_ALLOW_XML11_ESCAPED_CHARS_IN_XML10 = 47;
    static final int PROP_AUTO_CLOSE_INPUT = 25;
    static final int PROP_BASE_URL = 57;
    static final int PROP_CACHE_DTDS = 42;
    static final int PROP_CACHE_DTDS_BY_PUBLIC_ID = 43;
    static final int PROP_COALESCE_TEXT = 1;
    static final int PROP_CUSTOM_INTERNAL_ENTITIES = 53;
    static final int PROP_DTD_OVERRIDE = 27;
    static final int PROP_DTD_RESOLVER = 54;
    static final int PROP_ENTITY_RESOLVER = 55;
    public static final int PROP_EVENT_ALLOCATOR = 7;
    static final int PROP_INPUT_BUFFER_LENGTH = 50;
    static final int PROP_INPUT_PARSING_MODE = 58;
    static final int PROP_INTERN_NAMES = 21;
    static final int PROP_INTERN_NAMES_EXPLICIT = 26;
    static final int PROP_INTERN_NS_URIS = 20;
    static final int PROP_INTERN_NS_URIS_EXPLICIT = 27;
    static final int PROP_JAXP_SECURE_PROCESSING = 30;
    static final int PROP_LAZY_PARSING = 44;
    static final int PROP_MAX_ATTRIBUTES_PER_ELEMENT = 60;
    static final int PROP_MAX_ATTRIBUTE_SIZE = 65;
    static final int PROP_MAX_CHARACTERS = 64;
    static final int PROP_MAX_CHILDREN_PER_ELEMENT = 61;
    static final int PROP_MAX_DTD_DEPTH = 69;
    static final int PROP_MAX_ELEMENT_COUNT = 62;
    static final int PROP_MAX_ELEMENT_DEPTH = 63;
    static final int PROP_MAX_ENTITY_COUNT = 67;
    static final int PROP_MAX_ENTITY_DEPTH = 68;
    static final int PROP_MAX_TEXT_LENGTH = 66;
    static final int PROP_MIN_TEXT_SEGMENT = 52;
    static final int PROP_NAMESPACE_AWARE = 2;
    static final int PROP_NORMALIZE_LFS = 40;
    static final int PROP_PRESERVE_LOCATION = 24;
    static final int PROP_REPLACE_ENTITY_REFS = 3;
    static final int PROP_REPORT_CDATA = 22;
    static final int PROP_REPORT_PROLOG_WS = 23;
    static final int PROP_SUPPORT_DTD = 6;
    static final int PROP_SUPPORT_DTDPP = 45;
    static final int PROP_SUPPORT_EXTERNAL_ENTITIES = 4;
    static final int PROP_SUPPORT_XMLID = 26;
    static final int PROP_TREAT_CHAR_REFS_AS_ENTS = 46;
    static final int PROP_UNDECLARED_ENTITY_RESOLVER = 56;
    static final int PROP_VALIDATE_AGAINST_DTD = 5;
    static final int PROP_WARNING_REPORTER = 8;
    static final int PROP_XML_RESOLVER = 9;
    private static final int SPEC_PROC_COUNT = 4;
    private static final int SP_IX_CUSTOM_ENTITIES = 0;
    private static final int SP_IX_DTD_EVENT_LISTENER = 2;
    private static final int SP_IX_DTD_OVERRIDE = 3;
    private static final int SP_IX_UNDECL_ENT_RESOLVER = 1;
    static final ThreadLocal<SoftReference<BufferRecycler>> mRecyclerRef;
    static final HashMap<String, Integer> sProperties;
    protected boolean mAllowSurrogatePairEntities;
    protected URL mBaseURL;
    protected int mConfigFlagMods;
    protected int mConfigFlags;
    BufferRecycler mCurrRecycler;
    XMLResolver mDtdResolver;
    XMLResolver mEntityResolver;
    protected int mInputBufferLen;
    protected final boolean mIsJ2MESubset;
    protected int mMaxAttributeSize;
    protected int mMaxAttributesPerElement;
    protected long mMaxCharacters;
    protected int mMaxChildrenPerElement;
    protected int mMaxDtdDepth;
    protected long mMaxElementCount;
    protected int mMaxElementDepth;
    protected long mMaxEntityCount;
    protected int mMaxEntityDepth;
    protected int mMaxTextLength;
    protected int mMinTextSegmentLen;
    protected WstxInputProperties.ParsingMode mParsingMode;
    XMLReporter mReporter;
    Object[] mSpecialProperties;
    protected final SymbolTable mSymbols;
    protected boolean mXml11;

    static {
        HashMap<String, Integer> map = new HashMap<>(64);
        sProperties = map;
        x.f(1, map, XMLInputFactory.IS_COALESCING, 2, "javax.xml.stream.isNamespaceAware");
        x.f(3, map, XMLInputFactory.IS_REPLACING_ENTITY_REFERENCES, 4, XMLInputFactory.IS_SUPPORTING_EXTERNAL_ENTITIES);
        x.f(5, map, XMLInputFactory.IS_VALIDATING, 6, XMLInputFactory.SUPPORT_DTD);
        x.f(7, map, XMLInputFactory.ALLOCATOR, 8, "javax.xml.stream.reporter");
        x.f(9, map, XMLInputFactory.RESOLVER, 21, XMLInputFactory2.P_INTERN_NAMES);
        x.f(20, map, XMLInputFactory2.P_INTERN_NS_URIS, 22, XMLInputFactory2.P_REPORT_CDATA);
        x.f(23, map, XMLInputFactory2.P_REPORT_PROLOG_WHITESPACE, 24, XMLInputFactory2.P_PRESERVE_LOCATION);
        x.f(25, map, XMLInputFactory2.P_AUTO_CLOSE_INPUT, 26, XMLStreamProperties.XSP_SUPPORT_XMLID);
        x.f(27, map, "org.codehaus.stax2.propDtdOverride", 30, "http://javax.xml.XMLConstants/feature/secure-processing");
        x.f(42, map, WstxInputProperties.P_CACHE_DTDS, 43, WstxInputProperties.P_CACHE_DTDS_BY_PUBLIC_ID);
        x.f(44, map, "com.ctc.wstx.lazyParsing", 46, WstxInputProperties.P_TREAT_CHAR_REFS_AS_ENTS);
        x.f(47, map, WstxInputProperties.P_ALLOW_XML11_ESCAPED_CHARS_IN_XML10, 40, WstxInputProperties.P_NORMALIZE_LFS);
        x.f(50, map, WstxInputProperties.P_INPUT_BUFFER_LENGTH, 52, WstxInputProperties.P_MIN_TEXT_SEGMENT);
        x.f(60, map, WstxInputProperties.P_MAX_ATTRIBUTES_PER_ELEMENT, 65, WstxInputProperties.P_MAX_ATTRIBUTE_SIZE);
        x.f(61, map, WstxInputProperties.P_MAX_CHILDREN_PER_ELEMENT, 66, WstxInputProperties.P_MAX_TEXT_LENGTH);
        x.f(62, map, WstxInputProperties.P_MAX_ELEMENT_COUNT, 63, WstxInputProperties.P_MAX_ELEMENT_DEPTH);
        x.f(68, map, WstxInputProperties.P_MAX_ENTITY_DEPTH, 67, WstxInputProperties.P_MAX_ENTITY_COUNT);
        x.f(69, map, WstxInputProperties.P_MAX_DTD_DEPTH, 64, WstxInputProperties.P_MAX_CHARACTERS);
        x.f(53, map, WstxInputProperties.P_CUSTOM_INTERNAL_ENTITIES, 54, WstxInputProperties.P_DTD_RESOLVER);
        x.f(55, map, WstxInputProperties.P_ENTITY_RESOLVER, 56, WstxInputProperties.P_UNDECLARED_ENTITY_RESOLVER);
        x.f(57, map, WstxInputProperties.P_BASE_URL, 70, WstxInputProperties.P_ALLOW_SURROGATE_PAIR_ENTITIES);
        map.put(WstxInputProperties.P_INPUT_PARSING_MODE, 58);
        mRecyclerRef = new ThreadLocal<>();
    }

    private ReaderConfig(ReaderConfig readerConfig, boolean z10, SymbolTable symbolTable, int i10, int i11, int i12, int i13) {
        super(readerConfig);
        this.mMaxAttributesPerElement = 1000;
        this.mMaxAttributeSize = 524288;
        this.mMaxChildrenPerElement = NetworkUtil.UNAVAILABLE;
        this.mMaxElementDepth = 1000;
        this.mMaxElementCount = Long.MAX_VALUE;
        this.mMaxCharacters = Long.MAX_VALUE;
        this.mMaxTextLength = NetworkUtil.UNAVAILABLE;
        this.mMaxEntityDepth = 500;
        this.mMaxEntityCount = 100000L;
        this.mMaxDtdDepth = 500;
        this.mAllowSurrogatePairEntities = false;
        this.mParsingMode = WstxInputProperties.PARSING_MODE_DOCUMENT;
        this.mXml11 = false;
        this.mDtdResolver = null;
        this.mEntityResolver = null;
        this.mSpecialProperties = null;
        this.mCurrRecycler = null;
        this.mIsJ2MESubset = z10;
        this.mSymbols = symbolTable;
        this.mConfigFlags = i10;
        this.mConfigFlagMods = i11;
        this.mInputBufferLen = i12;
        this.mMinTextSegmentLen = i13;
        if (readerConfig != null) {
            this.mMaxAttributesPerElement = readerConfig.mMaxAttributesPerElement;
            this.mMaxAttributeSize = readerConfig.mMaxAttributeSize;
            this.mMaxChildrenPerElement = readerConfig.mMaxChildrenPerElement;
            this.mMaxElementCount = readerConfig.mMaxElementCount;
            this.mMaxElementDepth = readerConfig.mMaxElementDepth;
            this.mMaxCharacters = readerConfig.mMaxCharacters;
            this.mMaxTextLength = readerConfig.mMaxTextLength;
            this.mMaxEntityDepth = readerConfig.mMaxEntityDepth;
            this.mMaxEntityCount = readerConfig.mMaxEntityCount;
            this.mMaxDtdDepth = readerConfig.mMaxDtdDepth;
        }
        SoftReference<BufferRecycler> softReference = mRecyclerRef.get();
        if (softReference != null) {
            this.mCurrRecycler = softReference.get();
        }
    }

    private final Object _getSpecialProperty(int i10) {
        Object[] objArr = this.mSpecialProperties;
        if (objArr == null) {
            return null;
        }
        return objArr[i10];
    }

    private final void _setSpecialProperty(int i10, Object obj) {
        if (this.mSpecialProperties == null) {
            this.mSpecialProperties = new Object[4];
        }
        this.mSpecialProperties[i10] = obj;
    }

    public static ReaderConfig createFullDefaults() {
        return new ReaderConfig(null, false, null, 2973213, 0, 4000, 64);
    }

    public static ReaderConfig createJ2MEDefaults() {
        return new ReaderConfig(null, true, null, 2973213, 0, 2000, 64);
    }

    private BufferRecycler createRecycler() {
        BufferRecycler bufferRecycler = new BufferRecycler();
        mRecyclerRef.set(new SoftReference<>(bufferRecycler));
        return bufferRecycler;
    }

    private void setConfigFlag(int i10, boolean z10) {
        if (z10) {
            this.mConfigFlags |= i10;
        } else {
            this.mConfigFlags &= ~i10;
        }
        this.mConfigFlagMods = i10 | this.mConfigFlagMods;
    }

    public boolean _hasConfigFlag(int i10) {
        return (i10 & this.mConfigFlags) != 0;
    }

    public boolean _hasExplicitConfigFlag(int i10) {
        return _hasConfigFlag(i10) && (i10 & this.mConfigFlagMods) != 0;
    }

    public byte[] allocFullBBuffer(int i10) {
        byte[] fullBBuffer;
        BufferRecycler bufferRecycler = this.mCurrRecycler;
        return (bufferRecycler == null || (fullBBuffer = bufferRecycler.getFullBBuffer(i10)) == null) ? new byte[i10] : fullBBuffer;
    }

    public char[] allocFullCBuffer(int i10) {
        char[] fullCBuffer;
        BufferRecycler bufferRecycler = this.mCurrRecycler;
        return (bufferRecycler == null || (fullCBuffer = bufferRecycler.getFullCBuffer(i10)) == null) ? new char[i10] : fullCBuffer;
    }

    public char[] allocMediumCBuffer(int i10) {
        char[] mediumCBuffer;
        BufferRecycler bufferRecycler = this.mCurrRecycler;
        return (bufferRecycler == null || (mediumCBuffer = bufferRecycler.getMediumCBuffer(i10)) == null) ? new char[i10] : mediumCBuffer;
    }

    public char[] allocSmallCBuffer(int i10) {
        char[] smallCBuffer;
        BufferRecycler bufferRecycler = this.mCurrRecycler;
        return (bufferRecycler == null || (smallCBuffer = bufferRecycler.getSmallCBuffer(i10)) == null) ? new char[i10] : smallCBuffer;
    }

    public boolean allowsSurrogatePairEntities() {
        return this.mAllowSurrogatePairEntities;
    }

    public void clearConfigFlag(int i10) {
        this.mConfigFlags &= ~i10;
        this.mConfigFlagMods = i10 | this.mConfigFlagMods;
    }

    public void configureForConvenience() {
        doCoalesceText(true);
        doReplaceEntityRefs(true);
        doReportCData(false);
        doReportPrologWhitespace(false);
        doPreserveLocation(true);
        doParseLazily(false);
    }

    public void configureForLowMemUsage() {
        doCoalesceText(false);
        doPreserveLocation(false);
        doCacheDTDs(false);
        doParseLazily(true);
        doXmlIdUniqChecks(false);
        setShortestReportedTextSegment(64);
        setInputBufferLength(512);
    }

    public void configureForRoundTripping() {
        doCoalesceText(false);
        doReplaceEntityRefs(false);
        doReportCData(true);
        doReportPrologWhitespace(true);
        doTreatCharRefsAsEnts(true);
        doNormalizeLFs(false);
        setShortestReportedTextSegment(NetworkUtil.UNAVAILABLE);
    }

    public void configureForSpeed() {
        doCoalesceText(false);
        doPreserveLocation(false);
        doReportPrologWhitespace(false);
        doInternNsURIs(true);
        doXmlIdUniqChecks(false);
        doCacheDTDs(true);
        doParseLazily(true);
        setShortestReportedTextSegment(16);
        setInputBufferLength(aw.ck);
    }

    public void configureForXmlConformance() {
        doSupportNamespaces(true);
        doSupportDTDs(true);
        doSupportExternalEntities(true);
        doReplaceEntityRefs(true);
        doXmlIdTyping(true);
        doXmlIdUniqChecks(true);
    }

    public ReaderConfig createNonShared(SymbolTable symbolTable) {
        ReaderConfig readerConfig = new ReaderConfig(this, this.mIsJ2MESubset, symbolTable, this.mConfigFlags, this.mConfigFlagMods, this.mInputBufferLen, this.mMinTextSegmentLen);
        readerConfig.mReporter = this.mReporter;
        readerConfig.mDtdResolver = this.mDtdResolver;
        readerConfig.mEntityResolver = this.mEntityResolver;
        readerConfig.mBaseURL = this.mBaseURL;
        readerConfig.mParsingMode = this.mParsingMode;
        readerConfig.mMaxAttributesPerElement = this.mMaxAttributesPerElement;
        readerConfig.mMaxAttributeSize = this.mMaxAttributeSize;
        readerConfig.mMaxChildrenPerElement = this.mMaxChildrenPerElement;
        readerConfig.mMaxElementCount = this.mMaxElementCount;
        readerConfig.mMaxCharacters = this.mMaxCharacters;
        readerConfig.mMaxTextLength = this.mMaxTextLength;
        readerConfig.mMaxElementDepth = this.mMaxElementDepth;
        readerConfig.mMaxEntityDepth = this.mMaxEntityDepth;
        readerConfig.mMaxEntityCount = this.mMaxEntityCount;
        readerConfig.mMaxDtdDepth = this.mMaxDtdDepth;
        readerConfig.mAllowSurrogatePairEntities = this.mAllowSurrogatePairEntities;
        Object[] objArr = this.mSpecialProperties;
        if (objArr != null) {
            int length = objArr.length;
            Object[] objArr2 = new Object[length];
            System.arraycopy(objArr, 0, objArr2, 0, length);
            readerConfig.mSpecialProperties = objArr2;
        }
        return readerConfig;
    }

    public void doAllowSurrogatePairEntities(boolean z10) {
        this.mAllowSurrogatePairEntities = z10;
    }

    public void doAllowXml11EscapedCharsInXml10(boolean z10) {
        setConfigFlag(16777216, z10);
    }

    public void doAutoCloseInput(boolean z10) {
        setConfigFlag(8192, z10);
    }

    public void doCacheDTDs(boolean z10) {
        setConfigFlag(65536, z10);
    }

    public void doCacheDTDsByPublicId(boolean z10) {
        setConfigFlag(InputConfigFlags.CFG_CACHE_DTDS_BY_PUBLIC_ID, z10);
    }

    public void doCoalesceText(boolean z10) {
        setConfigFlag(2, z10);
    }

    public void doInternNames(boolean z10) {
        setConfigFlag(1024, z10);
    }

    public void doInternNsURIs(boolean z10) {
        setConfigFlag(2048, z10);
    }

    public void doNormalizeLFs(boolean z10) {
        setConfigFlag(16384, z10);
    }

    public void doParseLazily(boolean z10) {
        setConfigFlag(InputConfigFlags.CFG_LAZY_PARSING, z10);
    }

    public void doPreserveLocation(boolean z10) {
        setConfigFlag(4096, z10);
    }

    public void doProcessSecurely(boolean z10) {
        setConfigFlag(33554432, z10);
        if (z10) {
            doSupportExternalEntities(false);
        }
    }

    public void doReplaceEntityRefs(boolean z10) {
        setConfigFlag(4, z10);
    }

    public void doReportCData(boolean z10) {
        setConfigFlag(512, z10);
    }

    public void doReportPrologWhitespace(boolean z10) {
        setConfigFlag(256, z10);
    }

    public void doSupportDTDPP(boolean z10) {
        setConfigFlag(524288, z10);
    }

    public void doSupportDTDs(boolean z10) {
        setConfigFlag(16, z10);
    }

    public void doSupportExternalEntities(boolean z10) {
        setConfigFlag(8, z10);
    }

    public void doSupportNamespaces(boolean z10) {
        setConfigFlag(1, z10);
    }

    public void doTreatCharRefsAsEnts(boolean z10) {
        setConfigFlag(InputConfigFlags.CFG_TREAT_CHAR_REFS_AS_ENTS, z10);
    }

    public void doValidateWithDTD(boolean z10) {
        setConfigFlag(32, z10);
    }

    public void doXmlIdTyping(boolean z10) {
        setConfigFlag(InputConfigFlags.CFG_XMLID_TYPING, z10);
    }

    public void doXmlIdUniqChecks(boolean z10) {
        setConfigFlag(InputConfigFlags.CFG_XMLID_UNIQ_CHECKS, z10);
    }

    @Override // com.ctc.wstx.api.CommonConfig
    public /* bridge */ /* synthetic */ boolean doesSupportXml11() {
        return super.doesSupportXml11();
    }

    @Override // com.ctc.wstx.api.CommonConfig
    public /* bridge */ /* synthetic */ boolean doesSupportXmlId() {
        return super.doesSupportXmlId();
    }

    public void enableXml11(boolean z10) {
        this.mXml11 = z10;
    }

    public EntityDecl findCustomInternalEntity(String str) {
        Map map = (Map) _getSpecialProperty(0);
        if (map == null) {
            return null;
        }
        return (EntityDecl) map.get(str);
    }

    @Override // com.ctc.wstx.api.CommonConfig
    public int findPropertyId(String str) {
        Integer num = sProperties.get(str);
        if (num == null) {
            return -1;
        }
        return num.intValue();
    }

    public void freeFullBBuffer(byte[] bArr) {
        if (this.mCurrRecycler == null) {
            this.mCurrRecycler = createRecycler();
        }
        this.mCurrRecycler.returnFullBBuffer(bArr);
    }

    public void freeFullCBuffer(char[] cArr) {
        if (this.mCurrRecycler == null) {
            this.mCurrRecycler = createRecycler();
        }
        this.mCurrRecycler.returnFullCBuffer(cArr);
    }

    public void freeMediumCBuffer(char[] cArr) {
        if (this.mCurrRecycler == null) {
            this.mCurrRecycler = createRecycler();
        }
        this.mCurrRecycler.returnMediumCBuffer(cArr);
    }

    public void freeSmallCBuffer(char[] cArr) {
        if (this.mCurrRecycler == null) {
            this.mCurrRecycler = createRecycler();
        }
        this.mCurrRecycler.returnSmallCBuffer(cArr);
    }

    public URL getBaseURL() {
        return this.mBaseURL;
    }

    public int getConfigFlags() {
        return this.mConfigFlags;
    }

    public Map<String, EntityDecl> getCustomInternalEntities() {
        Map map = (Map) _getSpecialProperty(0);
        if (map == null) {
            return Collections.EMPTY_MAP;
        }
        int size = map.size();
        HashMap map2 = new HashMap(size + (size >> 2), 0.81f);
        for (Map.Entry entry : map.entrySet()) {
            map2.put((String) entry.getKey(), (EntityDecl) entry.getValue());
        }
        return map2;
    }

    public DTDEventListener getDTDEventListener() {
        return (DTDEventListener) _getSpecialProperty(2);
    }

    public DTDValidationSchema getDTDOverride() {
        return (DTDValidationSchema) _getSpecialProperty(3);
    }

    public int getDtdCacheSize() {
        return this.mIsJ2MESubset ? 5 : 12;
    }

    public XMLResolver getDtdResolver() {
        return this.mDtdResolver;
    }

    public XMLResolver getEntityResolver() {
        return this.mEntityResolver;
    }

    public int getInputBufferLength() {
        return this.mInputBufferLen;
    }

    public WstxInputProperties.ParsingMode getInputParsingMode() {
        return this.mParsingMode;
    }

    public int getMaxAttributeSize() {
        return this.mMaxAttributeSize;
    }

    public int getMaxAttributesPerElement() {
        return this.mMaxAttributesPerElement;
    }

    public long getMaxCharacters() {
        return this.mMaxCharacters;
    }

    public int getMaxChildrenPerElement() {
        return this.mMaxChildrenPerElement;
    }

    public int getMaxDtdDepth() {
        return this.mMaxDtdDepth;
    }

    public long getMaxElementCount() {
        return this.mMaxElementCount;
    }

    public int getMaxElementDepth() {
        return this.mMaxElementDepth;
    }

    public long getMaxEntityCount() {
        return this.mMaxEntityCount;
    }

    public int getMaxEntityDepth() {
        return this.mMaxEntityDepth;
    }

    public long getMaxTextLength() {
        return this.mMaxTextLength;
    }

    @Override // com.ctc.wstx.api.CommonConfig
    public Object getProperty(int i10) {
        if (i10 == 30) {
            return Boolean.valueOf(_hasConfigFlag(33554432));
        }
        if (i10 == 40) {
            return willNormalizeLFs() ? Boolean.TRUE : Boolean.FALSE;
        }
        if (i10 == 50) {
            return Integer.valueOf(getInputBufferLength());
        }
        if (i10 == 46) {
            return willTreatCharRefsAsEnts() ? Boolean.TRUE : Boolean.FALSE;
        }
        if (i10 == 47) {
            return willAllowXml11EscapedCharsInXml10() ? Boolean.TRUE : Boolean.FALSE;
        }
        switch (i10) {
            case 1:
                return willCoalesceText() ? Boolean.TRUE : Boolean.FALSE;
            case 2:
                return willSupportNamespaces() ? Boolean.TRUE : Boolean.FALSE;
            case 3:
                return willReplaceEntityRefs() ? Boolean.TRUE : Boolean.FALSE;
            case 4:
                return willSupportExternalEntities() ? Boolean.TRUE : Boolean.FALSE;
            case 5:
                return willValidateWithDTD() ? Boolean.TRUE : Boolean.FALSE;
            case 6:
                return willSupportDTDs() ? Boolean.TRUE : Boolean.FALSE;
            case 7:
                return null;
            case 8:
                return getXMLReporter();
            case 9:
                return getXMLResolver();
            default:
                switch (i10) {
                    case 20:
                        return willInternNsURIs() ? Boolean.TRUE : Boolean.FALSE;
                    case 21:
                        return willInternNames() ? Boolean.TRUE : Boolean.FALSE;
                    case 22:
                        return willReportCData() ? Boolean.TRUE : Boolean.FALSE;
                    case 23:
                        return willReportPrologWhitespace() ? Boolean.TRUE : Boolean.FALSE;
                    case 24:
                        return willPreserveLocation() ? Boolean.TRUE : Boolean.FALSE;
                    case 25:
                        return willAutoCloseInput() ? Boolean.TRUE : Boolean.FALSE;
                    case 26:
                        if (_hasConfigFlag(InputConfigFlags.CFG_XMLID_TYPING)) {
                            return _hasConfigFlag(InputConfigFlags.CFG_XMLID_UNIQ_CHECKS) ? XMLStreamProperties.XSP_V_XMLID_FULL : XMLStreamProperties.XSP_V_XMLID_TYPING;
                        }
                        return XMLStreamProperties.XSP_V_XMLID_NONE;
                    case 27:
                        return getDTDOverride();
                    default:
                        switch (i10) {
                            case 42:
                                return willCacheDTDs() ? Boolean.TRUE : Boolean.FALSE;
                            case 43:
                                return willCacheDTDsByPublicId() ? Boolean.TRUE : Boolean.FALSE;
                            case 44:
                                return willParseLazily() ? Boolean.TRUE : Boolean.FALSE;
                            default:
                                switch (i10) {
                                    case 52:
                                        return Integer.valueOf(getShortestReportedTextSegment());
                                    case 53:
                                        return getCustomInternalEntities();
                                    case 54:
                                        return getDtdResolver();
                                    case 55:
                                        return getEntityResolver();
                                    case 56:
                                        return getUndeclaredEntityResolver();
                                    case 57:
                                        return getBaseURL();
                                    case 58:
                                        return getInputParsingMode();
                                    default:
                                        switch (i10) {
                                            case 60:
                                                return Integer.valueOf(getMaxAttributesPerElement());
                                            case 61:
                                                return Integer.valueOf(getMaxChildrenPerElement());
                                            case 62:
                                                return Long.valueOf(getMaxElementCount());
                                            case 63:
                                                return Integer.valueOf(getMaxElementDepth());
                                            case 64:
                                                return Long.valueOf(getMaxCharacters());
                                            case 65:
                                                return Integer.valueOf(getMaxAttributeSize());
                                            case 66:
                                                return Long.valueOf(getMaxTextLength());
                                            case 67:
                                                return Long.valueOf(getMaxEntityCount());
                                            case 68:
                                                return Integer.valueOf(getMaxEntityDepth());
                                            case 69:
                                                return Integer.valueOf(getMaxDtdDepth());
                                            case 70:
                                                return Boolean.valueOf(allowsSurrogatePairEntities());
                                            default:
                                                throw new IllegalStateException(q.d(i10, "Internal error: no handler for property with internal id ", "."));
                                        }
                                }
                        }
                }
        }
    }

    @Override // com.ctc.wstx.api.CommonConfig
    public /* bridge */ /* synthetic */ Object getProperty(String str) {
        return super.getProperty(str);
    }

    public int getShortestReportedTextSegment() {
        return this.mMinTextSegmentLen;
    }

    public SymbolTable getSymbols() {
        return this.mSymbols;
    }

    public XMLResolver getUndeclaredEntityResolver() {
        return (XMLResolver) _getSpecialProperty(1);
    }

    public XMLReporter getXMLReporter() {
        return this.mReporter;
    }

    public XMLResolver getXMLResolver() {
        return this.mEntityResolver;
    }

    public boolean hasInternNamesBeenEnabled() {
        return _hasExplicitConfigFlag(1024);
    }

    public boolean hasInternNsURIsBeenEnabled() {
        return _hasExplicitConfigFlag(2048);
    }

    public boolean inputParsingModeDocuments() {
        return this.mParsingMode == WstxInputProperties.PARSING_MODE_DOCUMENTS;
    }

    public boolean inputParsingModeFragment() {
        return this.mParsingMode == WstxInputProperties.PARSING_MODE_FRAGMENT;
    }

    public boolean isCoalescingExplicitlyDisabled() {
        return (_hasConfigFlag(2) || (2 & this.mConfigFlagMods) == 0) ? false : true;
    }

    @Override // com.ctc.wstx.api.CommonConfig
    public /* bridge */ /* synthetic */ boolean isPropertySupported(String str) {
        return super.isPropertySupported(str);
    }

    public boolean isXml11() {
        return this.mXml11;
    }

    public void resetState() {
        this.mXml11 = false;
    }

    @Override // com.ctc.wstx.api.CommonConfig
    public /* bridge */ /* synthetic */ boolean returnNullForDefaultNamespace() {
        return super.returnNullForDefaultNamespace();
    }

    public void setBaseURL(URL url) {
        this.mBaseURL = url;
    }

    public void setConfigFlag(int i10) {
        this.mConfigFlags |= i10;
        this.mConfigFlagMods = i10 | this.mConfigFlagMods;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v0, types: [java.util.Map] */
    /* JADX WARN: Type inference failed for: r1v3, types: [java.util.HashMap] */
    public void setCustomInternalEntities(Map<String, ?> map) {
        Object map2;
        if (map == null || map.size() < 1) {
            map2 = Collections.EMPTY_MAP;
        } else {
            int size = map.size();
            map2 = new HashMap(size + (size >> 1), 0.75f);
            for (Map.Entry<String, ?> entry : map.entrySet()) {
                Object value = entry.getValue();
                char[] emptyCharArray = value == null ? DataUtil.getEmptyCharArray() : value instanceof char[] ? (char[]) value : value.toString().toCharArray();
                String key = entry.getKey();
                map2.put(key, IntEntity.create(key, emptyCharArray));
            }
        }
        _setSpecialProperty(0, map2);
    }

    public void setDTDEventListener(DTDEventListener dTDEventListener) {
        _setSpecialProperty(2, dTDEventListener);
    }

    public void setDTDOverride(DTDValidationSchema dTDValidationSchema) {
        _setSpecialProperty(3, dTDValidationSchema);
    }

    public void setDtdResolver(XMLResolver xMLResolver) {
        this.mDtdResolver = xMLResolver;
    }

    public void setEntityResolver(XMLResolver xMLResolver) {
        this.mEntityResolver = xMLResolver;
    }

    public void setInputBufferLength(int i10) {
        if (i10 < 8) {
            i10 = 8;
        }
        this.mInputBufferLen = i10;
    }

    public void setInputParsingMode(WstxInputProperties.ParsingMode parsingMode) {
        this.mParsingMode = parsingMode;
    }

    public void setMaxAttributeSize(int i10) {
        this.mMaxAttributeSize = i10;
    }

    public void setMaxAttributesPerElement(int i10) {
        this.mMaxAttributesPerElement = i10;
    }

    public void setMaxCharacters(long j) {
        this.mMaxCharacters = j;
    }

    public void setMaxChildrenPerElement(int i10) {
        this.mMaxChildrenPerElement = i10;
    }

    public void setMaxDtdDepth(int i10) {
        this.mMaxDtdDepth = i10;
    }

    public void setMaxElementCount(long j) {
        this.mMaxElementCount = j;
    }

    public void setMaxElementDepth(int i10) {
        this.mMaxElementDepth = i10;
    }

    public void setMaxEntityCount(long j) {
        this.mMaxEntityCount = j;
    }

    public void setMaxEntityDepth(int i10) {
        this.mMaxEntityDepth = i10;
    }

    public void setMaxTextLength(int i10) {
        this.mMaxTextLength = i10;
    }

    @Override // com.ctc.wstx.api.CommonConfig
    public boolean setProperty(String str, int i10, Object obj) {
        boolean z10;
        URL url;
        if (i10 == 30) {
            doProcessSecurely(ArgUtil.convertToBoolean(str, obj));
        } else if (i10 == 40) {
            doNormalizeLFs(ArgUtil.convertToBoolean(str, obj));
        } else if (i10 == 50) {
            setInputBufferLength(ArgUtil.convertToInt(str, obj, 1));
        } else if (i10 == 46) {
            doTreatCharRefsAsEnts(ArgUtil.convertToBoolean(str, obj));
        } else if (i10 != 47) {
            boolean z11 = false;
            switch (i10) {
                case 1:
                    doCoalesceText(ArgUtil.convertToBoolean(str, obj));
                    break;
                case 2:
                    doSupportNamespaces(ArgUtil.convertToBoolean(str, obj));
                    break;
                case 3:
                    doReplaceEntityRefs(ArgUtil.convertToBoolean(str, obj));
                    break;
                case 4:
                    doSupportExternalEntities(ArgUtil.convertToBoolean(str, obj));
                    break;
                case 5:
                    doValidateWithDTD(ArgUtil.convertToBoolean(str, obj));
                    break;
                case 6:
                    doSupportDTDs(ArgUtil.convertToBoolean(str, obj));
                    break;
                case 7:
                    return false;
                case 8:
                    setXMLReporter((XMLReporter) obj);
                    break;
                case 9:
                    setXMLResolver((XMLResolver) obj);
                    break;
                default:
                    switch (i10) {
                        case 20:
                            doInternNsURIs(ArgUtil.convertToBoolean(str, obj));
                            break;
                        case 21:
                            doInternNames(ArgUtil.convertToBoolean(str, obj));
                            break;
                        case 22:
                            doReportCData(ArgUtil.convertToBoolean(str, obj));
                            break;
                        case 23:
                            doReportPrologWhitespace(ArgUtil.convertToBoolean(str, obj));
                            break;
                        case 24:
                            doPreserveLocation(ArgUtil.convertToBoolean(str, obj));
                            break;
                        case 25:
                            doAutoCloseInput(ArgUtil.convertToBoolean(str, obj));
                            break;
                        case 26:
                            if (XMLStreamProperties.XSP_V_XMLID_NONE.equals(obj)) {
                                z10 = false;
                            } else {
                                if (XMLStreamProperties.XSP_V_XMLID_TYPING.equals(obj)) {
                                    z10 = false;
                                } else {
                                    if (!XMLStreamProperties.XSP_V_XMLID_FULL.equals(obj)) {
                                        throw new IllegalArgumentException("Illegal argument ('" + obj + "') to set property org.codehaus.stax2.supportXmlId to: has to be one of 'disable', 'xmlidTyping' or 'xmlidFull'");
                                    }
                                    z10 = true;
                                }
                                z11 = true;
                            }
                            setConfigFlag(InputConfigFlags.CFG_XMLID_TYPING, z11);
                            setConfigFlag(InputConfigFlags.CFG_XMLID_UNIQ_CHECKS, z10);
                            break;
                        case 27:
                            setDTDOverride((DTDValidationSchema) obj);
                            break;
                        default:
                            switch (i10) {
                                case 42:
                                    doCacheDTDs(ArgUtil.convertToBoolean(str, obj));
                                    break;
                                case 43:
                                    doCacheDTDsByPublicId(ArgUtil.convertToBoolean(str, obj));
                                    break;
                                case 44:
                                    doParseLazily(ArgUtil.convertToBoolean(str, obj));
                                    break;
                                default:
                                    switch (i10) {
                                        case 52:
                                            setShortestReportedTextSegment(ArgUtil.convertToInt(str, obj, 1));
                                            break;
                                        case 53:
                                            setCustomInternalEntities((Map) obj);
                                            break;
                                        case 54:
                                            setDtdResolver((XMLResolver) obj);
                                            break;
                                        case 55:
                                            setEntityResolver((XMLResolver) obj);
                                            break;
                                        case 56:
                                            setUndeclaredEntityResolver((XMLResolver) obj);
                                            break;
                                        case 57:
                                            if (obj == null) {
                                                url = null;
                                            } else if (obj instanceof URL) {
                                                url = (URL) obj;
                                            } else {
                                                try {
                                                    url = new URL(obj.toString());
                                                } catch (Exception e10) {
                                                    throw new IllegalArgumentException(e10.getMessage(), e10);
                                                }
                                            }
                                            setBaseURL(url);
                                            break;
                                        case 58:
                                            setInputParsingMode((WstxInputProperties.ParsingMode) obj);
                                            break;
                                        default:
                                            switch (i10) {
                                                case 60:
                                                    setMaxAttributesPerElement(ArgUtil.convertToInt(str, obj, 1));
                                                    break;
                                                case 61:
                                                    setMaxChildrenPerElement(ArgUtil.convertToInt(str, obj, 1));
                                                    break;
                                                case 62:
                                                    setMaxElementCount(ArgUtil.convertToLong(str, obj, 1L));
                                                    break;
                                                case 63:
                                                    setMaxElementDepth(ArgUtil.convertToInt(str, obj, 1));
                                                    break;
                                                case 64:
                                                    setMaxCharacters(ArgUtil.convertToLong(str, obj, 1L));
                                                    break;
                                                case 65:
                                                    setMaxAttributeSize(ArgUtil.convertToInt(str, obj, 1));
                                                    break;
                                                case 66:
                                                    setMaxTextLength(ArgUtil.convertToInt(str, obj, 1));
                                                    break;
                                                case 67:
                                                    setMaxEntityCount(ArgUtil.convertToLong(str, obj, 1L));
                                                    break;
                                                case 68:
                                                    setMaxEntityDepth(ArgUtil.convertToInt(str, obj, 1));
                                                    break;
                                                case 69:
                                                    setMaxDtdDepth(ArgUtil.convertToInt(str, obj, 1));
                                                    break;
                                                case 70:
                                                    doAllowSurrogatePairEntities(ArgUtil.convertToBoolean(str, obj));
                                                    break;
                                                default:
                                                    throw new IllegalStateException(q.d(i10, "Internal error: no handler for property with internal id ", "."));
                                            }
                                            break;
                                    }
                                    break;
                            }
                            break;
                    }
                    break;
            }
        } else {
            doAllowXml11EscapedCharsInXml10(ArgUtil.convertToBoolean(str, obj));
        }
        return true;
    }

    @Override // com.ctc.wstx.api.CommonConfig
    public /* bridge */ /* synthetic */ boolean setProperty(String str, Object obj) {
        return super.setProperty(str, obj);
    }

    public void setShortestReportedTextSegment(int i10) {
        this.mMinTextSegmentLen = i10;
    }

    public void setUndeclaredEntityResolver(XMLResolver xMLResolver) {
        _setSpecialProperty(1, xMLResolver);
    }

    public void setXMLReporter(XMLReporter xMLReporter) {
        this.mReporter = xMLReporter;
    }

    public void setXMLResolver(XMLResolver xMLResolver) {
        this.mEntityResolver = xMLResolver;
        this.mDtdResolver = xMLResolver;
    }

    public boolean willAllowXml11EscapedCharsInXml10() {
        return _hasConfigFlag(16777216);
    }

    public boolean willAutoCloseInput() {
        return _hasConfigFlag(8192);
    }

    public boolean willCacheDTDs() {
        return _hasConfigFlag(65536);
    }

    public boolean willCacheDTDsByPublicId() {
        return _hasConfigFlag(InputConfigFlags.CFG_CACHE_DTDS_BY_PUBLIC_ID);
    }

    public boolean willCoalesceText() {
        return _hasConfigFlag(2);
    }

    public boolean willDoXmlIdTyping() {
        return _hasConfigFlag(InputConfigFlags.CFG_XMLID_TYPING);
    }

    public boolean willDoXmlIdUniqChecks() {
        return _hasConfigFlag(InputConfigFlags.CFG_XMLID_UNIQ_CHECKS);
    }

    public boolean willInternNames() {
        return _hasConfigFlag(1024);
    }

    public boolean willInternNsURIs() {
        return _hasConfigFlag(2048);
    }

    public boolean willNormalizeLFs() {
        return _hasConfigFlag(16384);
    }

    public boolean willParseLazily() {
        return _hasConfigFlag(InputConfigFlags.CFG_LAZY_PARSING);
    }

    public boolean willPreserveLocation() {
        return _hasConfigFlag(4096);
    }

    public boolean willProcessSecurely() {
        return _hasConfigFlag(33554432);
    }

    public boolean willReplaceEntityRefs() {
        return _hasConfigFlag(4);
    }

    public boolean willReportCData() {
        return _hasConfigFlag(512);
    }

    public boolean willReportPrologWhitespace() {
        return _hasConfigFlag(256);
    }

    public boolean willSupportDTDPP() {
        return _hasConfigFlag(524288);
    }

    public boolean willSupportDTDs() {
        return _hasConfigFlag(16);
    }

    public boolean willSupportExternalEntities() {
        return _hasConfigFlag(8);
    }

    public boolean willSupportNamespaces() {
        return _hasConfigFlag(1);
    }

    public boolean willTreatCharRefsAsEnts() {
        return _hasConfigFlag(InputConfigFlags.CFG_TREAT_CHAR_REFS_AS_ENTS);
    }

    public boolean willValidateWithDTD() {
        return _hasConfigFlag(32);
    }
}
