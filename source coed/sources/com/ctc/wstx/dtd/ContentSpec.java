package com.ctc.wstx.dtd;

/* JADX INFO: loaded from: classes.dex */
public abstract class ContentSpec {
    protected char mArity;

    public ContentSpec(char c10) {
        this.mArity = c10;
    }

    public final char getArity() {
        return this.mArity;
    }

    public abstract StructValidator getSimpleValidator();

    public boolean isLeaf() {
        return false;
    }

    public abstract ModelNode rewrite();

    public final void setArity(char c10) {
        this.mArity = c10;
    }
}
