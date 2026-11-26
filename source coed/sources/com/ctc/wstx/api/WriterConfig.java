package com.ctc.wstx.api;

import androidx.appcompat.widget.q;
import com.ctc.wstx.cfg.OutputConfigFlags;
import com.ctc.wstx.io.BufferRecycler;
import com.ctc.wstx.util.ArgUtil;
import com.ctc.wstx.util.DataUtil;
import java.lang.ref.SoftReference;
import java.util.HashMap;
import javax.xml.stream.XMLOutputFactory;
import javax.xml.stream.XMLReporter;
import org.codehaus.stax2.XMLOutputFactory2;
import org.codehaus.stax2.io.EscapingWriterFactory;

/* JADX INFO: loaded from: classes.dex */
public final class WriterConfig extends CommonConfig implements OutputConfigFlags {
    static final boolean DEFAULT_ADD_SPACE_AFTER_EMPTY_ELEM = false;
    protected static final String DEFAULT_AUTOMATIC_NS_PREFIX = "wstxns";
    static final boolean DEFAULT_COPY_DEFAULT_ATTRS = false;
    static final boolean DEFAULT_ESCAPE_CR = true;
    static final boolean DEFAULT_FIX_CONTENT = false;
    static final int DEFAULT_FLAGS_FULL = 933;
    static final int DEFAULT_FLAGS_J2ME = 933;
    static final boolean DEFAULT_OUTPUT_CDATA_AS_TEXT = false;
    static final boolean DEFAULT_USE_DOUBLE_QUOTES_IN_XML_DECL = false;
    static final boolean DEFAULT_VALIDATE_ATTR = false;
    static final boolean DEFAULT_VALIDATE_CONTENT = true;
    static final boolean DEFAULT_VALIDATE_NAMES = false;
    static final boolean DEFAULT_VALIDATE_STRUCTURE = true;
    static final int PROP_ADD_SPACE_AFTER_EMPTY_ELEM = 14;
    static final int PROP_ATTR_VALUE_ESCAPER = 7;
    static final int PROP_AUTOMATIC_EMPTY_ELEMENTS = 2;
    static final int PROP_AUTOMATIC_END_ELEMENTS = 15;
    static final int PROP_AUTOMATIC_NS = 1;
    static final int PROP_AUTOMATIC_NS_PREFIX = 5;
    static final int PROP_AUTO_CLOSE_OUTPUT = 3;
    static final int PROP_COPY_DEFAULT_ATTRS = 12;
    static final int PROP_ENABLE_NS = 4;
    static final int PROP_ESCAPE_CR = 13;
    static final int PROP_FIX_CONTENT = 20;
    static final int PROP_OUTPUT_CDATA_AS_TEXT = 11;
    static final int PROP_OUTPUT_EMPTY_ELEMENT_HANDLER = 22;
    static final int PROP_OUTPUT_INVALID_CHAR_HANDLER = 21;
    static final int PROP_PROBLEM_REPORTER = 8;
    static final int PROP_TEXT_ESCAPER = 6;
    static final int PROP_UNDERLYING_STREAM = 30;
    static final int PROP_UNDERLYING_WRITER = 31;
    static final int PROP_USE_DOUBLE_QUOTES_IN_XML_DECL = 10;
    static final int PROP_VALIDATE_ATTR = 18;
    static final int PROP_VALIDATE_CONTENT = 17;
    static final int PROP_VALIDATE_NAMES = 19;
    static final int PROP_VALIDATE_STRUCTURE = 16;
    private static final int SPEC_PROC_COUNT = 6;
    private static final int SP_IX_ATTR_VALUE_ESCAPER_FACTORY = 2;
    private static final int SP_IX_AUTO_NS_PREFIX = 0;
    private static final int SP_IX_EMPTY_ELEMENT_HANDLER = 5;
    private static final int SP_IX_INVALID_CHAR_HANDLER = 4;
    private static final int SP_IX_PROBLEM_REPORTER = 3;
    private static final int SP_IX_TEXT_ESCAPER_FACTORY = 1;
    static final ThreadLocal<SoftReference<BufferRecycler>> mRecyclerRef;
    static final HashMap<String, Integer> sProperties;
    protected int mConfigFlags;
    BufferRecycler mCurrRecycler;
    final boolean mIsJ2MESubset;
    Object[] mSpecialProperties;

