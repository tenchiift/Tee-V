package com.ctc.wstx.shaded.msv_core.grammar.xmlschema;

/* JADX INFO: loaded from: classes.dex */
public class GroupDeclExp extends RedefinableExp {
    private static final long serialVersionUID = 1;

    public GroupDeclExp(String str) {
        super(str);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.xmlschema.RedefinableExp
    public RedefinableExp getClone() {
        GroupDeclExp groupDeclExp = new GroupDeclExp(this.name);
        groupDeclExp.redefine(this);
        return groupDeclExp;
    }
}
