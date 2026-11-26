package com.ctc.wstx.shaded.msv_core.reader.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype;
import com.ctc.wstx.shaded.msv_core.reader.ChildlessState;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class FacetState extends ChildlessState {
    public static final Set<String> facetNames = initFacetNames();

    private static Set<String> initFacetNames() {
        HashSet hashSet = new HashSet();
        hashSet.add(XSDatatype.FACET_LENGTH);
        hashSet.add(XSDatatype.FACET_MINLENGTH);
        hashSet.add(XSDatatype.FACET_MAXLENGTH);
        hashSet.add(XSDatatype.FACET_PATTERN);
        hashSet.add(XSDatatype.FACET_ENUMERATION);
        hashSet.add(XSDatatype.FACET_MAXINCLUSIVE);
        hashSet.add(XSDatatype.FACET_MININCLUSIVE);
        hashSet.add(XSDatatype.FACET_MAXEXCLUSIVE);
        hashSet.add(XSDatatype.FACET_MINEXCLUSIVE);
        hashSet.add(XSDatatype.FACET_WHITESPACE);
        hashSet.add(XSDatatype.FACET_FRACTIONDIGITS);
        hashSet.add(XSDatatype.FACET_TOTALDIGITS);
        return hashSet;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.State
    public void startSelf() {
        super.startSelf();
        String attribute = this.startTag.getAttribute("value");
        if (attribute == null) {
            this.reader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, this.startTag.localName, "value");
            return;
        }
        try {
            XSTypeIncubator incubator = ((FacetStateParent) this.parentState).getIncubator();
            StartTagInfo startTagInfo = this.startTag;
            incubator.addFacet(startTagInfo.localName, attribute, "true".equals(startTagInfo.getAttribute("fixed")), this.reader);
        } catch (DatatypeException e10) {
            this.reader.reportError(e10, GrammarReader.ERR_BAD_TYPE, e10.getMessage());
        }
    }
}
