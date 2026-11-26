package com.ctc.wstx.shaded.msv_core.reader.trex.ng;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.reader.trex.TREXBaseReader;
import org.xml.sax.Locator;

/* JADX INFO: loaded from: classes.dex */
public class DefineState extends com.ctc.wstx.shaded.msv_core.reader.trex.DefineState {
    private RELAXNGReader.RefExpParseInfo prevNamedPattern;
    private boolean previousDirectRefernce;

    @Override // com.ctc.wstx.shaded.msv_core.reader.trex.DefineState
    public Expression doCombine(ReferenceExp referenceExp, Expression expression, String str) {
        RELAXNGReader rELAXNGReader = (RELAXNGReader) this.reader;
        RELAXNGReader.RefExpParseInfo refExpParseInfo = rELAXNGReader.getRefExpParseInfo(referenceExp);
        if (str != null) {
            String str2 = refExpParseInfo.combineMethod;
            if (str2 == null) {
                String strTrim = str.trim();
                refExpParseInfo.combineMethod = strTrim;
                if (!strTrim.equals("choice") && !refExpParseInfo.combineMethod.equals("interleave")) {
                    rELAXNGReader.reportError(TREXBaseReader.ERR_BAD_COMBINE, refExpParseInfo.combineMethod);
                }
            } else if (!str2.equals(str)) {
                rELAXNGReader.reportError(new Locator[]{this.location, rELAXNGReader.getDeclaredLocationOf(referenceExp)}, RELAXNGReader.ERR_INCONSISTENT_COMBINE, new Object[]{referenceExp.name});
                refExpParseInfo.combineMethod = null;
                return referenceExp.exp;
            }
        } else {
            if (refExpParseInfo.haveHead) {
                rELAXNGReader.reportError(TREXBaseReader.ERR_COMBINE_MISSING, referenceExp.name);
                return referenceExp.exp;
            }
            refExpParseInfo.haveHead = true;
        }
        Expression expression2 = referenceExp.exp;
        if (expression2 == null) {
            return expression;
        }
        if (refExpParseInfo.redefinition != RELAXNGReader.RefExpParseInfo.notBeingRedefined) {
            refExpParseInfo.redefinition = RELAXNGReader.RefExpParseInfo.originalFound;
            return expression2;
        }
        if (refExpParseInfo.combineMethod.equals("choice")) {
            return rELAXNGReader.pool.createChoice(referenceExp.exp, expression);
        }
        if (refExpParseInfo.combineMethod.equals("interleave")) {
            return rELAXNGReader.pool.createInterleave(referenceExp.exp, expression);
        }
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.trex.DefineState, com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public void endSelf() {
        RELAXNGReader rELAXNGReader = (RELAXNGReader) this.reader;
        rELAXNGReader.currentNamedPattern = this.prevNamedPattern;
        rELAXNGReader.directRefernce = this.previousDirectRefernce;
        super.endSelf();
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.trex.DefineState, com.ctc.wstx.shaded.msv_core.reader.State
    public void startSelf() {
        RELAXNGReader rELAXNGReader = (RELAXNGReader) this.reader;
        super.startSelf();
        this.prevNamedPattern = rELAXNGReader.currentNamedPattern;
        this.previousDirectRefernce = rELAXNGReader.directRefernce;
        rELAXNGReader.directRefernce = true;
        ReferenceExp reference = getReference();
        if (reference == null) {
            rELAXNGReader.currentNamedPattern = null;
            return;
        }
        RELAXNGReader.RefExpParseInfo refExpParseInfo = rELAXNGReader.getRefExpParseInfo(reference);
        rELAXNGReader.currentNamedPattern = refExpParseInfo;
        if (refExpParseInfo.redefinition != RELAXNGReader.RefExpParseInfo.notBeingRedefined) {
            rELAXNGReader.currentNamedPattern = null;
        }
    }
}
