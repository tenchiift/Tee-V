package com.ctc.wstx.dtd;

import com.ctc.wstx.io.WstxInputData;
import com.ctc.wstx.sr.InputProblemReporter;
import com.ctc.wstx.util.ElementId;
import com.ctc.wstx.util.ElementIdMap;
import com.ctc.wstx.util.PrefixedName;
import javax.xml.stream.Location;
import javax.xml.stream.XMLStreamException;

/* JADX INFO: loaded from: classes.dex */
public final class DTDIdRefsAttr extends DTDAttribute {
    public DTDIdRefsAttr(PrefixedName prefixedName, DefaultAttrValue defaultAttrValue, int i10, boolean z10, boolean z11) {
        super(prefixedName, defaultAttrValue, i10, z10, z11);
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public DTDAttribute cloneWith(int i10) {
        return new DTDIdRefsAttr(this.mName, this.mDefValue, i10, this.mCfgNsAware, this.mCfgXml11);
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public int getValueType() {
        return 4;
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public String validate(DTDValidatorBase dTDValidatorBase, char[] cArr, int i10, int i11, boolean z10) throws XMLStreamException {
        int i12 = i11;
        int i13 = i10;
        while (i13 < i12 && WstxInputData.isSpaceChar(cArr[i13])) {
            i13++;
        }
        if (i13 >= i12) {
            return reportValidationProblem(dTDValidatorBase, "Empty IDREFS value");
        }
        do {
            i12--;
            if (i12 <= i13) {
                break;
            }
        } while (WstxInputData.isSpaceChar(cArr[i12]));
        ElementIdMap idMap = dTDValidatorBase.getIdMap();
        Location location = dTDValidatorBase.getLocation();
        int i14 = i13;
        StringBuilder sb2 = null;
        String id2 = null;
        while (i14 <= i12) {
            char c10 = cArr[i14];
            if (!WstxInputData.isNameStartChar(c10, this.mCfgNsAware, this.mCfgXml11)) {
                return reportInvalidChar(dTDValidatorBase, c10, "not valid as the first IDREFS character");
            }
            int i15 = c10;
            int i16 = i14 + 1;
            while (i16 <= i12) {
                char c11 = cArr[i16];
                if (WstxInputData.isSpaceChar(c11)) {
                    break;
                }
                if (!WstxInputData.isNameChar(c11, this.mCfgNsAware, this.mCfgXml11)) {
                    return reportInvalidChar(dTDValidatorBase, c11, "not valid as an IDREFS character");
                }
                i15 = (i15 * 31) + c11;
                i16++;
            }
            ElementId elementIdAddReferenced = idMap.addReferenced(cArr, i14, i16 - i14, i15, location, dTDValidatorBase.getElemName(), this.mName);
            int i17 = i16 + 1;
            if (z10) {
                if (id2 == null) {
                    id2 = elementIdAddReferenced.getId();
                } else {
                    if (sb2 == null) {
                        sb2 = new StringBuilder(id2);
                    }
                    id2 = elementIdAddReferenced.getId();
                    sb2.append(' ');
                    sb2.append(id2);
                }
            }
            i14 = i17;
            while (i14 <= i12 && WstxInputData.isSpaceChar(cArr[i14])) {
                i14++;
            }
        }
        if (z10) {
            return sb2 != null ? sb2.toString() : id2;
        }
        return null;
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public void validateDefault(InputProblemReporter inputProblemReporter, boolean z10) throws XMLStreamException {
        String strValidateDefaultNames = validateDefaultNames(inputProblemReporter, z10);
        if (z10) {
            this.mDefValue.setValue(strValidateDefaultNames);
        }
    }
}
