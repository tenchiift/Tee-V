package com.ctc.wstx.shaded.msv_core.reader.xmlschema;

import com.ctc.wstx.shaded.msv_core.reader.SimpleState;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;

/* JADX INFO: loaded from: classes.dex */
public class RootIncludedSchemaState extends SimpleState {
    protected State topLevelState;

    public RootIncludedSchemaState(State state) {
        this.topLevelState = state;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        if (startTagInfo.localName.equals("schema")) {
            return this.topLevelState;
        }
        return null;
    }
}
