package com.ctc.wstx.shaded.msv_core.reader.relax.core;

import com.ctc.wstx.shaded.msv_core.grammar.relax.RELAXModule;
import com.ctc.wstx.shaded.msv_core.reader.ChildlessState;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.SimpleState;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.reader.relax.RELAXReader;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;

/* JADX INFO: loaded from: classes.dex */
public class InterfaceState extends SimpleState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        if (!startTagInfo.namespaceURI.equals(RELAXReader.RELAXCoreNamespace)) {
            return null;
        }
        if (startTagInfo.localName.equals("div")) {
            return new InterfaceState();
        }
        RELAXModule rELAXModule = getReader().module;
        if (!startTagInfo.localName.equals("export")) {
            return null;
        }
        String attribute = startTagInfo.getAttribute("label");
        if (attribute != null) {
            rELAXModule.elementRules.getOrCreate(attribute).exported = true;
        } else {
            this.reader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, "export", "label");
        }
        return new ChildlessState();
    }

    public RELAXCoreReader getReader() {
        return (RELAXCoreReader) this.reader;
    }
}
