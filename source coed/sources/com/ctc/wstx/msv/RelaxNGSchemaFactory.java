package com.ctc.wstx.msv;

import a9.b;
import com.ctc.wstx.shaded.msv_core.grammar.trex.TREXGrammar;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReaderController;
import com.ctc.wstx.shaded.msv_core.reader.trex.ng.RELAXNGReader;
import com.ctc.wstx.shaded.msv_core.reader.util.IgnoreController;
import javax.xml.parsers.SAXParserFactory;
import javax.xml.stream.XMLStreamException;
import org.codehaus.stax2.validation.XMLValidationSchema;
import org.xml.sax.InputSource;

/* JADX INFO: loaded from: classes.dex */
public class RelaxNGSchemaFactory extends BaseSchemaFactory {
    protected final GrammarReaderController mDummyController;

    public RelaxNGSchemaFactory() {
        super(XMLValidationSchema.SCHEMA_ID_RELAXNG);
        this.mDummyController = new IgnoreController();
    }

    @Override // com.ctc.wstx.msv.BaseSchemaFactory
    public XMLValidationSchema loadSchema(InputSource inputSource, Object obj) throws XMLStreamException {
        SAXParserFactory saxFactory = BaseSchemaFactory.getSaxFactory();
        BaseSchemaFactory.MyGrammarController myGrammarController = new BaseSchemaFactory.MyGrammarController();
        TREXGrammar tREXGrammar = RELAXNGReader.parse(inputSource, saxFactory, myGrammarController);
        if (tREXGrammar != null) {
            return new RelaxNGSchema(tREXGrammar);
        }
        String strC = "Failed to load RelaxNG schema from '" + obj + "'";
        String str = myGrammarController.mErrorMsg;
        if (str != null) {
            strC = b.c(strC, ": ", str);
        }
        throw new XMLStreamException(strC);
    }
}
