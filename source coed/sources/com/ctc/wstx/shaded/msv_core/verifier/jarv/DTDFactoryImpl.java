package com.ctc.wstx.shaded.msv_core.verifier.jarv;

import com.ctc.wstx.shaded.msv.org_isorelax.verifier.VerifierConfigurationException;
import com.ctc.wstx.shaded.msv_core.grammar.Grammar;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReaderController;
import com.ctc.wstx.shaded.msv_core.reader.dtd.DTDReader;
import com.ctc.wstx.shaded.msv_core.util.Util;
import javax.xml.parsers.SAXParserFactory;
import org.xml.sax.InputSource;

/* JADX INFO: loaded from: classes.dex */
public class DTDFactoryImpl extends FactoryImpl {
    public DTDFactoryImpl() {
    }

    public DTDFactoryImpl(SAXParserFactory sAXParserFactory) {
        super(sAXParserFactory);
    }

    public Grammar parse(String str, GrammarReaderController grammarReaderController) throws VerifierConfigurationException {
        return DTDReader.parse(Util.getInputSource(str), grammarReaderController);
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.jarv.FactoryImpl
    public Grammar parse(InputSource inputSource, GrammarReaderController grammarReaderController) throws VerifierConfigurationException {
        return DTDReader.parse(inputSource, grammarReaderController);
    }
}
