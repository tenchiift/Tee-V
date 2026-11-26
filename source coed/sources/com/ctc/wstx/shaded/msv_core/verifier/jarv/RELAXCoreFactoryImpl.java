package com.ctc.wstx.shaded.msv_core.verifier.jarv;

import com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool;
import com.ctc.wstx.shaded.msv_core.grammar.Grammar;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReaderController;
import com.ctc.wstx.shaded.msv_core.reader.relax.core.RELAXCoreReader;
import org.xml.sax.InputSource;

/* JADX INFO: loaded from: classes.dex */
public class RELAXCoreFactoryImpl extends FactoryImpl {
    @Override // com.ctc.wstx.shaded.msv_core.verifier.jarv.FactoryImpl
    public Grammar parse(InputSource inputSource, GrammarReaderController grammarReaderController) {
        return RELAXCoreReader.parse(inputSource, this.factory, grammarReaderController, new ExpressionPool());
    }
}
