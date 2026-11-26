package com.ctc.wstx.shaded.msv_core.verifier.regexp;

import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.util.StringPair;
import java.util.Hashtable;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
final class OptimizationTag {
    public static final int STRING_NOTCOMPUTED = -1;
    Expression attributePrunedExpression;
    int stringCareLevel = -1;
    final Map<Object, Object> simpleElementTokenResidual = new Hashtable();
    final Map<StringPair, Object> transitions = new Hashtable();

    public static final class OwnerAndCont {
        final Expression continuation;
        final ElementExp owner;

        public OwnerAndCont(ElementExp elementExp, Expression expression) {
            this.owner = elementExp;
            this.continuation = expression;
        }
    }
}
