package com.ctc.wstx.msv;

import a9.b;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaGrammar;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReaderController;
import com.ctc.wstx.shaded.msv_core.reader.util.IgnoreController;
import com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader;
import javax.xml.parsers.SAXParserFactory;
import javax.xml.stream.XMLStreamException;
import org.codehaus.stax2.validation.XMLValidationSchema;
import org.xml.sax.InputSource;

/* JADX INFO: loaded from: classes.dex */
public class W3CSchemaFactory extends BaseSchemaFactory {
    protected final GrammarReaderController mDummyController;

    public W3CSchemaFactory() {
        super("http://www.w3.org/2001/XMLSchema");
        this.mDummyController = new IgnoreController();
    }

    @Override // com.ctc.wstx.msv.BaseSchemaFactory
    public XMLValidationSchema loadSchema(InputSource inputSource, Object obj) throws XMLStreamException {
        SAXParserFactory saxFactory = BaseSchemaFactory.getSaxFactory();
        BaseSchemaFactory.MyGrammarController myGrammarController = new BaseSchemaFactory.MyGrammarController();
        XMLSchemaGrammar xMLSchemaGrammar = XMLSchemaReader.parse(inputSource, saxFactory, myGrammarController);
        if (xMLSchemaGrammar != null) {
            return new W3CSchema(xMLSchemaGrammar);
        }
        String strC = "Failed to load W3C Schema from '" + obj + "'";
        String str = myGrammarController.mErrorMsg;
        if (str != null) {
            strC = b.c(strC, ": ", str);
        }
        throw new XMLStreamException(strC);
    }
}
