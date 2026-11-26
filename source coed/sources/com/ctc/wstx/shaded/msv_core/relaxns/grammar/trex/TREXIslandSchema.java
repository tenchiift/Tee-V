package com.ctc.wstx.shaded.msv_core.relaxns.grammar.trex;

import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.SchemaProvider;
import com.ctc.wstx.shaded.msv_core.grammar.Grammar;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.trex.TREXGrammar;
import com.ctc.wstx.shaded.msv_core.relaxns.grammar.DeclImpl;
import com.ctc.wstx.shaded.msv_core.relaxns.verifier.IslandSchemaImpl;
import org.xml.sax.ErrorHandler;

/* JADX INFO: loaded from: classes.dex */
public class TREXIslandSchema extends IslandSchemaImpl {
    protected final TREXGrammar grammar;

    public TREXIslandSchema(TREXGrammar tREXGrammar) {
        this.grammar = tREXGrammar;
        for (ReferenceExp referenceExp : tREXGrammar.namedPatterns.getAll()) {
            this.elementDecls.put(referenceExp.name, new DeclImpl(referenceExp));
        }
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema
    public void bind(SchemaProvider schemaProvider, ErrorHandler errorHandler) {
        bind(this.grammar.namedPatterns, new IslandSchemaImpl.Binder(schemaProvider, errorHandler, this.grammar.pool));
    }

    @Override // com.ctc.wstx.shaded.msv_core.relaxns.verifier.IslandSchemaImpl
    public Grammar getGrammar() {
        return this.grammar;
    }
}
