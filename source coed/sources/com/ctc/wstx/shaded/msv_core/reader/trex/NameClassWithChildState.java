package com.ctc.wstx.shaded.msv_core.reader.trex;

import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;

/* JADX INFO: loaded from: classes.dex */
public abstract class NameClassWithChildState extends NameClassState implements NameClassOwner {
    protected NameClass nameClass = null;
    protected boolean allowNullChild = false;

    public NameClass annealNameClass(NameClass nameClass) {
        return nameClass;
    }

    public abstract NameClass castNameClass(NameClass nameClass, NameClass nameClass2);

    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        return ((TREXBaseReader) this.reader).createNameClassChildState(this, startTagInfo);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.trex.NameClassState
    public final NameClass makeNameClass() {
        if (this.nameClass == null && !this.allowNullChild) {
            this.reader.reportError(TREXBaseReader.ERR_MISSING_CHILD_NAMECLASS);
            this.nameClass = NameClass.ALL;
        }
        return annealNameClass(this.nameClass);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.trex.NameClassOwner
    public final void onEndChild(NameClass nameClass) {
        this.nameClass = castNameClass(this.nameClass, nameClass);
    }
}
