package com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.impl;

import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.AttributesDecl;
import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.AttributesVerifier;
import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.ElementDecl;
import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema;
import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandVerifier;
import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.SchemaProvider;
import java.util.Iterator;
import java.util.Vector;
import org.xml.sax.ErrorHandler;
import org.xml.sax.SAXNotRecognizedException;

/* JADX INFO: loaded from: classes.dex */
public class IgnoredSchema implements IslandSchema {
    private static final ElementDecl[] theElemDecl = {new ElementDecl() { // from class: com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.impl.IgnoredSchema.1
        @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.ElementDecl
        public boolean getFeature(String str) throws SAXNotRecognizedException {
            throw new SAXNotRecognizedException(str);
        }

        @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.ElementDecl
        public String getName() {
            return "$$any$$";
        }

        @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.ElementDecl
        public Object getProperty(String str) throws SAXNotRecognizedException {
            throw new SAXNotRecognizedException(str);
        }
    }};
    private static final AttributesDecl[] theAttDecl = {new AttributesDecl() { // from class: com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.impl.IgnoredSchema.2
        @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.AttributesDecl
        public boolean getFeature(String str) throws SAXNotRecognizedException {
            throw new SAXNotRecognizedException(str);
        }

        @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.AttributesDecl
        public String getName() {
            return "$$any$$";
        }

        @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.AttributesDecl
        public Object getProperty(String str) throws SAXNotRecognizedException {
            throw new SAXNotRecognizedException(str);
        }
    }};

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema
    public void bind(SchemaProvider schemaProvider, ErrorHandler errorHandler) {
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema
    public AttributesVerifier createNewAttributesVerifier(String str, AttributesDecl[] attributesDeclArr) {
        throw new Error("not implemented yet");
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema
    public IslandVerifier createNewVerifier(String str, ElementDecl[] elementDeclArr) {
        return new IgnoreVerifier(str, elementDeclArr);
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema
    public AttributesDecl getAttributesDeclByName(String str) {
        return theAttDecl[0];
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema
    public AttributesDecl[] getAttributesDecls() {
        return theAttDecl;
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema
    public ElementDecl getElementDeclByName(String str) {
        return theElemDecl[0];
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema
    public ElementDecl[] getElementDecls() {
        return theElemDecl;
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema
    public Iterator iterateAttributesDecls() {
        Vector vector = new Vector();
        vector.add(theAttDecl[0]);
        return vector.iterator();
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema
    public Iterator iterateElementDecls() {
        Vector vector = new Vector();
        vector.add(theElemDecl[0]);
        return vector.iterator();
    }
}
