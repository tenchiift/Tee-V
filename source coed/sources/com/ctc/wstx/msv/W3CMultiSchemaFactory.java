package com.ctc.wstx.msv;

import com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaGrammar;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReaderController;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.reader.xmlschema.EmbeddedSchema;
import com.ctc.wstx.shaded.msv_core.reader.xmlschema.MultiSchemaReader;
import com.ctc.wstx.shaded.msv_core.reader.xmlschema.SchemaState;
import com.ctc.wstx.shaded.msv_core.reader.xmlschema.WSDLGrammarReaderController;
import com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import javax.xml.parsers.SAXParserFactory;
import javax.xml.stream.XMLStreamException;
import javax.xml.transform.Source;
import javax.xml.transform.dom.DOMSource;
import org.codehaus.stax2.validation.XMLValidationSchema;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.Node;
import org.xml.sax.Locator;

/* JADX INFO: loaded from: classes.dex */
public class W3CMultiSchemaFactory {
    private final SAXParserFactory parserFactory;

    public static class RecursiveAllowedXMLSchemaReader extends XMLSchemaReader {
        Set<String> sysIds;

        public RecursiveAllowedXMLSchemaReader(GrammarReaderController grammarReaderController, SAXParserFactory sAXParserFactory) {
            super(grammarReaderController, sAXParserFactory, new XMLSchemaReader.StateFactory() { // from class: com.ctc.wstx.msv.W3CMultiSchemaFactory.RecursiveAllowedXMLSchemaReader.1
                @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader.StateFactory
                public State schemaHead(String str) {
                    return new SchemaState(str) { // from class: com.ctc.wstx.msv.W3CMultiSchemaFactory.RecursiveAllowedXMLSchemaReader.1.1
                        private XMLSchemaSchema old;

                        @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.SchemaState, com.ctc.wstx.shaded.msv_core.reader.xmlschema.SchemaIncludedState, com.ctc.wstx.shaded.msv_core.reader.SimpleState
                        public void endSelf() {
                            super.endSelf();
                            ((XMLSchemaReader) ((RecursiveAllowedXMLSchemaReader) this.reader)).currentSchema = this.old;
                        }

                        @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.SchemaState, com.ctc.wstx.shaded.msv_core.reader.xmlschema.SchemaIncludedState
                        public void onTargetNamespaceResolved(String str2, boolean z10) {
                            RecursiveAllowedXMLSchemaReader recursiveAllowedXMLSchemaReader = (RecursiveAllowedXMLSchemaReader) this.reader;
                            this.old = ((XMLSchemaReader) recursiveAllowedXMLSchemaReader).currentSchema;
                            ((XMLSchemaReader) recursiveAllowedXMLSchemaReader).currentSchema = recursiveAllowedXMLSchemaReader.getOrCreateSchema(str2);
                            if (z10 || recursiveAllowedXMLSchemaReader.isSchemaDefined(((XMLSchemaReader) recursiveAllowedXMLSchemaReader).currentSchema)) {
                                return;
                            }
                            recursiveAllowedXMLSchemaReader.markSchemaAsDefined(((XMLSchemaReader) recursiveAllowedXMLSchemaReader).currentSchema);
                        }
                    };
                }
            }, new ExpressionPool());
            this.sysIds = new TreeSet();
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReader
        public void setLocator(Locator locator) {
            if (locator == null && getLocator() != null && getLocator().getSystemId() != null) {
                this.sysIds.add(getLocator().getSystemId());
            }
            super.setLocator(locator);
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReader
        public void switchSource(Source source, State state) {
            String systemId = source.getSystemId();
            if (systemId == null || !this.sysIds.contains(systemId)) {
                super.switchSource(source, state);
            }
        }
    }

    public W3CMultiSchemaFactory() {
        SAXParserFactory sAXParserFactoryNewInstance = SAXParserFactory.newInstance();
        this.parserFactory = sAXParserFactoryNewInstance;
        sAXParserFactoryNewInstance.setNamespaceAware(true);
    }

    public XMLValidationSchema createSchema(String str, Map<String, Source> map) throws XMLStreamException {
        HashMap map2 = new HashMap();
        Iterator<Map.Entry<String, Source>> it = map.entrySet().iterator();
        while (true) {
            Element documentElement = null;
            if (!it.hasNext()) {
                break;
            }
            Map.Entry<String, Source> next = it.next();
            if (next.getValue() instanceof DOMSource) {
                Node node = ((DOMSource) next.getValue()).getNode();
                if (node instanceof Element) {
                    documentElement = (Element) node;
                } else if (node instanceof Document) {
                    documentElement = ((Document) node).getDocumentElement();
                }
                map2.put(next.getKey(), new EmbeddedSchema(next.getValue().getSystemId(), documentElement));
            }
        }
        MultiSchemaReader multiSchemaReader = new MultiSchemaReader(new RecursiveAllowedXMLSchemaReader(new WSDLGrammarReaderController(null, str, map2), this.parserFactory));
        Iterator<Source> it2 = map.values().iterator();
        while (it2.hasNext()) {
            multiSchemaReader.parse(it2.next());
        }
        XMLSchemaGrammar result = multiSchemaReader.getResult();
        if (result != null) {
            return new W3CSchema(result);
        }
        throw new XMLStreamException("Failed to load schemas");
    }
}
