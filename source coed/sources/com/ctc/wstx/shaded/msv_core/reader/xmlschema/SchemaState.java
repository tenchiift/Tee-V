package com.ctc.wstx.shaded.msv_core.reader.xmlschema;

import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema;

/* JADX INFO: loaded from: classes.dex */
public class SchemaState extends SchemaIncludedState {
    private XMLSchemaSchema old;

    public SchemaState(String str) {
        super(str);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.SchemaIncludedState, com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public void endSelf() {
        ((XMLSchemaReader) this.reader).currentSchema = this.old;
        super.endSelf();
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.SchemaIncludedState
    public void onTargetNamespaceResolved(String str, boolean z10) {
        super.onTargetNamespaceResolved(str, z10);
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        this.old = xMLSchemaReader.currentSchema;
        XMLSchemaSchema orCreateSchema = xMLSchemaReader.getOrCreateSchema(str);
        xMLSchemaReader.currentSchema = orCreateSchema;
        if (z10) {
            return;
        }
        if (xMLSchemaReader.isSchemaDefined(orCreateSchema)) {
            xMLSchemaReader.reportError(XMLSchemaReader.ERR_DUPLICATE_SCHEMA_DEFINITION, str);
            xMLSchemaReader.currentSchema = new XMLSchemaSchema(str, xMLSchemaReader.grammar);
        }
        xMLSchemaReader.markSchemaAsDefined(xMLSchemaReader.currentSchema);
    }
}