    static {
        HashMap<String, Integer> map = new HashMap<>(8);
        sProperties = map;
        map.put(XMLOutputFactory.IS_REPAIRING_NAMESPACES, DataUtil.Integer(1));
        map.put("javax.xml.stream.isNamespaceAware", DataUtil.Integer(4));
        map.put(XMLOutputFactory2.P_AUTOMATIC_EMPTY_ELEMENTS, DataUtil.Integer(2));
        map.put(XMLOutputFactory2.P_AUTO_CLOSE_OUTPUT, DataUtil.Integer(3));
        map.put(XMLOutputFactory2.P_AUTOMATIC_NS_PREFIX, DataUtil.Integer(5));
        map.put(XMLOutputFactory2.P_TEXT_ESCAPER, DataUtil.Integer(6));
        map.put(XMLOutputFactory2.P_ATTR_VALUE_ESCAPER, DataUtil.Integer(7));
        map.put("javax.xml.stream.reporter", DataUtil.Integer(8));
        map.put(WstxOutputProperties.P_USE_DOUBLE_QUOTES_IN_XML_DECL, DataUtil.Integer(10));
        map.put(WstxOutputProperties.P_OUTPUT_CDATA_AS_TEXT, DataUtil.Integer(11));
        map.put(WstxOutputProperties.P_COPY_DEFAULT_ATTRS, DataUtil.Integer(12));
        map.put(WstxOutputProperties.P_OUTPUT_ESCAPE_CR, DataUtil.Integer(13));
        map.put(WstxOutputProperties.P_ADD_SPACE_AFTER_EMPTY_ELEM, DataUtil.Integer(14));
        map.put(WstxOutputProperties.P_AUTOMATIC_END_ELEMENTS, DataUtil.Integer(15));
        map.put(WstxOutputProperties.P_OUTPUT_INVALID_CHAR_HANDLER, DataUtil.Integer(21));
        map.put(WstxOutputProperties.P_OUTPUT_EMPTY_ELEMENT_HANDLER, DataUtil.Integer(22));
        map.put(WstxOutputProperties.P_OUTPUT_VALIDATE_STRUCTURE, DataUtil.Integer(16));
        map.put(WstxOutputProperties.P_OUTPUT_VALIDATE_CONTENT, DataUtil.Integer(17));
        map.put(WstxOutputProperties.P_OUTPUT_VALIDATE_ATTR, DataUtil.Integer(18));
        map.put(WstxOutputProperties.P_OUTPUT_VALIDATE_NAMES, DataUtil.Integer(19));
        map.put(WstxOutputProperties.P_OUTPUT_FIX_CONTENT, DataUtil.Integer(20));
        map.put(WstxOutputProperties.P_OUTPUT_UNDERLYING_STREAM, DataUtil.Integer(30));
        map.put(WstxOutputProperties.P_OUTPUT_UNDERLYING_STREAM, DataUtil.Integer(30));
        mRecyclerRef = new ThreadLocal<>();
    }

    private WriterConfig(WriterConfig writerConfig, boolean z10, int i10, Object[] objArr) {
        super(writerConfig);
        this.mCurrRecycler = null;
        this.mIsJ2MESubset = z10;
        this.mConfigFlags = i10;
        this.mSpecialProperties = objArr;
        SoftReference<BufferRecycler> softReference = mRecyclerRef.get();
        if (softReference != null) {
            this.mCurrRecycler = softReference.get();
        }
    }

    public static WriterConfig createFullDefaults() {
        return new WriterConfig(null, false, 933, null);
    }

    public static WriterConfig createJ2MEDefaults() {
        return new WriterConfig(null, true, 933, null);
    }

    private BufferRecycler createRecycler() {
        BufferRecycler bufferRecycler = new BufferRecycler();
        mRecyclerRef.set(new SoftReference<>(bufferRecycler));
        return bufferRecycler;
    }

    private final Object getSpecialProperty(int i10) {
        Object[] objArr = this.mSpecialProperties;
        if (objArr == null) {
            return null;
        }
        return objArr[i10];
    }

