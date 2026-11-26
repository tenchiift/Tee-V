package com.ctc.wstx.dtd;

import com.ctc.wstx.io.WstxInputData;
import com.ctc.wstx.sr.InputProblemReporter;
import com.ctc.wstx.util.PrefixedName;
import javax.xml.stream.XMLStreamException;

/* JADX INFO: loaded from: classes.dex */
public final class DTDNmTokenAttr extends DTDAttribute {
    public DTDNmTokenAttr(PrefixedName prefixedName, DefaultAttrValue defaultAttrValue, int i10, boolean z10, boolean z11) {
        super(prefixedName, defaultAttrValue, i10, z10, z11);
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public DTDAttribute cloneWith(int i10) {
        return new DTDNmTokenAttr(this.mName, this.mDefValue, i10, this.mCfgNsAware, this.mCfgXml11);
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public int getValueType() {
        return 8;
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public String validate(DTDValidatorBase dTDValidatorBase, char[] cArr, int i10, int i11, boolean z10) throws XMLStreamException {
        int i12;
        int i13 = i11 - i10;
        while (i10 < i11 && WstxInputData.isSpaceChar(cArr[i10])) {
            i10++;
        }
        if (i10 >= i11) {
            return reportValidationProblem(dTDValidatorBase, "Empty NMTOKEN value");
        }
        do {
            i11--;
            if (i11 <= i10) {
                break;
            }
        } while (WstxInputData.isSpaceChar(cArr[i11]));
        for (int i14 = i10; i14 <= i11; i14++) {
            char c10 = cArr[i14];
            if (!WstxInputData.isNameChar(c10, this.mCfgNsAware, this.mCfgXml11)) {
                return reportInvalidChar(dTDValidatorBase, c10, "not valid NMTOKEN character");
            }
        }
        if (!z10 || (i12 = (i11 - i10) + 1) == i13) {
            return null;
        }
        return new String(cArr, i10, i12);
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public void validateDefault(InputProblemReporter inputProblemReporter, boolean z10) throws XMLStreamException {
        String strValidateDefaultNmToken = validateDefaultNmToken(inputProblemReporter, z10);
        if (z10) {
            this.mDefValue.setValue(strValidateDefaultNmToken);
        }
    }
}
