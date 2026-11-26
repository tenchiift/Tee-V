package com.ctc.wstx.shaded.msv_core.verifier.regexp;

import a9.a;
import androidx.appcompat.app.q;
import com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype;
import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv_core.driver.textui.Debug;
import com.ctc.wstx.shaded.msv_core.grammar.AttributeExp;
import com.ctc.wstx.shaded.msv_core.grammar.ChoiceExp;
import com.ctc.wstx.shaded.msv_core.grammar.DataOrValueExp;
import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.IDContextProvider;
import com.ctc.wstx.shaded.msv_core.grammar.IDContextProvider2;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NamespaceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NotNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.SimpleNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.ValueExp;
import com.ctc.wstx.shaded.msv_core.grammar.relax.NoneType;
import com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionPrinter;
import com.ctc.wstx.shaded.msv_core.grammar.util.IDContextProviderWrapper;
import com.ctc.wstx.shaded.msv_core.util.DatatypeRef;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import com.ctc.wstx.shaded.msv_core.util.StringRef;
import com.ctc.wstx.shaded.msv_core.verifier.Acceptor;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.Vector;

/* JADX INFO: loaded from: classes.dex */
public abstract class ExpressionAcceptor implements Acceptor {
    protected final REDocumentDeclaration docDecl;
    private Expression expression;
    protected final boolean ignoreUndeclaredAttributes;

    public ExpressionAcceptor(REDocumentDeclaration rEDocumentDeclaration, Expression expression, boolean z10) {
        this.docDecl = rEDocumentDeclaration;
        this.expression = expression;
        this.ignoreUndeclaredAttributes = z10;
    }

    private String concatenateMessages(List<String> list, boolean z10, String str, String str2) {
        String strLocalizeMessage = this.docDecl.localizeMessage(str, (Object[]) null);
        Collections.sort(list, new Comparator<String>() { // from class: com.ctc.wstx.shaded.msv_core.verifier.regexp.ExpressionAcceptor.1
            @Override // java.util.Comparator
            public int compare(String str3, String str4) {
                return str3.compareTo(str4);
            }
        });
        String string = "";
        for (int i10 = 0; i10 < list.size(); i10++) {
            if (string.length() != 0) {
                string = a.d(string, strLocalizeMessage);
            }
            StringBuilder sbD = q.d(string);
            sbD.append(list.get(i10));
            string = sbD.toString();
        }
        if (!z10) {
            return string;
        }
        StringBuilder sbD2 = q.d(string);
        sbD2.append(this.docDecl.localizeMessage(str2, (Object[]) null));
        return sbD2.toString();
    }

    private String concatenateMessages(Set<String> set, boolean z10, String str, String str2) {
        return concatenateMessages(new Vector(set), z10, str, str2);
    }

    private final Acceptor createRecoveryAcceptors() {
        CombinedChildContentExpCreator.ExpressionPair expressionPair = this.docDecl.cccec.get(this.expression, null, false);
        Expression expressionCreateChoice = this.docDecl.pool.createChoice(this.expression, this.docDecl.resCalc.calcResidual(this.expression, AnyElementToken.theInstance));
        Expression expression = expressionPair.content;
        if (Debug.debug) {
            System.out.println("content model of recovery acceptor:" + ExpressionPrinter.printContentModel(expression));
            System.out.println("continuation of recovery acceptor:" + ExpressionPrinter.printSmallest(expressionCreateChoice));
        }
        return createAcceptor(expression, expressionCreateChoice, null, 0);
    }

