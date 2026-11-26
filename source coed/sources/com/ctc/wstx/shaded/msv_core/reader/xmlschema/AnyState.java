package com.ctc.wstx.shaded.msv_core.reader.xmlschema;

import com.ctc.wstx.shaded.msv_core.grammar.ChoiceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.DifferenceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NamespaceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NotNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.SimpleNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.LaxDefaultNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema;
import com.ctc.wstx.shaded.msv_core.reader.ExpressionWithoutChildState;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import java.util.Iterator;
import java.util.StringTokenizer;

/* JADX INFO: loaded from: classes.dex */
public abstract class AnyState extends ExpressionWithoutChildState {
    public abstract Expression createExpression(String str, String str2);

    public NameClass createLaxNameClass(NameClass nameClass, XMLSchemaReader.RefResolver refResolver) {
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        LaxDefaultNameClass laxDefaultNameClass = new LaxDefaultNameClass(nameClass);
        Iterator<Object> itIterateSchemas = xMLSchemaReader.grammar.iterateSchemas();
        while (itIterateSchemas.hasNext()) {
            XMLSchemaSchema xMLSchemaSchema = (XMLSchemaSchema) itIterateSchemas.next();
            if (nameClass.accepts(xMLSchemaSchema.targetNamespace, "*")) {
                for (ReferenceExp referenceExp : refResolver.get(xMLSchemaSchema).getAll()) {
                    NameClass nameClassFrom = getNameClassFrom(referenceExp);
                    if (!(nameClassFrom instanceof SimpleNameClass)) {
                        throw new Error();
                    }
                    SimpleNameClass simpleNameClass = (SimpleNameClass) nameClassFrom;
                    laxDefaultNameClass.addName(simpleNameClass.namespaceURI, simpleNameClass.localName);
                }
            }
        }
        return new DifferenceNameClass(laxDefaultNameClass, new NotNameClass(nameClass));
    }

    public NameClass getNameClass(String str, XMLSchemaSchema xMLSchemaSchema) {
        NamespaceNameClass namespaceNameClass;
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        String strTrim = str.trim();
        if (strTrim.equals("##any")) {
            return NameClass.ALL;
        }
        if (strTrim.equals("##other")) {
            return new NotNameClass(new ChoiceNameClass(new NamespaceNameClass(xMLSchemaSchema.targetNamespace), new NamespaceNameClass("")));
        }
        StringTokenizer stringTokenizer = new StringTokenizer(strTrim);
        NameClass choiceNameClass = null;
        while (stringTokenizer.hasMoreTokens()) {
            String strNextToken = stringTokenizer.nextToken();
            if (strNextToken.equals("##targetNamespace")) {
                namespaceNameClass = new NamespaceNameClass(xMLSchemaSchema.targetNamespace);
            } else {
                namespaceNameClass = strNextToken.equals("##local") ? new NamespaceNameClass("") : new NamespaceNameClass(strNextToken);
            }
            choiceNameClass = choiceNameClass == null ? namespaceNameClass : new ChoiceNameClass(choiceNameClass, namespaceNameClass);
        }
        if (choiceNameClass != null) {
            return choiceNameClass;
        }
        xMLSchemaReader.reportError(GrammarReader.ERR_BAD_ATTRIBUTE_VALUE, "namespace", strTrim);
        return NameClass.ALL;
    }

    public abstract NameClass getNameClassFrom(ReferenceExp referenceExp);

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionState
    public final Expression makeExpression() {
        return createExpression(this.startTag.getDefaultedAttribute("namespace", "##any"), this.startTag.getDefaultedAttribute("processContents", "strict"));
    }
}
