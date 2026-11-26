package com.ctc.wstx.shaded.msv_core.reader.xmlschema;

import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.IgnoreState;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class SchemaIncludedState extends GlobalDeclState {
    protected String expectedTargetNamespace;
    private boolean ignoreContents = false;
    private String previousAttributeFormDefault;
    private String previousBlockDefault;
    private String previousChameleonTargetNamespace;
    private String previousElementFormDefault;
    private String previousFinalDefault;

    public SchemaIncludedState(String str) {
        this.expectedTargetNamespace = str;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.GlobalDeclState, com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        return this.ignoreContents ? new IgnoreState() : super.createChildState(startTagInfo);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public void endSelf() {
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        xMLSchemaReader.elementFormDefault = this.previousElementFormDefault;
        xMLSchemaReader.attributeFormDefault = this.previousAttributeFormDefault;
        xMLSchemaReader.finalDefault = this.previousFinalDefault;
        xMLSchemaReader.blockDefault = this.previousBlockDefault;
        xMLSchemaReader.chameleonTargetNamespace = this.previousChameleonTargetNamespace;
        super.endSelf();
    }

    public void onTargetNamespaceResolved(String str, boolean z10) {
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.State
    public void startSelf() {
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        super.startSelf();
        this.previousElementFormDefault = xMLSchemaReader.elementFormDefault;
        this.previousAttributeFormDefault = xMLSchemaReader.attributeFormDefault;
        this.previousFinalDefault = xMLSchemaReader.finalDefault;
        this.previousBlockDefault = xMLSchemaReader.blockDefault;
        this.previousChameleonTargetNamespace = xMLSchemaReader.chameleonTargetNamespace;
        xMLSchemaReader.chameleonTargetNamespace = null;
        String attribute = this.startTag.getAttribute("targetNamespace");
        if (attribute == null) {
            attribute = this.expectedTargetNamespace;
            if (attribute == null) {
                attribute = "";
            } else {
                xMLSchemaReader.chameleonTargetNamespace = attribute;
            }
        } else {
            String str = this.expectedTargetNamespace;
            if (str != null && !str.equals(attribute)) {
                xMLSchemaReader.reportError(XMLSchemaReader.ERR_INCONSISTENT_TARGETNAMESPACE, attribute, this.expectedTargetNamespace);
            }
        }
        Set<String> set = xMLSchemaReader.parsedFiles.get(attribute);
        if (set == null) {
            Map<String, Set<String>> map = xMLSchemaReader.parsedFiles;
            HashSet hashSet = new HashSet();
            map.put(attribute, hashSet);
            set = hashSet;
        }
        if (set.contains(this.location.getSystemId())) {
            this.ignoreContents = true;
        } else {
            set.add(this.location.getSystemId());
        }
        onTargetNamespaceResolved(attribute, this.ignoreContents);
        String defaultedAttribute = this.startTag.getDefaultedAttribute("elementFormDefault", "unqualified");
        if (defaultedAttribute.equals("qualified")) {
            xMLSchemaReader.elementFormDefault = attribute;
        } else {
            xMLSchemaReader.elementFormDefault = "";
            if (!defaultedAttribute.equals("unqualified")) {
                xMLSchemaReader.reportError(GrammarReader.ERR_BAD_ATTRIBUTE_VALUE, "elementFormDefault", defaultedAttribute);
            }
        }
        String defaultedAttribute2 = this.startTag.getDefaultedAttribute("attributeFormDefault", "unqualified");
        if (defaultedAttribute2.equals("qualified")) {
            xMLSchemaReader.attributeFormDefault = attribute;
        } else {
            xMLSchemaReader.attributeFormDefault = "";
            if (!defaultedAttribute2.equals("unqualified")) {
                xMLSchemaReader.reportError(GrammarReader.ERR_BAD_ATTRIBUTE_VALUE, "attributeFormDefault", defaultedAttribute2);
            }
        }
        xMLSchemaReader.finalDefault = this.startTag.getAttribute("finalDefault");
        xMLSchemaReader.blockDefault = this.startTag.getAttribute("blockDefault");
    }
}
