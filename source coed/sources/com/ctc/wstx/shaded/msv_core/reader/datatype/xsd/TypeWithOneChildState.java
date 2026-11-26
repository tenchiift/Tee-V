package com.ctc.wstx.shaded.msv_core.reader.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.StringType;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;

/* JADX INFO: loaded from: classes.dex */
abstract class TypeWithOneChildState extends TypeState implements XSTypeOwner {
    protected XSDatatypeExp type;

    public XSDatatypeExp annealType(XSDatatypeExp xSDatatypeExp) throws DatatypeException {
        return xSDatatypeExp;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.TypeState
    public final XSDatatypeExp makeType() throws DatatypeException {
        XSDatatypeExp xSDatatypeExp = this.type;
        if (xSDatatypeExp != null) {
            return annealType(xSDatatypeExp);
        }
        this.reader.reportError(GrammarReader.ERR_MISSING_CHILD_TYPE);
        return new XSDatatypeExp(StringType.theInstance, this.reader.pool);
    }

    public void onEndChild(XSDatatypeExp xSDatatypeExp) {
        if (this.type != null) {
            this.reader.reportError(GrammarReader.ERR_MORE_THAN_ONE_CHILD_TYPE);
        } else {
            this.type = xSDatatypeExp;
        }
    }
}
