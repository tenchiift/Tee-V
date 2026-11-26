package com.ctc.wstx.shaded.msv_core.relaxns.reader;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.reader.ExpressionOwner;
import com.ctc.wstx.shaded.msv_core.reader.SimpleState;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.relaxns.grammar.RELAXGrammar;
import com.ctc.wstx.shaded.msv_core.relaxns.verifier.IslandSchemaImpl;
import com.ctc.wstx.shaded.msv_core.relaxns.verifier.SchemaProviderImpl;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;

/* JADX INFO: loaded from: classes.dex */
public class RootGrammarState extends SimpleState implements ExpressionOwner {
    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        if (startTagInfo.localName.equals("grammar")) {
            return new GrammarState();
        }
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public void endSelf() {
        RELAXNSReader rELAXNSReader = (RELAXNSReader) this.reader;
        SchemaProviderImpl schemaProviderImpl = new SchemaProviderImpl(rELAXNSReader.grammar);
        rELAXNSReader.schemaProvider = schemaProviderImpl;
        if (rELAXNSReader.controller.hadError()) {
            return;
        }
        if (!schemaProviderImpl.bind(rELAXNSReader.controller)) {
            rELAXNSReader.controller.setErrorFlag();
        }
        RELAXGrammar rELAXGrammar = rELAXNSReader.grammar;
        Expression expression = rELAXGrammar.topLevel;
        if (expression != null) {
            rELAXGrammar.topLevel = expression.visit(new IslandSchemaImpl.Binder(schemaProviderImpl, rELAXNSReader.controller, rELAXNSReader.pool));
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionOwner
    public final void onEndChild(Expression expression) {
    }
}
