package com.ctc.wstx.dtd;

import com.ctc.wstx.cfg.ErrorConsts;
import com.ctc.wstx.ent.EntityDecl;
import com.ctc.wstx.util.DataUtil;
import com.ctc.wstx.util.ElementId;
import com.ctc.wstx.util.ElementIdMap;
import com.ctc.wstx.util.PrefixedName;
import com.ctc.wstx.util.StringUtil;
import java.util.BitSet;
import java.util.HashMap;
import java.util.Map;
import javax.xml.stream.XMLStreamException;
import org.codehaus.stax2.validation.ValidationContext;

/* JADX INFO: loaded from: classes.dex */
public class DTDValidator extends DTDValidatorBase {
    protected boolean mCurrHasAnyFixed;
    protected BitSet mCurrSpecialAttrs;
    protected ElementIdMap mIdMap;
    protected boolean mReportDuplicateErrors;
    protected BitSet mTmpSpecialAttrs;
    protected StructValidator[] mValidators;

    public DTDValidator(DTDSubset dTDSubset, ValidationContext validationContext, boolean z10, Map<PrefixedName, DTDElement> map, Map<String, EntityDecl> map2) {
        super(dTDSubset, validationContext, z10, map, map2);
        this.mReportDuplicateErrors = false;
        this.mIdMap = null;
        this.mCurrSpecialAttrs = null;
        this.mCurrHasAnyFixed = false;
        this.mValidators = new StructValidator[16];
    }

    public void checkIdRefs() throws XMLStreamException {
        ElementId firstUndefined;
        ElementIdMap elementIdMap = this.mIdMap;
        if (elementIdMap == null || (firstUndefined = elementIdMap.getFirstUndefined()) == null) {
            return;
        }
        reportValidationProblem("Undefined id '" + firstUndefined.getId() + "': referenced from element <" + firstUndefined.getElemName() + ">, attribute '" + firstUndefined.getAttrName() + "'", firstUndefined.getLocation());
    }

    @Override // com.ctc.wstx.dtd.DTDValidatorBase
    public ElementIdMap getIdMap() {
        if (this.mIdMap == null) {
            this.mIdMap = new ElementIdMap();
        }
        return this.mIdMap;
    }

    @Override // com.ctc.wstx.dtd.DTDValidatorBase
    public final boolean reallyValidating() {
        return true;
    }

    @Override // com.ctc.wstx.dtd.DTDValidatorBase, org.codehaus.stax2.validation.XMLValidator
    public String validateAttribute(String str, String str2, String str3, String str4) throws XMLStreamException {
        int specialIndex;
        DTDAttribute dTDAttribute = this.mCurrAttrDefs.get(this.mTmpKey.reset(str3, str));
        if (dTDAttribute == null) {
            DTDElement dTDElement = this.mCurrElem;
            if (dTDElement != null) {
                reportValidationProblem(ErrorConsts.ERR_VLD_UNKNOWN_ATTR, dTDElement.toString(), this.mTmpKey.toString());
            }
            return str4;
        }
        int i10 = this.mAttrCount;
        this.mAttrCount = i10 + 1;
        DTDAttribute[] dTDAttributeArr = this.mAttrSpecs;
        if (i10 >= dTDAttributeArr.length) {
            this.mAttrSpecs = (DTDAttribute[]) DataUtil.growArrayBy50Pct(dTDAttributeArr);
        }
        this.mAttrSpecs[i10] = dTDAttribute;
        if (this.mCurrSpecialAttrs != null && (specialIndex = dTDAttribute.getSpecialIndex()) >= 0) {
            this.mCurrSpecialAttrs.set(specialIndex);
        }
        String strValidate = dTDAttribute.validate(this, str4, this.mNormAttrs);
        if (this.mCurrHasAnyFixed && dTDAttribute.isFixed()) {
            if (strValidate != null) {
                str4 = strValidate;
            }
            String defaultValue = dTDAttribute.getDefaultValue(this.mContext, this);
            if (!str4.equals(defaultValue)) {
                reportValidationProblem("Value of attribute \"" + dTDAttribute + "\" (element <" + this.mCurrElem + ">) not \"" + defaultValue + "\" as expected, but \"" + str4 + "\"");
            }
        }
        return strValidate;
    }

