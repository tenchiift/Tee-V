package com.ctc.wstx.shaded.msv_core.reader.trex;

import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NotNameClass;

/* JADX INFO: loaded from: classes.dex */
public class NameClassNotState extends NameClassWithChildState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.trex.NameClassWithChildState
    public NameClass castNameClass(NameClass nameClass, NameClass nameClass2) {
        if (nameClass == null) {
            return new NotNameClass(nameClass2);
        }
        this.reader.reportError(TREXBaseReader.ERR_MORE_THAN_ONE_NAMECLASS);
        return nameClass;
    }
}
