package com.ctc.wstx.shaded.msv_core.relaxns.grammar;

import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.ElementDecl;
import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NamespaceNameClass;
import org.xml.sax.Locator;

/* JADX INFO: loaded from: classes.dex */
public class ExternalElementExp extends ElementExp {
    private final NamespaceNameClass nameClass;
    public final String namespaceURI;
    public ElementDecl rule;
    public final String ruleName;
    public transient Locator source;

    public ExternalElementExp(ExpressionPool expressionPool, String str, String str2, Locator locator) {
        super(Expression.nullSet, false);
        this.ruleName = str2;
        this.namespaceURI = str;
        NamespaceNameClass namespaceNameClass = new NamespaceNameClass(str);
        this.nameClass = namespaceNameClass;
        this.source = locator;
        this.contentModel = expressionPool.createZeroOrMore(expressionPool.createMixed(expressionPool.createChoice(expressionPool.createAttribute(namespaceNameClass), this)));
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ElementExp, com.ctc.wstx.shaded.msv_core.grammar.NameClassAndExpression
    public NameClass getNameClass() {
        return this.nameClass;
    }
}
