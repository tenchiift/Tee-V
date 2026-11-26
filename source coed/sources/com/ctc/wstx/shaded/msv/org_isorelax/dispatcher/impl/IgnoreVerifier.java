package com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.impl;

import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.Dispatcher;
import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.ElementDecl;
import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema;
import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandVerifier;
import org.xml.sax.Attributes;
import org.xml.sax.SAXException;
import org.xml.sax.helpers.DefaultHandler;

/* JADX INFO: loaded from: classes.dex */
public final class IgnoreVerifier extends DefaultHandler implements IslandVerifier {
    private Dispatcher dispatcher;
    private final String namespaceToIgnore;
    private final ElementDecl[] rules;

    public IgnoreVerifier(String str, ElementDecl[] elementDeclArr) {
        this.namespaceToIgnore = str;
        this.rules = elementDeclArr;
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandVerifier
    public void endChildIsland(String str, ElementDecl[] elementDeclArr) {
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandVerifier
    public ElementDecl[] endIsland() {
        return this.rules;
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandVerifier
    public void setDispatcher(Dispatcher dispatcher) {
        this.dispatcher = dispatcher;
    }

    @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
    public void startElement(String str, String str2, String str3, Attributes attributes) throws SAXException {
        IslandSchema schemaByNamespace;
        if (this.namespaceToIgnore.equals(str) || (schemaByNamespace = this.dispatcher.getSchemaProvider().getSchemaByNamespace(str)) == null) {
            return;
        }
        IslandVerifier islandVerifierCreateNewVerifier = schemaByNamespace.createNewVerifier(str, schemaByNamespace.getElementDecls());
        this.dispatcher.switchVerifier(islandVerifierCreateNewVerifier);
        islandVerifierCreateNewVerifier.startElement(str, str2, str3, attributes);
    }
}
