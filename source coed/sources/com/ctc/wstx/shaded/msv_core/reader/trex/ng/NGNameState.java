package com.ctc.wstx.shaded.msv_core.reader.trex.ng;

import com.ctc.wstx.shaded.msv_core.grammar.DifferenceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NamespaceNameClass;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.reader.trex.NameClassWithChildState;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;

/* JADX INFO: loaded from: classes.dex */
public abstract class NGNameState extends NameClassWithChildState {

    public static class AnyNameState extends NGNameState {
        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.NGNameState
        public NameClass getMainNameClass() {
            return NameClass.ALL;
        }
    }

    public static class NsNameState extends NGNameState {
        @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.NGNameState
        public NameClass getMainNameClass() {
            return new NamespaceNameClass(getPropagatedNamespace());
        }
    }

    public NGNameState() {
        this.allowNullChild = true;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.trex.NameClassWithChildState
    public NameClass annealNameClass(NameClass nameClass) {
        NameClass mainNameClass = getMainNameClass();
        return nameClass != null ? new DifferenceNameClass(mainNameClass, nameClass) : mainNameClass;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.trex.NameClassWithChildState
    public NameClass castNameClass(NameClass nameClass, NameClass nameClass2) {
        return nameClass2;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.trex.NameClassWithChildState, com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        if (this.nameClass == null && startTagInfo.localName.equals("except")) {
            return ((RELAXNGReader) this.reader).getStateFactory().nsExcept(this, startTagInfo);
        }
        return null;
    }

    public abstract NameClass getMainNameClass();
}
