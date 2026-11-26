package com.ctc.wstx.dtd;

import com.ctc.wstx.ent.EntityDecl;
import com.ctc.wstx.io.WstxInputData;
import com.ctc.wstx.sr.InputProblemReporter;
import com.ctc.wstx.util.PrefixedName;
import javax.xml.stream.XMLStreamException;

/* JADX INFO: loaded from: classes.dex */
public final class DTDEntityAttr extends DTDAttribute {
    public DTDEntityAttr(PrefixedName prefixedName, DefaultAttrValue defaultAttrValue, int i10, boolean z10, boolean z11) {
        super(prefixedName, defaultAttrValue, i10, z10, z11);
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public DTDAttribute cloneWith(int i10) {
        return new DTDEntityAttr(this.mName, this.mDefValue, i10, this.mCfgNsAware, this.mCfgXml11);
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public int getValueType() {
        return 5;
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public String validate(DTDValidatorBase dTDValidatorBase, char[] cArr, int i10, int i11, boolean z10) throws XMLStreamException {
        while (i10 < i11 && WstxInputData.isSpaceChar(cArr[i10])) {
            i10++;
        }
        if (i10 >= i11) {
            return reportValidationProblem(dTDValidatorBase, "Empty ENTITY value");
        }
        do {
            i11--;
            if (i11 <= i10) {
                break;
            }
        } while (WstxInputData.isSpaceChar(cArr[i11]));
        char c10 = cArr[i10];
        if (!WstxInputData.isNameStartChar(c10, this.mCfgNsAware, this.mCfgXml11) && c10 != ':') {
            return reportInvalidChar(dTDValidatorBase, c10, "not valid as the first ID character");
        }
        for (int i12 = i10 + 1; i12 <= i11; i12++) {
            char c11 = cArr[i12];
            if (!WstxInputData.isNameChar(c11, this.mCfgNsAware, this.mCfgXml11)) {
                return reportInvalidChar(dTDValidatorBase, c11, "not valid as an ID character");
            }
        }
        EntityDecl entityDeclFindEntityDecl = findEntityDecl(dTDValidatorBase, cArr, i10, (i11 - i10) + 1);
        if (z10) {
            return entityDeclFindEntityDecl.getName();
        }
        return null;
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public void validateDefault(InputProblemReporter inputProblemReporter, boolean z10) throws XMLStreamException {
        String strValidateDefaultName = validateDefaultName(inputProblemReporter, z10);
        if (z10) {
            this.mDefValue.setValue(strValidateDefaultName);
        }
        checkEntity(inputProblemReporter, strValidateDefaultName, ((MinimalDTDReader) inputProblemReporter).findEntity(strValidateDefaultName));
    }
}
