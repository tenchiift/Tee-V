package com.ctc.wstx.shaded.msv_core.relaxns.grammar.relax;

import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.ElementDecl;
import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.SchemaProvider;
import com.ctc.wstx.shaded.msv_core.grammar.ChoiceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.Grammar;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NamespaceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NotNameClass;
import java.util.Iterator;
import java.util.StringTokenizer;
import org.xml.sax.ErrorHandler;
import org.xml.sax.Locator;
import org.xml.sax.SAXException;
import org.xml.sax.SAXNotRecognizedException;
import org.xml.sax.SAXParseException;

/* JADX INFO: loaded from: classes.dex */
public class AnyOtherElementExp extends ElementExp implements ElementDecl {
    public final String excludeNamespace;
    public final String includeNamespace;
    public NameClass nameClass;
    public transient Locator source;

    public AnyOtherElementExp(Locator locator, String str, String str2) {
        super(Expression.nullSet, true);
        this.source = locator;
        this.includeNamespace = str;
        this.excludeNamespace = str2;
        if (str == null && str2 == null) {
            throw new IllegalArgumentException();
        }
        if (str != null && str2 != null) {
            throw new IllegalArgumentException();
        }
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.ElementDecl
    public boolean getFeature(String str) throws SAXNotRecognizedException {
        throw new SAXNotRecognizedException(str);
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.ElementDecl
    public String getName() {
        return "anyOtherElement:" + this.nameClass;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ElementExp, com.ctc.wstx.shaded.msv_core.grammar.NameClassAndExpression
    public NameClass getNameClass() {
        return this.nameClass;
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.ElementDecl
    public Object getProperty(String str) throws SAXNotRecognizedException {
        throw new SAXNotRecognizedException(str);
    }

    public void wrapUp(Grammar grammar, Expression expression, SchemaProvider schemaProvider, ErrorHandler errorHandler) throws SAXException {
        StringTokenizer stringTokenizer = this.includeNamespace != null ? new StringTokenizer(this.includeNamespace) : new StringTokenizer(this.excludeNamespace);
        NameClass notNameClass = null;
        while (stringTokenizer.hasMoreTokens()) {
            String strNextToken = stringTokenizer.nextToken();
            if (strNextToken.equals("##local")) {
                strNextToken = "";
            }
            if (schemaProvider.getSchemaByNamespace(strNextToken) != null) {
                errorHandler.warning(new SAXParseException(Localizer.localize(Localizer.WRN_ANYOTHER_NAMESPACE_IGNORED, strNextToken), this.source));
            } else {
                NamespaceNameClass namespaceNameClass = new NamespaceNameClass(strNextToken);
                notNameClass = notNameClass == null ? namespaceNameClass : new ChoiceNameClass(notNameClass, namespaceNameClass);
            }
        }
        if (this.excludeNamespace != null) {
            Iterator itIterateNamespace = schemaProvider.iterateNamespace();
            while (itIterateNamespace.hasNext()) {
                NamespaceNameClass namespaceNameClass2 = new NamespaceNameClass((String) itIterateNamespace.next());
                notNameClass = notNameClass == null ? namespaceNameClass2 : new ChoiceNameClass(notNameClass, namespaceNameClass2);
            }
            notNameClass = new NotNameClass(notNameClass);
        }
        this.nameClass = notNameClass;
        this.contentModel = grammar.getPool().createMixed(grammar.getPool().createZeroOrMore(grammar.getPool().createChoice(this, expression)));
    }
}
