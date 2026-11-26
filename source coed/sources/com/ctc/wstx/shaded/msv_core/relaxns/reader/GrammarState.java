package com.ctc.wstx.shaded.msv_core.relaxns.reader;

import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.SimpleState;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;

/* JADX INFO: loaded from: classes.dex */
public class GrammarState extends SimpleState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        if (startTagInfo.localName.equals("namespace")) {
            return new NamespaceState();
        }
        if (startTagInfo.localName.equals("topLevel")) {
            return new TopLevelState();
        }
        if (startTagInfo.localName.equals("include")) {
            return new IncludeGrammarState();
        }
        return null;
    }

    public RELAXNSReader getReader() {
        return (RELAXNSReader) this.reader;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.State
    public void startSelf() {
        super.startSelf();
        String attribute = this.startTag.getAttribute("relaxNamespaceVersion");
        if (attribute == null) {
            this.reader.reportWarning(GrammarReader.ERR_MISSING_ATTRIBUTE, "module", "relaxNamespaceVersion");
        } else {
            if ("1.0".equals(attribute)) {
                return;
            }
            this.reader.reportWarning(RELAXNSReader.WRN_ILLEGAL_RELAXNAMESPACE_VERSION, attribute);
        }
    }
}
