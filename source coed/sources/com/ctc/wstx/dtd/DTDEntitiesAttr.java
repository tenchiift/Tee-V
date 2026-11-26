package com.ctc.wstx.dtd;

import com.ctc.wstx.ent.EntityDecl;
import com.ctc.wstx.io.WstxInputData;
import com.ctc.wstx.sr.InputProblemReporter;
import com.ctc.wstx.util.PrefixedName;
import java.util.StringTokenizer;
import javax.xml.stream.XMLStreamException;

/* JADX INFO: loaded from: classes.dex */
public final class DTDEntitiesAttr extends DTDAttribute {
    public DTDEntitiesAttr(PrefixedName prefixedName, DefaultAttrValue defaultAttrValue, int i10, boolean z10, boolean z11) {
        super(prefixedName, defaultAttrValue, i10, z10, z11);
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public DTDAttribute cloneWith(int i10) {
        return new DTDEntitiesAttr(this.mName, this.mDefValue, i10, this.mCfgNsAware, this.mCfgXml11);
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public int getValueType() {
        return 6;
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public String validate(DTDValidatorBase dTDValidatorBase, char[] cArr, int i10, int i11, boolean z10) throws XMLStreamException {
        while (i10 < i11 && WstxInputData.isSpaceChar(cArr[i10])) {
            i10++;
        }
        if (i10 >= i11) {
            return reportValidationProblem(dTDValidatorBase, "Empty ENTITIES value");
        }
        do {
            i11--;
            if (i11 <= i10) {
                break;
            }
        } while (WstxInputData.isSpaceChar(cArr[i11]));
        StringBuilder sb2 = null;
        String name = null;
        while (i10 <= i11) {
            char c10 = cArr[i10];
            if (!WstxInputData.isNameStartChar(c10, this.mCfgNsAware, this.mCfgXml11)) {
                return reportInvalidChar(dTDValidatorBase, c10, "not valid as the first ENTITIES character");
            }
            int i12 = i10 + 1;
            while (i12 <= i11) {
                char c11 = cArr[i12];
                if (WstxInputData.isSpaceChar(c11)) {
                    break;
                }
                if (!WstxInputData.isNameChar(c11, this.mCfgNsAware, this.mCfgXml11)) {
                    return reportInvalidChar(dTDValidatorBase, c11, "not valid as an ENTITIES character");
                }
                i12++;
            }
            EntityDecl entityDeclFindEntityDecl = findEntityDecl(dTDValidatorBase, cArr, i10, i12 - i10);
            int i13 = i12 + 1;
            if (z10) {
                if (name == null) {
                    name = entityDeclFindEntityDecl.getName();
                } else {
                    if (sb2 == null) {
                        sb2 = new StringBuilder(name);
                    }
                    name = entityDeclFindEntityDecl.getName();
                    sb2.append(' ');
                    sb2.append(name);
                }
            }
            i10 = i13;
            while (i10 <= i11 && WstxInputData.isSpaceChar(cArr[i10])) {
                i10++;
            }
        }
        if (z10) {
            return sb2 != null ? sb2.toString() : name;
        }
        return null;
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public void validateDefault(InputProblemReporter inputProblemReporter, boolean z10) throws XMLStreamException {
        String strValidateDefaultNames = validateDefaultNames(inputProblemReporter, true);
        if (z10) {
            this.mDefValue.setValue(strValidateDefaultNames);
        }
        StringTokenizer stringTokenizer = new StringTokenizer(strValidateDefaultNames);
        MinimalDTDReader minimalDTDReader = (MinimalDTDReader) inputProblemReporter;
        while (stringTokenizer.hasMoreTokens()) {
            checkEntity(inputProblemReporter, strValidateDefaultNames, minimalDTDReader.findEntity(stringTokenizer.nextToken()));
        }
    }
}
