package com.ctc.wstx.dtd;

import androidx.appcompat.app.r;
import com.ctc.wstx.sr.InputProblemReporter;
import com.ctc.wstx.util.PrefixedName;
import com.ctc.wstx.util.WordResolver;
import javax.xml.stream.XMLStreamException;

/* JADX INFO: loaded from: classes.dex */
public final class DTDEnumAttr extends DTDAttribute {
    final WordResolver mEnumValues;

    public DTDEnumAttr(PrefixedName prefixedName, DefaultAttrValue defaultAttrValue, int i10, boolean z10, boolean z11, WordResolver wordResolver) {
        super(prefixedName, defaultAttrValue, i10, z10, z11);
        this.mEnumValues = wordResolver;
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public DTDAttribute cloneWith(int i10) {
        return new DTDEnumAttr(this.mName, this.mDefValue, i10, this.mCfgNsAware, this.mCfgXml11, this.mEnumValues);
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public int getValueType() {
        return 1;
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public String validate(DTDValidatorBase dTDValidatorBase, char[] cArr, int i10, int i11, boolean z10) throws XMLStreamException {
        String strValidateEnumValue = validateEnumValue(cArr, i10, i11, z10, this.mEnumValues);
        if (strValidateEnumValue != null) {
            return strValidateEnumValue;
        }
        StringBuilder sbB = r.b("Invalid enumerated value '", new String(cArr, i10, i11 - i10), "': has to be one of (");
        sbB.append(this.mEnumValues);
        sbB.append(")");
        return reportValidationProblem(dTDValidatorBase, sbB.toString());
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public void validateDefault(InputProblemReporter inputProblemReporter, boolean z10) throws XMLStreamException {
        String strValidateDefaultNmToken = validateDefaultNmToken(inputProblemReporter, z10);
        String strFind = this.mEnumValues.find(strValidateDefaultNmToken);
        if (strFind != null) {
            if (z10) {
                this.mDefValue.setValue(strFind);
            }
        } else {
            StringBuilder sbB = r.b("Invalid default value '", strValidateDefaultNmToken, "': has to be one of (");
            sbB.append(this.mEnumValues);
            sbB.append(")");
            reportValidationProblem(inputProblemReporter, sbB.toString());
        }
    }
}
