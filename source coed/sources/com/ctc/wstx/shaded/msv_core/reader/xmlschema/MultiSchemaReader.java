package com.ctc.wstx.shaded.msv_core.reader.xmlschema;

import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaGrammar;
import com.ctc.wstx.shaded.msv_core.util.Util;
import javax.xml.transform.Source;
import org.xml.sax.InputSource;
import org.xml.sax.helpers.LocatorImpl;

/* JADX INFO: loaded from: classes.dex */
public class MultiSchemaReader {
    private boolean finalized = false;
    private final XMLSchemaReader reader;

    public MultiSchemaReader(XMLSchemaReader xMLSchemaReader) {
        this.reader = xMLSchemaReader;
        xMLSchemaReader.setDocumentLocator(new LocatorImpl());
    }

    public void finish() {
        if (this.finalized) {
            return;
        }
        this.finalized = true;
        this.reader.wrapUp();
    }

    public final XMLSchemaReader getReader() {
        return this.reader;
    }

    public final XMLSchemaGrammar getResult() {
        finish();
        return this.reader.getResult();
    }

    public final void parse(String str) {
        parse(Util.getInputSource(str));
    }

    public void parse(Source source) {
        XMLSchemaReader xMLSchemaReader = this.reader;
        xMLSchemaReader.switchSource(source, new RootIncludedSchemaState(xMLSchemaReader.sfactory.schemaHead(null)));
    }

    public void parse(InputSource inputSource) {
        XMLSchemaReader xMLSchemaReader = this.reader;
        xMLSchemaReader.switchSource(inputSource, new RootIncludedSchemaState(xMLSchemaReader.sfactory.schemaHead(null)));
    }
}
