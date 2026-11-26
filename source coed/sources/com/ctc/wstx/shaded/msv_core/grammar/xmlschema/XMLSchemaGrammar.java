package com.ctc.wstx.shaded.msv_core.grammar.xmlschema;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool;
import com.ctc.wstx.shaded.msv_core.grammar.Grammar;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class XMLSchemaGrammar implements Grammar {
    private static final long serialVersionUID = 1;
    protected final ExpressionPool pool;
    protected final Map<String, Object> schemata;
    public Expression topLevel;

    public XMLSchemaGrammar() {
        this(new ExpressionPool());
    }

    public XMLSchemaGrammar(ExpressionPool expressionPool) {
        this.schemata = new HashMap();
        this.pool = expressionPool;
    }

    public XMLSchemaSchema getByNamespace(String str) {
        return (XMLSchemaSchema) this.schemata.get(str);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.Grammar
    public final ExpressionPool getPool() {
        return this.pool;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.Grammar
    public final Expression getTopLevel() {
        return this.topLevel;
    }

    public Iterator<Object> iterateSchemas() {
        return this.schemata.values().iterator();
    }
}