    private String diagnoseBadAttributeValue(AttributeRecoveryToken attributeRecoveryToken) {
        Object failedExp = attributeRecoveryToken.getFailedExp();
        if (failedExp instanceof DataOrValueExp) {
            DataOrValueExp dataOrValueExp = (DataOrValueExp) failedExp;
            if (dataOrValueExp.getType() == NoneType.theInstance) {
                return this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_UNDECLARED_ATTRIBUTE, attributeRecoveryToken.qName);
            }
            String diagnosisFromTypedString = getDiagnosisFromTypedString(dataOrValueExp, attributeRecoveryToken.value);
            if (diagnosisFromTypedString == null) {
                return null;
            }
            return this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_BAD_ATTRIBUTE_VALUE_DATATYPE, attributeRecoveryToken.qName, diagnosisFromTypedString);
        }
        if (!(failedExp instanceof ChoiceExp)) {
            return null;
        }
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        boolean z10 = false;
        for (Expression expression : ((ChoiceExp) failedExp).getChildren()) {
            if (expression instanceof ValueExp) {
                linkedHashSet.add(((ValueExp) expression).value.toString());
            } else {
                z10 = true;
            }
        }
        if (linkedHashSet.size() == 0) {
            return null;
        }
        return this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_BAD_ATTRIBUTE_VALUE_WRAPUP, attributeRecoveryToken.qName, concatenateMessages(linkedHashSet, z10, REDocumentDeclaration.DIAG_BAD_ATTRIBUTE_VALUE_SEPARATOR, REDocumentDeclaration.DIAG_BAD_ATTRIBUTE_VALUE_MORE));
    }

    /* JADX WARN: Code duplicated, block: B:29:0x00a0  */
    private String diagnoseBadTagName(StartTagInfo startTagInfo) {
        CombinedChildContentExpCreator combinedChildContentExpCreator = this.docDecl.cccec;
        if (combinedChildContentExpCreator.get(this.expression, startTagInfo, false).content == Expression.nullSet) {
            return this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_ELEMENT_NOT_ALLOWED, startTagInfo.qName);
        }
        if (combinedChildContentExpCreator.isComplex()) {
            return null;
        }
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        ElementExp[] matchedElements = combinedChildContentExpCreator.getMatchedElements();
        int iNumMatchedElements = combinedChildContentExpCreator.numMatchedElements();
        String str = null;
        boolean z10 = false;
        for (int i10 = 0; i10 < iNumMatchedElements; i10++) {
            if (matchedElements[i10].contentModel.getExpandedExp(this.docDecl.pool) != Expression.nullSet) {
                NameClass nameClass = matchedElements[i10].getNameClass();
                if (nameClass instanceof SimpleNameClass) {
                    SimpleNameClass simpleNameClass = (SimpleNameClass) nameClass;
                    if (simpleNameClass.localName.equals(startTagInfo.localName)) {
                        str = simpleNameClass.namespaceURI;
                    }
                    linkedHashSet.add(this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_SIMPLE_NAMECLASS, nameClass.toString()));
                } else if (nameClass instanceof NamespaceNameClass) {
                    linkedHashSet.add(this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_NAMESPACE_NAMECLASS, ((NamespaceNameClass) nameClass).namespaceURI));
                } else if (nameClass instanceof NotNameClass) {
                    NameClass nameClass2 = ((NotNameClass) nameClass).child;
                    if (nameClass2 instanceof NamespaceNameClass) {
                        linkedHashSet.add(this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_NOT_NAMESPACE_NAMECLASS, ((NamespaceNameClass) nameClass2).namespaceURI));
                    } else {
                        z10 = true;
                    }
                } else {
                    z10 = true;
                }
            }
        }
        if (linkedHashSet.size() == 0) {
            return null;
        }
        if (str != null) {
            return linkedHashSet.size() == 1 ? this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_BAD_TAGNAME_WRONG_NAMESPACE, startTagInfo.localName, str) : this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_BAD_TAGNAME_PROBABLY_WRONG_NAMESPACE, startTagInfo.localName, str);
        }
        return this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_BAD_TAGNAME_WRAPUP, startTagInfo.qName, concatenateMessages(linkedHashSet, z10, REDocumentDeclaration.DIAG_BAD_TAGNAME_SEPARATOR, REDocumentDeclaration.DIAG_BAD_TAGNAME_MORE));
    }

    private String diagnoseMissingAttribute(StartTagInfo startTagInfo) {
        Expression expressionVisit = this.expression.visit(this.docDecl.attPicker);
        if (expressionVisit.isEpsilonReducible()) {
            throw new Error();
        }
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        boolean z10 = false;
        while (expressionVisit instanceof ChoiceExp) {
            ChoiceExp choiceExp = (ChoiceExp) expressionVisit;
            NameClass nameClass = ((AttributeExp) choiceExp.exp2).nameClass;
            if (nameClass instanceof SimpleNameClass) {
                linkedHashSet.add(nameClass.toString());
            } else {
                z10 = true;
            }
            expressionVisit = choiceExp.exp1;
        }
        if (expressionVisit == Expression.nullSet) {
            return null;
        }
        if (!(expressionVisit instanceof AttributeExp)) {
            throw new Error(expressionVisit.toString());
        }
        NameClass nameClass2 = ((AttributeExp) expressionVisit).nameClass;
        if (nameClass2 instanceof SimpleNameClass) {
            linkedHashSet.add(nameClass2.toString());
        } else {
            z10 = true;
        }
        if (linkedHashSet.size() == 0) {
            return null;
        }
        return (linkedHashSet.size() != 1 || z10) ? this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_MISSING_ATTRIBUTE_WRAPUP, startTagInfo.qName, concatenateMessages(linkedHashSet, z10, REDocumentDeclaration.DIAG_MISSING_ATTRIBUTE_SEPARATOR, REDocumentDeclaration.DIAG_MISSING_ATTRIBUTE_MORE)) : this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_MISSING_ATTRIBUTE_SIMPLE, startTagInfo.qName, linkedHashSet.iterator().next());
    }

    private String diagnoseUnexpectedLiteral(StringToken stringToken) {
        StringRecoveryToken stringRecoveryToken = new StringRecoveryToken(stringToken);
        Expression expressionCalcResidual = this.docDecl.resCalc.calcResidual(this.expression, stringRecoveryToken);
        if (expressionCalcResidual == Expression.nullSet) {
            return this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_STRING_NOT_ALLOWED, stringToken.literal.trim());
        }
        this.expression = this.docDecl.pool.createChoice(this.expression, expressionCalcResidual);
        if (stringRecoveryToken.failedExps.size() == 1) {
            DataOrValueExp dataOrValueExp = (DataOrValueExp) stringRecoveryToken.failedExps.iterator().next();
            try {
                dataOrValueExp.getType().checkValid(stringRecoveryToken.literal, stringRecoveryToken.context);
                if (dataOrValueExp instanceof ValueExp) {
                    ValueExp valueExp = (ValueExp) dataOrValueExp;
                    Datatype datatype = valueExp.dt;
                    if (!datatype.sameValue(valueExp.value, datatype.createValue(stringRecoveryToken.literal, stringRecoveryToken.context))) {
                        return this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_BAD_LITERAL_INCORRECT_VALUE, valueExp.value.toString(), stringToken.literal.trim());
                    }
                }
                return null;
            } catch (DatatypeException e10) {
                return e10.getMessage() != null ? e10.getMessage() : this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_BAD_LITERAL_GENERIC, stringToken.literal.trim());
            }
        }
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        Iterator<Object> it = stringRecoveryToken.failedExps.iterator();
        boolean z10 = false;
        while (it.hasNext()) {
            DataOrValueExp dataOrValueExp2 = (DataOrValueExp) it.next();
            if (dataOrValueExp2 instanceof ValueExp) {
                linkedHashSet.add(((ValueExp) dataOrValueExp2).value.toString());
            } else {
                z10 = true;
            }
        }
        if (linkedHashSet.size() == 0) {
            return null;
        }
        return this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_BAD_LITERAL_WRAPUP, concatenateMessages(linkedHashSet, z10, REDocumentDeclaration.DIAG_BAD_LITERAL_SEPARATOR, REDocumentDeclaration.DIAG_BAD_LITERAL_MORE), stringToken.literal.trim());
    }

    private String getDiagnosisFromTypedString(DataOrValueExp dataOrValueExp, StringToken stringToken) {
        try {
            dataOrValueExp.getType().checkValid(stringToken.literal, stringToken.context);
            return null;
        } catch (DatatypeException e10) {
            return e10.getMessage();
        }
    }

    public abstract Acceptor createAcceptor(Expression expression, Expression expression2, ElementExp[] elementExpArr, int i10);

    @Override // com.ctc.wstx.shaded.msv_core.verifier.Acceptor
    public Acceptor createChildAcceptor(StartTagInfo startTagInfo, StringRef stringRef) {
        CombinedChildContentExpCreator combinedChildContentExpCreator = this.docDecl.cccec;
        CombinedChildContentExpCreator.ExpressionPair expressionPair = combinedChildContentExpCreator.get(this.expression, startTagInfo);
        if (expressionPair.content == Expression.nullSet) {
            if (stringRef == null) {
                return null;
            }
            String strDiagnoseBadTagName = diagnoseBadTagName(startTagInfo);
            stringRef.str = strDiagnoseBadTagName;
            if (strDiagnoseBadTagName == null) {
                stringRef.str = this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_BAD_TAGNAME_GENERIC, startTagInfo.qName);
            }
            return createRecoveryAcceptors();
        }
        if (Debug.debug) {
            System.out.println("accept start tag <" + startTagInfo.qName + ">. combined content pattern is");
            System.out.println(ExpressionPrinter.printContentModel(expressionPair.content));
            if (expressionPair.continuation != null) {
                System.out.println("continuation is:\n" + ExpressionPrinter.printContentModel(expressionPair.continuation));
            } else {
                System.out.println("no continuation");
            }
        }
        return createAcceptor(expressionPair.content, expressionPair.continuation, combinedChildContentExpCreator.getMatchedElements(), combinedChildContentExpCreator.numMatchedElements());
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0065  */
    public String diagnoseUncompletedContent() {
        CombinedChildContentExpCreator combinedChildContentExpCreator = this.docDecl.cccec;
        combinedChildContentExpCreator.get(this.expression, null, false);
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        ElementExp[] matchedElements = combinedChildContentExpCreator.getMatchedElements();
        int iNumMatchedElements = combinedChildContentExpCreator.numMatchedElements();
        boolean z10 = false;
        for (int i10 = 0; i10 < iNumMatchedElements; i10++) {
            NameClass nameClass = matchedElements[i10].getNameClass();
            if (nameClass instanceof SimpleNameClass) {
                linkedHashSet.add(this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_SIMPLE_NAMECLASS, nameClass.toString()));
            } else if (nameClass instanceof NamespaceNameClass) {
                linkedHashSet.add(this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_NAMESPACE_NAMECLASS, ((NamespaceNameClass) nameClass).namespaceURI));
            } else if (nameClass instanceof NotNameClass) {
                NameClass nameClass2 = ((NotNameClass) nameClass).child;
                if (nameClass2 instanceof NamespaceNameClass) {
                    linkedHashSet.add(this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_NOT_NAMESPACE_NAMECLASS, ((NamespaceNameClass) nameClass2).namespaceURI));
                } else {
                    z10 = true;
                }
            } else {
                z10 = true;
            }
        }
        if (linkedHashSet.size() == 0) {
            return null;
        }
        return this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_UNCOMPLETED_CONTENT_WRAPUP, null, concatenateMessages(linkedHashSet, z10, REDocumentDeclaration.DIAG_UNCOMPLETED_CONTENT_SEPARATOR, REDocumentDeclaration.DIAG_UNCOMPLETED_CONTENT_MORE));
    }

    public Expression getExpression() {
        return this.expression;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.Acceptor
    public int getStringCareLevel() {
        Expression expression = this.expression;
        OptimizationTag optimizationTag = (OptimizationTag) expression.verifierTag;
        if (optimizationTag == null) {
            optimizationTag = new OptimizationTag();
            expression.verifierTag = optimizationTag;
        }
        if (optimizationTag.stringCareLevel == -1) {
            optimizationTag.stringCareLevel = StringCareLevelCalculator.calc(this.expression);
        }
        return optimizationTag.stringCareLevel;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.Acceptor
    public boolean isAcceptState(StringRef stringRef) {
        if (stringRef == null) {
            return this.expression.isEpsilonReducible();
        }
        if (this.expression.isEpsilonReducible()) {
            return true;
        }
        stringRef.str = diagnoseUncompletedContent();
        return false;
    }

    public boolean onAttribute(AttributeToken attributeToken, StringRef stringRef) {
        Expression expressionFeed = this.docDecl.attFeeder.feed(this.expression, attributeToken, this.ignoreUndeclaredAttributes);
        Expression expression = Expression.nullSet;
        if (expressionFeed != expression) {
            this.expression = expressionFeed;
            if (Debug.debug) {
                System.out.println("-- residual after :" + ExpressionPrinter.printContentModel(expressionFeed));
            }
            return true;
        }
        if (stringRef == null) {
            return false;
        }
        AttributeRecoveryToken attributeRecoveryTokenCreateRecoveryAttToken = attributeToken.createRecoveryAttToken();
        Expression expressionFeed2 = this.docDecl.attFeeder.feed(this.expression, attributeRecoveryTokenCreateRecoveryAttToken, this.ignoreUndeclaredAttributes);
        if (expressionFeed2 == expression) {
            if (this.expression == expression) {
                stringRef.str = this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_CONTENT_MODEL_IS_NULLSET, (Object[]) null);
            } else {
                stringRef.str = this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_UNDECLARED_ATTRIBUTE, attributeToken.qName);
            }
            return true;
        }
        String strDiagnoseBadAttributeValue = diagnoseBadAttributeValue(attributeRecoveryTokenCreateRecoveryAttToken);
        stringRef.str = strDiagnoseBadAttributeValue;
        if (strDiagnoseBadAttributeValue == null) {
            stringRef.str = this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_BAD_ATTRIBUTE_VALUE_GENERIC, attributeToken.qName);
        }
        this.expression = expressionFeed2;
        return true;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.Acceptor
    public final boolean onAttribute(String str, String str2, String str3, String str4, IDContextProvider iDContextProvider, StringRef stringRef, DatatypeRef datatypeRef) {
        return onAttribute2(str, str2, str3, str4, IDContextProviderWrapper.create(iDContextProvider), stringRef, datatypeRef);
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.Acceptor
    public final boolean onAttribute2(String str, String str2, String str3, String str4, IDContextProvider2 iDContextProvider2, StringRef stringRef, DatatypeRef datatypeRef) {
        REDocumentDeclaration rEDocumentDeclaration = this.docDecl;
        rEDocumentDeclaration.attToken.reinit(str, str2, str3, new StringToken(rEDocumentDeclaration, str4, iDContextProvider2, datatypeRef));
        return onAttribute(this.docDecl.attToken, stringRef);
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.Acceptor
    public boolean onEndAttributes(StartTagInfo startTagInfo, StringRef stringRef) {
        Expression expressionPrune = this.docDecl.attPruner.prune(this.expression);
        Expression expression = Expression.nullSet;
        if (expressionPrune != expression) {
            this.expression = expressionPrune;
            return true;
        }
        if (stringRef == null) {
            return false;
        }
        if (this.expression == expression) {
            stringRef.str = this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_CONTENT_MODEL_IS_NULLSET, (Object[]) null);
        } else {
            String strDiagnoseMissingAttribute = diagnoseMissingAttribute(startTagInfo);
            stringRef.str = strDiagnoseMissingAttribute;
            if (strDiagnoseMissingAttribute == null) {
                stringRef.str = this.docDecl.localizeMessage(REDocumentDeclaration.DIAG_MISSING_ATTRIBUTE_GENERIC, startTagInfo.qName);
            }
        }
        this.expression = this.expression.visit(this.docDecl.attRemover);
        return true;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.Acceptor
    public final boolean onText(String str, IDContextProvider iDContextProvider, StringRef stringRef, DatatypeRef datatypeRef) {
        return onText2(str, IDContextProviderWrapper.create(iDContextProvider), stringRef, datatypeRef);
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.Acceptor
    public boolean onText2(String str, IDContextProvider2 iDContextProvider2, StringRef stringRef, DatatypeRef datatypeRef) {
        return stepForward(new StringToken(this.docDecl, str, iDContextProvider2, datatypeRef), stringRef);
    }

    public boolean stepForward(Token token, StringRef stringRef) {
        Expression expressionCalcResidual = this.docDecl.resCalc.calcResidual(this.expression, token);
        if (Debug.debug) {
            System.out.println("residual of stepForward(" + token + ")");
            System.out.print(ExpressionPrinter.printContentModel(this.expression));
            System.out.print("   ->   ");
            System.out.println(ExpressionPrinter.printContentModel(expressionCalcResidual));
        }
        if (expressionCalcResidual != Expression.nullSet) {
            this.expression = expressionCalcResidual;
            return true;
        }
        if (stringRef == null || !(token instanceof StringToken)) {
            return false;
        }
        stringRef.str = diagnoseUnexpectedLiteral((StringToken) token);
        return false;
    }

    public final boolean stepForwardByContinuation(Expression expression, StringRef stringRef) {
        if (expression == Expression.nullSet) {
            return false;
        }
        if (Debug.debug) {
            System.out.println("stepForwardByCont. :  " + ExpressionPrinter.printContentModel(expression));
        }
        this.expression = expression;
        return true;
    }
}
