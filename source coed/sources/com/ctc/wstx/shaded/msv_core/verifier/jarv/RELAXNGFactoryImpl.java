package com.ctc.wstx.shaded.msv_core.verifier.jarv;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeLibraryFactory;
import com.ctc.wstx.shaded.msv_core.grammar.Grammar;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReaderController;
import com.ctc.wstx.shaded.msv_core.reader.trex.ng.RELAXNGReader;
import org.xml.sax.InputSource;
import org.xml.sax.SAXNotRecognizedException;
import org.xml.sax.SAXNotSupportedException;

/* JADX INFO: loaded from: classes.dex */
public class RELAXNGFactoryImpl extends FactoryImpl {
    private static final String PROP_NAME = "datatypeLibraryFactory";
    private DatatypeLibraryFactory datatypeLibraryFactory = null;

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.verifier.VerifierFactory
    public Object getProperty(String str) throws SAXNotRecognizedException, SAXNotSupportedException {
        return str.equals(PROP_NAME) ? this.datatypeLibraryFactory : super.getProperty(str);
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.jarv.FactoryImpl
    public Grammar parse(InputSource inputSource, GrammarReaderController grammarReaderController) {
        RELAXNGReader rELAXNGReader = new RELAXNGReader(grammarReaderController, this.factory);
        DatatypeLibraryFactory datatypeLibraryFactory = this.datatypeLibraryFactory;
        if (datatypeLibraryFactory != null) {
            rELAXNGReader.setDatatypeLibraryFactory(datatypeLibraryFactory);
        }
        rELAXNGReader.parse(inputSource);
        return rELAXNGReader.getResult();
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.verifier.VerifierFactory
    public void setProperty(String str, Object obj) throws SAXNotRecognizedException, SAXNotSupportedException {
        if (str.equals(PROP_NAME)) {
            this.datatypeLibraryFactory = (DatatypeLibraryFactory) obj;
        } else {
            super.setProperty(str, obj);
        }
    }
}
