package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDParser;

/* JADX INFO: loaded from: classes.dex */
public class IDType extends NcnameType {
    private static final long serialVersionUID = 1;
    public static final IDType theInstance = new IDType();

    public IDType() {
        super(DTDParser.TYPE_ID);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl, com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype
    public int getIdType() {
        return 1;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.BuiltinAtomicType
    public Object readResolve() {
        return theInstance;
    }
}
