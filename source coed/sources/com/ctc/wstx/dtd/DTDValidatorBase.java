package com.ctc.wstx.dtd;

import com.ctc.wstx.ent.EntityDecl;
import com.ctc.wstx.sr.InputElementStack;
import com.ctc.wstx.sr.NsDefaultProvider;
import com.ctc.wstx.util.DataUtil;
import com.ctc.wstx.util.ElementIdMap;
import com.ctc.wstx.util.ExceptionUtil;
import com.ctc.wstx.util.PrefixedName;
import java.text.MessageFormat;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;
import javax.xml.stream.Location;
import javax.xml.stream.XMLStreamException;
import org.codehaus.stax2.validation.ValidationContext;
import org.codehaus.stax2.validation.XMLValidationProblem;
import org.codehaus.stax2.validation.XMLValidationSchema;
import org.codehaus.stax2.validation.XMLValidator;

/* JADX INFO: loaded from: classes.dex */
public abstract class DTDValidatorBase extends XMLValidator implements NsDefaultProvider {
    static final int DEFAULT_STACK_SIZE = 16;
    static final int EXP_MAX_ATTRS = 16;
    final ValidationContext mContext;
    final Map<PrefixedName, DTDElement> mElemSpecs;
    protected DTDElement[] mElems;
    final Map<String, EntityDecl> mGeneralEntities;
    final boolean mHasNsDefaults;
    protected boolean mNormAttrs;
    final DTDSubset mSchema;
    protected static final HashMap<PrefixedName, DTDAttribute> NO_ATTRS = new HashMap<>();
    protected static final HashMap<String, EntityDecl> EMPTY_MAP = new HashMap<>();
    protected DTDElement mCurrElem = null;
    protected int mElemCount = 0;
    protected HashMap<PrefixedName, DTDAttribute> mCurrAttrDefs = null;
    protected DTDAttribute[] mAttrSpecs = new DTDAttribute[16];
    protected int mAttrCount = 0;
    protected int mIdAttrIndex = -1;
    protected final transient PrefixedName mTmpKey = new PrefixedName(null, null);
    char[] mTmpAttrValueBuffer = null;

    public DTDValidatorBase(DTDSubset dTDSubset, ValidationContext validationContext, boolean z10, Map<PrefixedName, DTDElement> map, Map<String, EntityDecl> map2) {
        this.mElems = null;
        this.mSchema = dTDSubset;
        this.mContext = validationContext;
        this.mHasNsDefaults = z10;
        if (map == null || map.size() == 0) {
            this.mElemSpecs = Collections.EMPTY_MAP;
        } else {
            this.mElemSpecs = map;
        }
        this.mGeneralEntities = map2;
        this.mNormAttrs = true;
        this.mElems = new DTDElement[16];
    }

    @Override // com.ctc.wstx.sr.NsDefaultProvider
    public void checkNsDefaults(InputElementStack inputElementStack) throws XMLStreamException {
        HashMap<String, DTDAttribute> nsDefaults = this.mCurrElem.getNsDefaults();
        if (nsDefaults != null) {
            for (Map.Entry<String, DTDAttribute> entry : nsDefaults.entrySet()) {
                String key = entry.getKey();
                if (!inputElementStack.isPrefixLocallyDeclared(key)) {
                    inputElementStack.addNsBinding(key, entry.getValue().getDefaultValue(this.mContext, this));
                }
            }
        }
    }

    public void doAddDefaultValue(DTDAttribute dTDAttribute) throws XMLStreamException {
        String defaultValue = dTDAttribute.getDefaultValue(this.mContext, this);
        if (defaultValue == null) {
            ExceptionUtil.throwInternal("null default attribute value");
        }
        PrefixedName name = dTDAttribute.getName();
        String prefix = name.getPrefix();
        String str = "";
        if (prefix != null && prefix.length() > 0) {
            String namespaceURI = this.mContext.getNamespaceURI(prefix);
            if (namespaceURI == null || namespaceURI.length() == 0) {
                reportValidationProblem("Unbound namespace prefix \"{0}\" for default attribute \"{1}\"", prefix, dTDAttribute);
            } else {
                str = namespaceURI;
            }
        }
        int iAddDefaultAttribute = this.mContext.addDefaultAttribute(name.getLocalName(), str, prefix, defaultValue);
        if (iAddDefaultAttribute < 0) {
            return;
        }
        while (true) {
            DTDAttribute[] dTDAttributeArr = this.mAttrSpecs;
            if (iAddDefaultAttribute < dTDAttributeArr.length) {
                break;
            } else {
                this.mAttrSpecs = (DTDAttribute[]) DataUtil.growArrayBy50Pct(dTDAttributeArr);
            }
        }
        while (true) {
            int i10 = this.mAttrCount;
            if (i10 >= iAddDefaultAttribute) {
                this.mAttrSpecs[iAddDefaultAttribute] = dTDAttribute;
                this.mAttrCount = iAddDefaultAttribute + 1;
                return;
            } else {
                DTDAttribute[] dTDAttributeArr2 = this.mAttrSpecs;
                this.mAttrCount = i10 + 1;
                dTDAttributeArr2[i10] = null;
            }
        }
    }

