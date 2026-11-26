package com.ctc.wstx.shaded.msv_core.grammar;

/* JADX INFO: loaded from: classes.dex */
public final class AnyNameClass extends NameClass {
    private static final long serialVersionUID = 1;
    public static final NameClass theInstance = new AnyNameClass();

    private Object readResolve() {
        return theInstance;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClass
    public boolean accepts(String str, String str2) {
        return true;
    }

    public String toString() {
        return "*:*";
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClass
    public Object visit(NameClassVisitor nameClassVisitor) {
        return nameClassVisitor.onAnyName(this);
    }
}
