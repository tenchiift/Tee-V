package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;

/* JADX INFO: loaded from: classes.dex */
public class MinExclusiveFacet extends RangeFacet {
    private static final long serialVersionUID = 1;

    public MinExclusiveFacet(String str, String str2, XSDatatypeImpl xSDatatypeImpl, Object obj, boolean z10) throws DatatypeException {
        super(str, str2, xSDatatypeImpl, XSDatatype.FACET_MINEXCLUSIVE, obj, z10);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.RangeFacet
    public final boolean rangeCheck(int i10) {
        return i10 == -1;
    }
}