    @Override // com.ctc.wstx.dtd.DTDValidatorBase, org.codehaus.stax2.validation.XMLValidator
    public String validateAttribute(String str, String str2, String str3, char[] cArr, int i10, int i11) throws XMLStreamException {
        int specialIndex;
        DTDAttribute dTDAttribute = this.mCurrAttrDefs.get(this.mTmpKey.reset(str3, str));
        if (dTDAttribute == null) {
            DTDElement dTDElement = this.mCurrElem;
            if (dTDElement != null) {
                reportValidationProblem(ErrorConsts.ERR_VLD_UNKNOWN_ATTR, dTDElement.toString(), this.mTmpKey.toString());
            }
            return new String(cArr, i10, i11 - i10);
        }
        int i12 = this.mAttrCount;
        this.mAttrCount = i12 + 1;
        DTDAttribute[] dTDAttributeArr = this.mAttrSpecs;
        if (i12 >= dTDAttributeArr.length) {
            this.mAttrSpecs = (DTDAttribute[]) DataUtil.growArrayBy50Pct(dTDAttributeArr);
        }
        this.mAttrSpecs[i12] = dTDAttribute;
        if (this.mCurrSpecialAttrs != null && (specialIndex = dTDAttribute.getSpecialIndex()) >= 0) {
            this.mCurrSpecialAttrs.set(specialIndex);
        }
        String strValidate = dTDAttribute.validate(this, cArr, i10, i11, this.mNormAttrs);
        if (this.mCurrHasAnyFixed && dTDAttribute.isFixed()) {
            String defaultValue = dTDAttribute.getDefaultValue(this.mContext, this);
            if (!(strValidate == null ? StringUtil.matches(defaultValue, cArr, i10, i11 - i10) : defaultValue.equals(strValidate))) {
                reportValidationProblem("Value of #FIXED attribute \"" + dTDAttribute + "\" (element <" + this.mCurrElem + ">) not \"" + defaultValue + "\" as expected, but \"" + (strValidate == null ? new String(cArr, i10, i11 - i10) : strValidate) + "\"");
            }
        }
        return strValidate;
    }

    @Override // com.ctc.wstx.dtd.DTDValidatorBase, org.codehaus.stax2.validation.XMLValidator
    public int validateElementAndAttributes() throws XMLStreamException {
        DTDElement dTDElement = this.mCurrElem;
        if (dTDElement == null) {
            return 4;
        }
        BitSet bitSet = this.mCurrSpecialAttrs;
        if (bitSet != null) {
            int specialCount = dTDElement.getSpecialCount();
            for (int iNextClearBit = bitSet.nextClearBit(0); iNextClearBit < specialCount; iNextClearBit = bitSet.nextClearBit(iNextClearBit + 1)) {
                DTDAttribute dTDAttribute = dTDElement.getSpecialAttrs().get(iNextClearBit);
                if (dTDAttribute.isRequired()) {
                    reportValidationProblem("Required attribute \"{0}\" missing from element <{1}>", dTDAttribute, dTDElement);
                } else {
                    doAddDefaultValue(dTDAttribute);
                }
            }
        }
        return dTDElement.getAllowedContent();
    }

