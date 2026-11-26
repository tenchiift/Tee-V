package com.ctc.wstx.shaded.msv_core.reader.relax.core;

import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;

/* JADX INFO: loaded from: classes.dex */
public class ModuleMergeState extends DivInModuleState {
    protected final String expectedTargetNamespace;
    protected String targetNamespace;

    public ModuleMergeState(String str) {
        this.expectedTargetNamespace = str;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.State
    public void startSelf() {
        super.startSelf();
        String attribute = this.startTag.getAttribute("relaxCoreVersion");
        if (attribute == null) {
            this.reader.reportWarning(GrammarReader.ERR_MISSING_ATTRIBUTE, "module", "relaxCoreVersion");
        } else if (!"1.0".equals(attribute)) {
            this.reader.reportWarning(RELAXCoreReader.WRN_ILLEGAL_RELAXCORE_VERSION, attribute);
        }
        String attribute2 = this.startTag.getAttribute("targetNamespace");
        this.targetNamespace = attribute2;
        if (attribute2 != null) {
            String str = this.expectedTargetNamespace;
            if (str == null || str.equals(attribute2)) {
                return;
            }
            this.reader.reportError(RELAXCoreReader.ERR_INCONSISTENT_TARGET_NAMESPACE, this.targetNamespace, this.expectedTargetNamespace);
            this.targetNamespace = this.expectedTargetNamespace;
            return;
        }
        String str2 = this.expectedTargetNamespace;
        if (str2 != null) {
            this.targetNamespace = str2;
        } else {
            this.reader.reportError(RELAXCoreReader.ERR_MISSING_TARGET_NAMESPACE);
            this.targetNamespace = "";
        }
    }
}
