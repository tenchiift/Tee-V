package com.ctc.wstx.shaded.msv_core.verifier.jaxp;

import com.ctc.wstx.shaded.msv.org_isorelax.verifier.Schema;
import com.ctc.wstx.shaded.msv.org_isorelax.verifier.VerifierFactory;
import com.ctc.wstx.shaded.msv_core.verifier.jarv.TheFactoryImpl;
import java.io.File;
import java.io.InputStream;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.ParserConfigurationException;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;

/* JADX INFO: loaded from: classes.dex */
public class DocumentBuilderFactoryImpl extends DocumentBuilderFactory {
    private final DocumentBuilderFactory core;
    private final VerifierFactory jarvFactory;
    private Schema schema;

    public DocumentBuilderFactoryImpl() {
        this(DocumentBuilderFactory.newInstance());
    }

    public DocumentBuilderFactoryImpl(DocumentBuilderFactory documentBuilderFactory) {
        this(documentBuilderFactory, null);
    }

    public DocumentBuilderFactoryImpl(DocumentBuilderFactory documentBuilderFactory, Schema schema) {
        this.core = documentBuilderFactory;
        this.jarvFactory = new TheFactoryImpl();
        this.schema = schema;
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public Object getAttribute(String str) {
        if (!str.equals(com.ctc.wstx.shaded.msv_core.verifier.jarv.Const.PANIC_MODE_FEATURE)) {
            return this.core.getAttribute(str);
        }
        try {
            return this.jarvFactory.isFeature(str) ? Boolean.TRUE : Boolean.FALSE;
        } catch (SAXException e10) {
            throw new IllegalArgumentException(e10.getMessage());
        }
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public boolean getFeature(String str) {
        throw new UnsupportedOperationException();
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public boolean isCoalescing() {
        return this.core.isCoalescing();
    }

    public boolean isExpandEntityReference() {
        return this.core.isExpandEntityReferences();
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public boolean isIgnoringComments() {
        return this.core.isIgnoringComments();
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public boolean isIgnoringElementContentWhitespace() {
        return this.core.isIgnoringElementContentWhitespace();
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public boolean isNamespaceAware() {
        return this.core.isNamespaceAware();
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public boolean isValidating() {
        return this.core.isValidating();
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public DocumentBuilder newDocumentBuilder() throws ParserConfigurationException {
        return this.schema == null ? this.core.newDocumentBuilder() : new DocumentBuilderImpl(this.core.newDocumentBuilder(), this.schema);
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public void setAttribute(String str, Object obj) {
        if (str.equals(com.ctc.wstx.shaded.msv_core.verifier.jarv.Const.PANIC_MODE_FEATURE)) {
            try {
                this.jarvFactory.setFeature(str, ((Boolean) obj).booleanValue());
            } catch (SAXException e10) {
                throw new IllegalArgumentException(e10.getMessage());
            }
        }
        if (!Const.SCHEMA_PROPNAME.equals(str)) {
            this.core.setAttribute(str, obj);
            return;
        }
        try {
            if (obj instanceof String) {
                this.schema = this.jarvFactory.compileSchema((String) obj);
                return;
            }
            if (obj instanceof File) {
                this.schema = this.jarvFactory.compileSchema((File) obj);
                return;
            }
            if (obj instanceof InputSource) {
                this.schema = this.jarvFactory.compileSchema((InputSource) obj);
            } else if (obj instanceof InputStream) {
                this.schema = this.jarvFactory.compileSchema((InputStream) obj);
            } else {
                if (!(obj instanceof Schema)) {
                    throw new IllegalArgumentException("unrecognized value type: ".concat(obj.getClass().getName()));
                }
                this.schema = (Schema) obj;
            }
        } catch (Exception e11) {
            throw new IllegalArgumentException(e11.toString());
        }
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public void setCoalescing(boolean z10) {
        this.core.setCoalescing(z10);
    }

    public void setExpandEntityReference(boolean z10) {
        this.core.setExpandEntityReferences(z10);
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public void setFeature(String str, boolean z10) {
        throw new UnsupportedOperationException();
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public void setIgnoringComments(boolean z10) {
        this.core.setIgnoringComments(z10);
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public void setIgnoringElementContentWhitespace(boolean z10) {
        this.core.setIgnoringElementContentWhitespace(z10);
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public void setNamespaceAware(boolean z10) {
        this.core.setNamespaceAware(z10);
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public void setValidating(boolean z10) {
        this.core.setValidating(z10);
    }
}
