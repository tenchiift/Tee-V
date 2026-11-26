package com.ctc.wstx.shaded.msv_core.grammar;

/* JADX INFO: loaded from: classes.dex */
public final class NotNameClass extends NameClass {
    private static final long serialVersionUID = 1;
    public final NameClass child;

    public NotNameClass(NameClass nameClass) {
        this.child = nameClass;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClass
    public boolean accepts(String str, String str2) {
        return !this.child.accepts(str, str2);
    }

    public String toString() {
        return "~" + this.child.toString();
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClass
    public Object visit(NameClassVisitor nameClassVisitor) {
        return nameClassVisitor.onNot(this);
    }
}
