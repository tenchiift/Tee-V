package com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp;

import com.ctc.wstx.shaded.msv_core.grammar.relaxng.RELAXNGGrammar;
import org.xml.sax.Locator;

/* JADX INFO: loaded from: classes.dex */
abstract class CompatibilityChecker {
    protected final RELAXNGGrammar grammar;
    protected final RELAXNGCompReader reader;

    public CompatibilityChecker(RELAXNGCompReader rELAXNGCompReader) {
        this.reader = rELAXNGCompReader;
        this.grammar = (RELAXNGGrammar) rELAXNGCompReader.getGrammar();
    }

    public void reportCompError(Locator[] locatorArr, String str) {
        reportCompError(locatorArr, str, null);
    }

    public void reportCompError(Locator[] locatorArr, String str, Object[] objArr) {
        setCompatibility(false);
        this.reader.reportWarning(str, objArr, locatorArr);
    }

    public abstract void setCompatibility(boolean z10);
}
