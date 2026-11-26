package com.ctc.wstx.shaded.msv_core.relaxns.grammar.relax;

import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.AttributesDecl;
import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.ElementDecl;
import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.SchemaProvider;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.Grammar;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.relax.AttPoolClause;
import com.ctc.wstx.shaded.msv_core.grammar.relax.ElementRules;
import com.ctc.wstx.shaded.msv_core.grammar.relax.HedgeRules;
import com.ctc.wstx.shaded.msv_core.grammar.relax.RELAXModule;
import com.ctc.wstx.shaded.msv_core.relaxns.grammar.DeclImpl;
import com.ctc.wstx.shaded.msv_core.relaxns.grammar.ExternalElementExp;
import com.ctc.wstx.shaded.msv_core.relaxns.verifier.IslandSchemaImpl;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import org.xml.sax.ErrorHandler;
import org.xml.sax.SAXException;

/* JADX INFO: loaded from: classes.dex */
public class RELAXIslandSchema extends IslandSchemaImpl {
    protected final RELAXModule module;
    protected Set<Expression> pendingAnyOtherElements;

    public RELAXIslandSchema(RELAXModule rELAXModule, Set<Expression> set) {
        this.module = rELAXModule;
        this.pendingAnyOtherElements = set;
        for (ReferenceExp referenceExp : rELAXModule.elementRules.getAll()) {
            if (((ElementRules) referenceExp).exported) {
                this.elementDecls.put(referenceExp.name, new DeclImpl(referenceExp));
            }
        }
        for (ReferenceExp referenceExp2 : rELAXModule.hedgeRules.getAll()) {
            if (((HedgeRules) referenceExp2).exported) {
                this.elementDecls.put(referenceExp2.name, new DeclImpl(referenceExp2));
            }
        }
        ExportedAttPoolGenerator exportedAttPoolGenerator = new ExportedAttPoolGenerator(rELAXModule.pool);
        for (ReferenceExp referenceExp3 : rELAXModule.attPools.getAll()) {
            if (((AttPoolClause) referenceExp3).exported) {
                Map<String, AttributesDecl> map = this.attributesDecls;
                String str = referenceExp3.name;
                map.put(str, new DeclImpl(str, exportedAttPoolGenerator.create(rELAXModule, referenceExp3.exp)));
            }
        }
    }

    private Expression createChoiceOfAllExportedRules(SchemaProvider schemaProvider) {
        Expression expressionCreateChoice = Expression.nullSet;
        Iterator itIterateNamespace = schemaProvider.iterateNamespace();
        while (itIterateNamespace.hasNext()) {
            String str = (String) itIterateNamespace.next();
            for (ElementDecl elementDecl : schemaProvider.getSchemaByNamespace(str).getElementDecls()) {
                expressionCreateChoice = this.module.pool.createChoice(expressionCreateChoice, new ExternalElementExp(this.module.pool, str, elementDecl.getName(), null));
            }
        }
        return expressionCreateChoice;
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema
    public void bind(SchemaProvider schemaProvider, ErrorHandler errorHandler) throws SAXException {
        Expression expressionCreateChoiceOfAllExportedRules = createChoiceOfAllExportedRules(schemaProvider);
        Iterator<Expression> it = this.pendingAnyOtherElements.iterator();
        while (it.hasNext()) {
            ((AnyOtherElementExp) it.next()).wrapUp(this.module, expressionCreateChoiceOfAllExportedRules, schemaProvider, errorHandler);
        }
        this.pendingAnyOtherElements = null;
        IslandSchemaImpl.Binder binder = new IslandSchemaImpl.Binder(schemaProvider, errorHandler, this.module.pool);
        bind(this.module.elementRules, binder);
        bind(this.module.hedgeRules, binder);
        bind(this.module.attPools, binder);
        bind(this.module.tags, binder);
    }

    @Override // com.ctc.wstx.shaded.msv_core.relaxns.verifier.IslandSchemaImpl
    public Grammar getGrammar() {
        return this.module;
    }
}