    public void doReportValidationProblem(String str, Location location) throws XMLStreamException {
        if (location == null) {
            location = getLocation();
        }
        XMLValidationProblem xMLValidationProblem = new XMLValidationProblem(location, str, 2);
        xMLValidationProblem.setReporter(this);
        this.mContext.reportProblem(xMLValidationProblem);
    }

    @Override // org.codehaus.stax2.validation.XMLValidator
    public String getAttributeType(int i10) {
        DTDAttribute dTDAttribute = this.mAttrSpecs[i10];
        return dTDAttribute == null ? "CDATA" : dTDAttribute.getValueTypeString();
    }

    public PrefixedName getElemName() {
        return this.mElems[this.mElemCount - 1].getName();
    }

    public Map<String, EntityDecl> getEntityMap() {
        return this.mGeneralEntities;
    }

    @Override // org.codehaus.stax2.validation.XMLValidator
    public int getIdAttrIndex() {
        int i10;
        DTDAttribute idAttribute;
        int i11 = this.mIdAttrIndex;
        if (i11 != -2) {
            return i11;
        }
        DTDElement dTDElement = this.mCurrElem;
        if (dTDElement == null || (idAttribute = dTDElement.getIdAttribute()) == null) {
            i10 = -1;
        } else {
            DTDAttribute[] dTDAttributeArr = this.mAttrSpecs;
            int length = dTDAttributeArr.length;
            i10 = 0;
            while (true) {
                if (i10 >= length) {
                    break;
                }
                if (dTDAttributeArr[i10] != idAttribute) {
                    i10++;
                }
            }
            i10 = -1;
        }
        this.mIdAttrIndex = i10;
        return i10;
    }

    public abstract ElementIdMap getIdMap();

    public Location getLocation() {
        return this.mContext.getValidationLocation();
    }

    @Override // org.codehaus.stax2.validation.XMLValidator
    public int getNotationAttrIndex() {
        int i10 = this.mAttrCount;
        for (int i11 = 0; i11 < i10; i11++) {
            if (this.mAttrSpecs[i11].typeIsNotation()) {
                return i11;
            }
        }
        return -1;
    }

    @Override // org.codehaus.stax2.validation.XMLValidator
    public final XMLValidationSchema getSchema() {
        return this.mSchema;
    }

    public char[] getTempAttrValueBuffer(int i10) {
        char[] cArr = this.mTmpAttrValueBuffer;
        if (cArr == null || cArr.length < i10) {
            if (i10 < 100) {
                i10 = 100;
            }
            this.mTmpAttrValueBuffer = new char[i10];
        }
        return this.mTmpAttrValueBuffer;
    }

    public boolean hasNsDefaults() {
        return this.mHasNsDefaults;
    }

    @Override // com.ctc.wstx.sr.NsDefaultProvider
    public boolean mayHaveNsDefaults(String str, String str2) {
        this.mTmpKey.reset(str, str2);
        DTDElement dTDElement = this.mElemSpecs.get(this.mTmpKey);
        this.mCurrElem = dTDElement;
        return dTDElement != null && dTDElement.hasNsDefaults();
    }

    public abstract boolean reallyValidating();

    public void reportValidationProblem(String str) throws XMLStreamException {
        doReportValidationProblem(str, null);
    }

    public void reportValidationProblem(String str, Object obj) throws XMLStreamException {
        doReportValidationProblem(MessageFormat.format(str, obj), null);
    }

    public void reportValidationProblem(String str, Object obj, Object obj2) throws XMLStreamException {
        doReportValidationProblem(MessageFormat.format(str, obj, obj2), null);
    }

    public void reportValidationProblem(String str, Location location) throws XMLStreamException {
        doReportValidationProblem(str, location);
    }

    public void setAttrValueNormalization(boolean z10) {
        this.mNormAttrs = z10;
    }

    @Override // org.codehaus.stax2.validation.XMLValidator
    public abstract String validateAttribute(String str, String str2, String str3, String str4) throws XMLStreamException;

    @Override // org.codehaus.stax2.validation.XMLValidator
    public abstract String validateAttribute(String str, String str2, String str3, char[] cArr, int i10, int i11) throws XMLStreamException;

    @Override // org.codehaus.stax2.validation.XMLValidator
    public abstract int validateElementAndAttributes() throws XMLStreamException;

    @Override // org.codehaus.stax2.validation.XMLValidator
    public abstract int validateElementEnd(String str, String str2, String str3) throws XMLStreamException;

    @Override // org.codehaus.stax2.validation.XMLValidator
    public abstract void validateElementStart(String str, String str2, String str3) throws XMLStreamException;

    @Override // org.codehaus.stax2.validation.XMLValidator
    public void validateText(String str, boolean z10) throws XMLStreamException {
    }

    @Override // org.codehaus.stax2.validation.XMLValidator
    public void validateText(char[] cArr, int i10, int i11, boolean z10) throws XMLStreamException {
    }

    @Override // org.codehaus.stax2.validation.XMLValidator
    public abstract void validationCompleted(boolean z10) throws XMLStreamException;
}
