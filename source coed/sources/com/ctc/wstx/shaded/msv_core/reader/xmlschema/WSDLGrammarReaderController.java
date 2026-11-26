package com.ctc.wstx.shaded.msv_core.reader.xmlschema;

import com.ctc.wstx.shaded.msv_core.reader.GrammarReaderController2;
import java.util.Map;
import org.w3c.dom.ls.LSInput;
import org.w3c.dom.ls.LSResourceResolver;
import org.xml.sax.InputSource;
import org.xml.sax.Locator;

/* JADX INFO: loaded from: classes.dex */
public class WSDLGrammarReaderController implements GrammarReaderController2, LSResourceResolver {
    private String baseURI;
    private GrammarReaderController2 nextController;
    private Map<String, EmbeddedSchema> schemas;

    public WSDLGrammarReaderController(GrammarReaderController2 grammarReaderController2, String str, Map<String, EmbeddedSchema> map) {
        this.nextController = grammarReaderController2;
        this.baseURI = str;
        this.schemas = map;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReaderController
    public void error(Locator[] locatorArr, String str, Exception exc) {
        GrammarReaderController2 grammarReaderController2 = this.nextController;
        if (grammarReaderController2 != null) {
            grammarReaderController2.error(locatorArr, str, exc);
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReaderController2
    public LSResourceResolver getLSResourceResolver() {
        return this;
    }

    @Override // org.xml.sax.EntityResolver
    public InputSource resolveEntity(String str, String str2) {
        return null;
    }

    @Override // org.w3c.dom.ls.LSResourceResolver
    public LSInput resolveResource(String str, String str2, String str3, String str4, String str5) {
        EmbeddedSchema embeddedSchema = this.schemas.get(str2);
        if (embeddedSchema != null) {
            return new DOMLSInputImpl(this.baseURI, embeddedSchema.getSystemId(), embeddedSchema.getSchemaElement());
        }
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReaderController
    public void warning(Locator[] locatorArr, String str) {
        GrammarReaderController2 grammarReaderController2 = this.nextController;
        if (grammarReaderController2 != null) {
            grammarReaderController2.warning(locatorArr, str);
        }
    }
}
