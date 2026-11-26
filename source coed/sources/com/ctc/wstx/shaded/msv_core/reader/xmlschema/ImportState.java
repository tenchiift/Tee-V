package com.ctc.wstx.shaded.msv_core.reader.xmlschema;

import com.ctc.wstx.shaded.msv_core.reader.AbortException;
import com.ctc.wstx.shaded.msv_core.reader.ChildlessState;

/* JADX INFO: loaded from: classes.dex */
public class ImportState extends ChildlessState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.State
    public void startSelf() {
        super.startSelf();
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        String attribute = this.startTag.getAttribute("namespace");
        if (attribute == null) {
            attribute = "";
        }
        if (attribute.equals(xMLSchemaReader.currentSchema.targetNamespace)) {
            xMLSchemaReader.reportError(XMLSchemaReader.ERR_IMPORTING_SAME_NAMESPACE);
        } else {
            if (xMLSchemaReader.isSchemaDefined(xMLSchemaReader.getOrCreateSchema(attribute))) {
                return;
            }
            try {
                xMLSchemaReader.switchSource(this, new RootIncludedSchemaState(xMLSchemaReader.sfactory.schemaHead(attribute)));
            } catch (AbortException unused) {
            }
        }
    }
}
