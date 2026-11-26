package com.ctc.wstx.shaded.msv_core.relaxns.verifier;

import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema;
import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandVerifier;
import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.impl.AbstractSchemaProviderImpl;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool;
import com.ctc.wstx.shaded.msv_core.grammar.Grammar;
import com.ctc.wstx.shaded.msv_core.relaxns.grammar.DeclImpl;
import com.ctc.wstx.shaded.msv_core.relaxns.grammar.RELAXGrammar;
import com.ctc.wstx.shaded.msv_core.verifier.regexp.REDocumentDeclaration;
import java.util.Iterator;
import org.xml.sax.ErrorHandler;
import org.xml.sax.SAXException;
import org.xml.sax.SAXParseException;

/* JADX INFO: loaded from: classes.dex */
public class SchemaProviderImpl extends AbstractSchemaProviderImpl {
    private final ExpressionPool pool;
    private final DeclImpl[] topLevel;
    private final Expression topLevelExp;

    public static class ErrorHandlerFilter implements ErrorHandler {
        private final ErrorHandler core;
        boolean hadError = false;

        public ErrorHandlerFilter(ErrorHandler errorHandler) {
            this.core = errorHandler;
        }

        @Override // org.xml.sax.ErrorHandler
        public void error(SAXParseException sAXParseException) throws SAXException {
            this.core.error(sAXParseException);
            this.hadError = true;
        }

        @Override // org.xml.sax.ErrorHandler
        public void fatalError(SAXParseException sAXParseException) throws SAXException {
            error(sAXParseException);
        }

        @Override // org.xml.sax.ErrorHandler
        public void warning(SAXParseException sAXParseException) throws SAXException {
            this.core.warning(sAXParseException);
        }
    }

    public SchemaProviderImpl(RELAXGrammar rELAXGrammar) {
        this.pool = rELAXGrammar.pool;
        Expression expression = rELAXGrammar.topLevel;
        this.topLevelExp = expression;
        this.topLevel = new DeclImpl[]{new DeclImpl("##start", expression)};
        for (String str : rELAXGrammar.moduleMap.keySet()) {
            addSchema(str, (IslandSchema) rELAXGrammar.moduleMap.get(str));
        }
    }

    public static SchemaProviderImpl fromGrammar(Grammar grammar) {
        if (grammar instanceof RELAXGrammar) {
            return new SchemaProviderImpl((RELAXGrammar) grammar);
        }
        RELAXGrammar rELAXGrammar = new RELAXGrammar(grammar.getPool());
        rELAXGrammar.topLevel = grammar.getTopLevel();
        return new SchemaProviderImpl(rELAXGrammar);
    }

    public boolean bind(ErrorHandler errorHandler) {
        ErrorHandlerFilter errorHandlerFilter = new ErrorHandlerFilter(errorHandler);
        try {
            Iterator it = this.schemata.values().iterator();
            while (it.hasNext()) {
                ((IslandSchema) it.next()).bind(this, errorHandlerFilter);
            }
            return !errorHandlerFilter.hadError;
        } catch (SAXException unused) {
            return false;
        }
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.SchemaProvider
    public IslandVerifier createTopLevelVerifier() {
        return new TREXIslandVerifier(new RulesAcceptor(new REDocumentDeclaration(this.topLevelExp, this.pool), this.topLevel));
    }
}
