package com.ctc.wstx.shaded.msv_core.reader.xmlschema;

import com.ctc.wstx.shaded.msv_core.grammar.ReferenceContainer;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.RedefinableExp;
import com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState;

/* JADX INFO: loaded from: classes.dex */
public abstract class RedefinableDeclState extends ExpressionWithChildState {
    protected RedefinableExp oldDecl;

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionState, com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public void endSelf() {
        if (this.oldDecl != null) {
            ReferenceContainer container = getContainer();
            RedefinableExp redefinableExp = this.oldDecl;
            container.redefine(redefinableExp.name, redefinableExp);
        }
        super.endSelf();
    }

    public abstract ReferenceContainer getContainer();

    public boolean isGlobal() {
        return this.parentState instanceof GlobalDeclState;
    }

    public boolean isRedefine() {
        return this.parentState instanceof RedefineState;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState, com.ctc.wstx.shaded.msv_core.reader.State
    public void startSelf() {
        super.startSelf();
        if (isRedefine()) {
            XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
            String attribute = this.startTag.getAttribute("name");
            if (attribute == null) {
                return;
            }
            RedefinableExp redefinableExp = (RedefinableExp) getContainer()._get(attribute);
            this.oldDecl = redefinableExp;
            if (redefinableExp != null) {
                getContainer().redefine(attribute, this.oldDecl.getClone());
            } else {
                xMLSchemaReader.reportError(XMLSchemaReader.ERR_REDEFINE_UNDEFINED, attribute);
                this.oldDecl = (RedefinableExp) getContainer()._getOrCreate(attribute);
            }
        }
    }
}
