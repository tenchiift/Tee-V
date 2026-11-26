package com.ctc.wstx.shaded.msv_core.reader.xmlschema;

import androidx.mediarouter.media.x;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceContainer;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.trex.ElementPattern;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.ElementDeclExp;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.State;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public class AnyElementState extends AnyState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.AnyState
    public Expression createExpression(final String str, final String str2) {
        final XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        final XMLSchemaSchema xMLSchemaSchema = xMLSchemaReader.currentSchema;
        if (!str2.equals("skip")) {
            final ReferenceExp referenceExp = new ReferenceExp(x.d("any(", str2, ":", str, ")"));
            xMLSchemaReader.addBackPatchJob(new GrammarReader.BackPatch() { // from class: com.ctc.wstx.shaded.msv_core.reader.xmlschema.AnyElementState.1
                @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReader.BackPatch
                public State getOwnerState() {
                    return AnyElementState.this;
                }

                @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReader.BackPatch
                public void patch() {
                    if (!str2.equals("lax") && !str2.equals("strict")) {
                        xMLSchemaReader.reportError(GrammarReader.ERR_BAD_ATTRIBUTE_VALUE, "processContents", str2);
                        referenceExp.exp = Expression.nullSet;
                        return;
                    }
                    referenceExp.exp = Expression.nullSet;
                    NameClass nameClass = AnyElementState.this.getNameClass(str, xMLSchemaSchema);
                    Iterator<Object> itIterateSchemas = xMLSchemaReader.grammar.iterateSchemas();
                    while (itIterateSchemas.hasNext()) {
                        XMLSchemaSchema xMLSchemaSchema2 = (XMLSchemaSchema) itIterateSchemas.next();
                        if (nameClass.accepts(xMLSchemaSchema2.targetNamespace, "*")) {
                            ReferenceExp referenceExp2 = referenceExp;
                            referenceExp2.exp = xMLSchemaReader.pool.createChoice(referenceExp2.exp, xMLSchemaSchema2.topLevel);
                        }
                    }
                    if (str2.equals("lax")) {
                        NameClass nameClassCreateLaxNameClass = AnyElementState.this.createLaxNameClass(nameClass, new XMLSchemaReader.RefResolver() { // from class: com.ctc.wstx.shaded.msv_core.reader.xmlschema.AnyElementState.1.1
                            @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader.RefResolver
                            public ReferenceContainer get(XMLSchemaSchema xMLSchemaSchema3) {
                                return xMLSchemaSchema3.elementDecls;
                            }
                        });
                        ReferenceExp referenceExp3 = referenceExp;
                        ExpressionPool expressionPool = xMLSchemaReader.pool;
                        ExpressionPool expressionPool2 = xMLSchemaReader.pool;
                        referenceExp3.exp = expressionPool.createChoice(new ElementPattern(nameClassCreateLaxNameClass, expressionPool2.createMixed(expressionPool2.createZeroOrMore(expressionPool2.createChoice(expressionPool2.createAttribute(NameClass.ALL), referenceExp)))), referenceExp.exp);
                    }
                }
            });
            referenceExp.exp = Expression.nullSet;
            return referenceExp;
        }
        NameClass nameClass = getNameClass(str, xMLSchemaSchema);
        ElementPattern elementPattern = new ElementPattern(nameClass, Expression.nullSet);
        ExpressionPool expressionPool = xMLSchemaReader.pool;
        elementPattern.contentModel = expressionPool.createMixed(expressionPool.createZeroOrMore(expressionPool.createChoice(elementPattern, expressionPool.createAttribute(nameClass))));
        return elementPattern;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.AnyState
    public NameClass getNameClassFrom(ReferenceExp referenceExp) {
        return ((ElementDeclExp) referenceExp).getElementExp().getNameClass();
    }
}
