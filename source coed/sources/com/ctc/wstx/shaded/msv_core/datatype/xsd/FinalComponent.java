package com.ctc.wstx.shaded.msv_core.datatype.xsd;

/* JADX INFO: loaded from: classes.dex */
public final class FinalComponent extends Proxy {
    private static final long serialVersionUID = 1;
    private final int finalValue;

    public FinalComponent(XSDatatypeImpl xSDatatypeImpl, int i10) {
        this(xSDatatypeImpl.getNamespaceUri(), xSDatatypeImpl.getName(), xSDatatypeImpl, i10);
    }

    public FinalComponent(String str, String str2, XSDatatypeImpl xSDatatypeImpl, int i10) {
        super(str, str2, xSDatatypeImpl);
        this.finalValue = i10;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.Proxy, com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public boolean isFinal(int i10) {
        if ((this.finalValue & i10) != 0) {
            return true;
        }
        return super.isFinal(i10);
    }
}
