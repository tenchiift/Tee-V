package com.ctc.wstx.shaded.msv_core.datatype.xsd;

/* JADX INFO: loaded from: classes.dex */
public class TokenType extends StringType {
    private static final long serialVersionUID = 1;
    public static final TokenType theInstance = new TokenType("token", true);

    public TokenType(String str, boolean z10) {
        super(str, WhiteSpaceProcessor.theCollapse, z10);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.StringType, com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public XSDatatype getBaseType() {
        return NormalizedStringType.theInstance;
    }
}
