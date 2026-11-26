package com.ctc.wstx.shaded.msv_core.reader.xmlschema;

import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.SimpleTypeExp;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema;
import com.ctc.wstx.shaded.msv_core.reader.AbortException;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;

/* JADX INFO: loaded from: classes.dex */
public class RedefineState extends GlobalDeclState {
    private SimpleTypeExp oldSimpleTypeExp;
    private boolean prevDuplicateCheck;

    @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.GlobalDeclState, com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        if (startTagInfo.localName.equals("simpleType")) {
            XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
            String attribute = startTagInfo.getAttribute("name");
            SimpleTypeExp orCreate = xMLSchemaReader.currentSchema.simpleTypes.get(attribute);
            if (orCreate == null) {
                xMLSchemaReader.reportError(XMLSchemaReader.ERR_REDEFINE_UNDEFINED, attribute);
                orCreate = xMLSchemaReader.currentSchema.simpleTypes.getOrCreate(attribute);
            }
            xMLSchemaReader.currentSchema.simpleTypes.redefine(attribute, orCreate.getClone());
            this.oldSimpleTypeExp = orCreate;
        }
        return super.createChildState(startTagInfo);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public void endSelf() {
        ((XMLSchemaReader) this.reader).doDuplicateDefinitionCheck = this.prevDuplicateCheck;
        super.endSelf();
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.GlobalDeclState, com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSTypeOwner
    public void onEndChild(XSDatatypeExp xSDatatypeExp) {
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        if (xSDatatypeExp.name == null) {
            xMLSchemaReader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, "simpleType", "name");
            return;
        }
        this.oldSimpleTypeExp.set(xSDatatypeExp);
        xMLSchemaReader.setDeclaredLocationOf(this.oldSimpleTypeExp);
        XMLSchemaSchema.SimpleTypeContainer simpleTypeContainer = xMLSchemaReader.currentSchema.simpleTypes;
        SimpleTypeExp simpleTypeExp = this.oldSimpleTypeExp;
        simpleTypeContainer.redefine(simpleTypeExp.name, simpleTypeExp);
        this.oldSimpleTypeExp = null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.State
    public void startSelf() {
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        super.startSelf();
        try {
            xMLSchemaReader.switchSource(this, new RootIncludedSchemaState(xMLSchemaReader.sfactory.schemaIncluded(this, xMLSchemaReader.currentSchema.targetNamespace)));
        } catch (AbortException unused) {
        }
        this.prevDuplicateCheck = xMLSchemaReader.doDuplicateDefinitionCheck;
    }
}