    private final boolean hasConfigFlag(int i10) {
        return (this.mConfigFlags & i10) == i10;
    }

    private void setConfigFlag(int i10, boolean z10) {
        if (z10) {
            this.mConfigFlags = i10 | this.mConfigFlags;
        } else {
            this.mConfigFlags = (~i10) & this.mConfigFlags;
        }
    }

    private final void setSpecialProperty(int i10, Object obj) {
        if (this.mSpecialProperties == null) {
            this.mSpecialProperties = new Object[6];
        }
        this.mSpecialProperties[i10] = obj;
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

    public boolean automaticEmptyElementsEnabled() {
        return hasConfigFlag(4);
    }

    public boolean automaticEndElementsEnabled() {
        return hasConfigFlag(128);
    }

    public boolean automaticNamespacesEnabled() {
        return hasConfigFlag(2);
    }

    public void configureForRobustness() {
        doValidateAttributes(true);
        doValidateStructure(true);
        doValidateNames(true);
        doValidateContent(true);
        doFixContent(true);
    }

    public void configureForSpeed() {
        doValidateAttributes(false);
        doValidateContent(false);
        doValidateNames(false);
    }

    public void configureForXmlConformance() {
        doValidateAttributes(true);
        doValidateContent(true);
        doValidateStructure(true);
        doValidateNames(true);
    }

    public WriterConfig createNonShared() {
        Object[] objArr;
        Object[] objArr2 = this.mSpecialProperties;
        if (objArr2 != null) {
            int length = objArr2.length;
            objArr = new Object[length];
            System.arraycopy(objArr2, 0, objArr, 0, length);
        } else {
            objArr = null;
        }
        return new WriterConfig(this, this.mIsJ2MESubset, this.mConfigFlags, objArr);
    }

    public void doAddSpaceAfterEmptyElem(boolean z10) {
        setConfigFlag(64, z10);
    }

    public void doAutoCloseOutput(boolean z10) {
        setConfigFlag(8192, z10);
    }

    public void doCopyDefaultAttrs(boolean z10) {
        setConfigFlag(16, z10);
    }

    public void doEscapeCr(boolean z10) {
        setConfigFlag(32, z10);
    }

    public void doFixContent(boolean z10) {
        setConfigFlag(4096, z10);
    }

    public void doOutputCDataAsText(boolean z10) {
        setConfigFlag(8, z10);
    }

    public void doSupportNamespaces(boolean z10) {
        setConfigFlag(1, z10);
    }

    public void doUseDoubleQuotesInXmlDecl(boolean z10) {
        setConfigFlag(16384, z10);
    }

    public void doValidateAttributes(boolean z10) {
        setConfigFlag(2048, z10);
    }

    public void doValidateContent(boolean z10) {
        setConfigFlag(512, z10);
    }

    public void doValidateNames(boolean z10) {
        setConfigFlag(1024, z10);
    }

    public void doValidateStructure(boolean z10) {
        setConfigFlag(256, z10);
    }

    @Override // com.ctc.wstx.api.CommonConfig
    public /* bridge */ /* synthetic */ boolean doesSupportXml11() {
        return super.doesSupportXml11();
    }

    @Override // com.ctc.wstx.api.CommonConfig
    public /* bridge */ /* synthetic */ boolean doesSupportXmlId() {
        return super.doesSupportXmlId();
    }

    public void enableAutomaticEmptyElements(boolean z10) {
        setConfigFlag(4, z10);
    }

    public void enableAutomaticEndElements(boolean z10) {
        setConfigFlag(128, z10);
    }

    public void enableAutomaticNamespaces(boolean z10) {
        setConfigFlag(2, z10);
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

    public EscapingWriterFactory getAttrValueEscaperFactory() {
        return (EscapingWriterFactory) getSpecialProperty(2);
    }

    public String getAutomaticNsPrefix() {
        String str = (String) getSpecialProperty(0);
        return str == null ? DEFAULT_AUTOMATIC_NS_PREFIX : str;
    }

    public int getConfigFlags() {
        return this.mConfigFlags;
    }

    public EmptyElementHandler getEmptyElementHandler() {
        return (EmptyElementHandler) getSpecialProperty(5);
    }

    public InvalidCharHandler getInvalidCharHandler() {
        return (InvalidCharHandler) getSpecialProperty(4);
    }

    public XMLReporter getProblemReporter() {
        return (XMLReporter) getSpecialProperty(3);
    }

    @Override // com.ctc.wstx.api.CommonConfig
    public Object getProperty(int i10) {
        if (i10 == 30 || i10 == 31) {
            throw new IllegalStateException("Can not access per-stream-writer properties via factory");
        }
        switch (i10) {
            case 1:
                return automaticNamespacesEnabled() ? Boolean.TRUE : Boolean.FALSE;
            case 2:
                return automaticEmptyElementsEnabled() ? Boolean.TRUE : Boolean.FALSE;
            case 3:
                return willAutoCloseOutput() ? Boolean.TRUE : Boolean.FALSE;
            case 4:
                return willSupportNamespaces() ? Boolean.TRUE : Boolean.FALSE;
            case 5:
                return getAutomaticNsPrefix();
            case 6:
                return getTextEscaperFactory();
            case 7:
                return getAttrValueEscaperFactory();
            case 8:
                return getProblemReporter();
            default:
                switch (i10) {
                    case 10:
                        return willUseDoubleQuotesInXmlDecl() ? Boolean.TRUE : Boolean.FALSE;
                    case 11:
                        return willOutputCDataAsText() ? Boolean.TRUE : Boolean.FALSE;
                    case 12:
                        return willCopyDefaultAttrs() ? Boolean.TRUE : Boolean.FALSE;
                    case 13:
                        return willEscapeCr() ? Boolean.TRUE : Boolean.FALSE;
                    case 14:
                        return willAddSpaceAfterEmptyElem() ? Boolean.TRUE : Boolean.FALSE;
                    case 15:
                        return automaticEndElementsEnabled() ? Boolean.TRUE : Boolean.FALSE;
                    case 16:
                        return willValidateStructure() ? Boolean.TRUE : Boolean.FALSE;
                    case 17:
                        return willValidateContent() ? Boolean.TRUE : Boolean.FALSE;
                    case 18:
                        return willValidateAttributes() ? Boolean.TRUE : Boolean.FALSE;
                    case 19:
                        return willValidateNames() ? Boolean.TRUE : Boolean.FALSE;
                    case 20:
                        return willFixContent() ? Boolean.TRUE : Boolean.FALSE;
                    case 21:
                        return getInvalidCharHandler();
                    case 22:
                        return getEmptyElementHandler();
                    default:
                        throw new IllegalStateException(q.d(i10, "Internal error: no handler for property with internal id ", "."));
                }
        }
    }

    @Override // com.ctc.wstx.api.CommonConfig
    public /* bridge */ /* synthetic */ Object getProperty(String str) {
        return super.getProperty(str);
    }

    public EscapingWriterFactory getTextEscaperFactory() {
        return (EscapingWriterFactory) getSpecialProperty(1);
    }

    @Override // com.ctc.wstx.api.CommonConfig
    public /* bridge */ /* synthetic */ boolean isPropertySupported(String str) {
        return super.isPropertySupported(str);
    }

    @Override // com.ctc.wstx.api.CommonConfig
    public /* bridge */ /* synthetic */ boolean returnNullForDefaultNamespace() {
        return super.returnNullForDefaultNamespace();
    }

    public void setAttrValueEscaperFactory(EscapingWriterFactory escapingWriterFactory) {
        setSpecialProperty(2, escapingWriterFactory);
    }

    public void setAutomaticNsPrefix(String str) {
        setSpecialProperty(0, str);
    }

    public void setEmptyElementHandler(EmptyElementHandler emptyElementHandler) {
        setSpecialProperty(5, emptyElementHandler);
    }

    public void setInvalidCharHandler(InvalidCharHandler invalidCharHandler) {
        setSpecialProperty(4, invalidCharHandler);
    }

    public void setProblemReporter(XMLReporter xMLReporter) {
        setSpecialProperty(3, xMLReporter);
    }

    @Override // com.ctc.wstx.api.CommonConfig
    public boolean setProperty(String str, int i10, Object obj) {
        if (i10 == 30 || i10 == 31) {
            throw new IllegalStateException("Can not modify per-stream-writer properties via factory");
        }
        switch (i10) {
            case 1:
                enableAutomaticNamespaces(ArgUtil.convertToBoolean(str, obj));
                return true;
            case 2:
                enableAutomaticEmptyElements(ArgUtil.convertToBoolean(str, obj));
                return true;
            case 3:
                doAutoCloseOutput(ArgUtil.convertToBoolean(str, obj));
                return true;
            case 4:
                doSupportNamespaces(ArgUtil.convertToBoolean(str, obj));
                return true;
            case 5:
                setAutomaticNsPrefix(obj.toString());
                return true;
            case 6:
                setTextEscaperFactory((EscapingWriterFactory) obj);
                return true;
            case 7:
                setAttrValueEscaperFactory((EscapingWriterFactory) obj);
                return true;
            case 8:
                setProblemReporter((XMLReporter) obj);
                return true;
            default:
                switch (i10) {
                    case 10:
                        doUseDoubleQuotesInXmlDecl(ArgUtil.convertToBoolean(str, obj));
                        return true;
                    case 11:
                        doOutputCDataAsText(ArgUtil.convertToBoolean(str, obj));
                        return true;
                    case 12:
                        doCopyDefaultAttrs(ArgUtil.convertToBoolean(str, obj));
                        return true;
                    case 13:
                        doEscapeCr(ArgUtil.convertToBoolean(str, obj));
                        return true;
                    case 14:
                        doAddSpaceAfterEmptyElem(ArgUtil.convertToBoolean(str, obj));
                        return true;
                    case 15:
                        enableAutomaticEndElements(ArgUtil.convertToBoolean(str, obj));
                        return true;
                    case 16:
                        doValidateStructure(ArgUtil.convertToBoolean(str, obj));
                        return true;
                    case 17:
                        doValidateContent(ArgUtil.convertToBoolean(str, obj));
                        return true;
                    case 18:
                        doValidateAttributes(ArgUtil.convertToBoolean(str, obj));
                        return true;
                    case 19:
                        doValidateNames(ArgUtil.convertToBoolean(str, obj));
                        return true;
                    case 20:
                        doFixContent(ArgUtil.convertToBoolean(str, obj));
                        return true;
                    case 21:
                        setInvalidCharHandler((InvalidCharHandler) obj);
                        return true;
                    case 22:
                        setEmptyElementHandler((EmptyElementHandler) obj);
                        return true;
                    default:
                        throw new IllegalStateException(q.d(i10, "Internal error: no handler for property with internal id ", "."));
                }
        }
    }

    @Override // com.ctc.wstx.api.CommonConfig
    public /* bridge */ /* synthetic */ boolean setProperty(String str, Object obj) {
        return super.setProperty(str, obj);
    }

    public void setTextEscaperFactory(EscapingWriterFactory escapingWriterFactory) {
        setSpecialProperty(1, escapingWriterFactory);
    }

    public boolean willAddSpaceAfterEmptyElem() {
        return hasConfigFlag(64);
    }

    public boolean willAutoCloseOutput() {
        return hasConfigFlag(8192);
    }

    public boolean willCopyDefaultAttrs() {
        return hasConfigFlag(16);
    }

    public boolean willEscapeCr() {
        return hasConfigFlag(32);
    }

    public boolean willFixContent() {
        return hasConfigFlag(4096);
    }

    public boolean willOutputCDataAsText() {
        return hasConfigFlag(8);
    }

    public boolean willSupportNamespaces() {
        return hasConfigFlag(1);
    }

    public boolean willUseDoubleQuotesInXmlDecl() {
        return hasConfigFlag(16384);
    }

    public boolean willValidateAttributes() {
        return hasConfigFlag(2048);
    }

    public boolean willValidateContent() {
        return hasConfigFlag(512);
    }

    public boolean willValidateNames() {
        return hasConfigFlag(1024);
    }

    public boolean willValidateStructure() {
        return hasConfigFlag(256);
    }
}