    @Override // com.ctc.wstx.dtd.DTDValidatorBase, org.codehaus.stax2.validation.XMLValidator
    public int validateElementEnd(String str, String str2, String str3) throws XMLStreamException {
        String strFullyValid;
        int i10 = this.mElemCount;
        int i11 = i10 - 1;
        if (i11 < 0) {
            return 1;
        }
        this.mElemCount = i11;
        DTDElement[] dTDElementArr = this.mElems;
        DTDElement dTDElement = dTDElementArr[i11];
        dTDElementArr[i11] = null;
        StructValidator[] structValidatorArr = this.mValidators;
        StructValidator structValidator = structValidatorArr[i11];
        structValidatorArr[i11] = null;
        if (structValidator != null && (strFullyValid = structValidator.fullyValid()) != null) {
            reportValidationProblem("Validation error, element </" + dTDElement + ">: " + strFullyValid);
        }
        if (i11 < 1) {
            return 1;
        }
        DTDElement dTDElement2 = this.mElems[i10 - 2];
        if (dTDElement2 == null) {
            return 4;
        }
        return dTDElement2.getAllowedContent();
    }

    @Override // com.ctc.wstx.dtd.DTDValidatorBase, org.codehaus.stax2.validation.XMLValidator
    public void validateElementStart(String str, String str2, String str3) throws XMLStreamException {
        String strTryToValidate;
        this.mTmpKey.reset(str3, str);
        DTDElement dTDElement = this.mElemSpecs.get(this.mTmpKey);
        int i10 = this.mElemCount;
        this.mElemCount = i10 + 1;
        DTDElement[] dTDElementArr = this.mElems;
        if (i10 >= dTDElementArr.length) {
            this.mElems = (DTDElement[]) DataUtil.growArrayBy50Pct(dTDElementArr);
            this.mValidators = (StructValidator[]) DataUtil.growArrayBy50Pct(this.mValidators);
        }
        DTDElement[] dTDElementArr2 = this.mElems;
        this.mCurrElem = dTDElement;
        dTDElementArr2[i10] = dTDElement;
        if (dTDElement == null || !dTDElement.isDefined()) {
            reportValidationProblem(ErrorConsts.ERR_VLD_UNKNOWN_ELEM, this.mTmpKey.toString());
        }
        StructValidator structValidator = i10 > 0 ? this.mValidators[i10 - 1] : null;
        if (structValidator != null && dTDElement != null && (strTryToValidate = structValidator.tryToValidate(dTDElement.getName())) != null) {
            int iIndexOf = strTryToValidate.indexOf("$END");
            String string = this.mElems[i10 - 1].toString();
            if (iIndexOf >= 0) {
                strTryToValidate = strTryToValidate.substring(0, iIndexOf) + "</" + string + ">" + strTryToValidate.substring(iIndexOf + 4);
            }
            reportValidationProblem("Validation error, encountered element <" + dTDElement.getName() + "> as a child of <" + string + ">: " + strTryToValidate);
        }
        this.mAttrCount = 0;
        this.mIdAttrIndex = -2;
        if (dTDElement == null) {
            this.mValidators[i10] = null;
            this.mCurrAttrDefs = DTDValidatorBase.NO_ATTRS;
            this.mCurrHasAnyFixed = false;
            this.mCurrSpecialAttrs = null;
            return;
        }
        this.mValidators[i10] = dTDElement.getValidator();
        HashMap<PrefixedName, DTDAttribute> attributes = dTDElement.getAttributes();
        this.mCurrAttrDefs = attributes;
        if (attributes == null) {
            this.mCurrAttrDefs = DTDValidatorBase.NO_ATTRS;
        }
        this.mCurrHasAnyFixed = dTDElement.hasFixedAttrs();
        int specialCount = dTDElement.getSpecialCount();
        if (specialCount == 0) {
            this.mCurrSpecialAttrs = null;
            return;
        }
        BitSet bitSet = this.mTmpSpecialAttrs;
        if (bitSet == null) {
            bitSet = new BitSet(specialCount);
            this.mTmpSpecialAttrs = bitSet;
        } else {
            bitSet.clear();
        }
        this.mCurrSpecialAttrs = bitSet;
    }

    @Override // com.ctc.wstx.dtd.DTDValidatorBase, org.codehaus.stax2.validation.XMLValidator
    public void validationCompleted(boolean z10) throws XMLStreamException {
        checkIdRefs();
    }
}
