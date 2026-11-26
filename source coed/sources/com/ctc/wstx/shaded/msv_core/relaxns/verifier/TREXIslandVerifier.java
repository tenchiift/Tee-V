package com.ctc.wstx.shaded.msv_core.relaxns.verifier;

import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.Dispatcher;
import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.ElementDecl;
import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandVerifier;
import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.relaxns.grammar.ExternalElementExp;
import com.ctc.wstx.shaded.msv_core.relaxns.grammar.relax.AnyOtherElementExp;
import com.ctc.wstx.shaded.msv_core.verifier.Acceptor;
import com.ctc.wstx.shaded.msv_core.verifier.Verifier;
import com.ctc.wstx.shaded.msv_core.verifier.regexp.ComplexAcceptor;
import com.ctc.wstx.shaded.msv_core.verifier.regexp.REDocumentDeclaration;
import com.ctc.wstx.shaded.msv_core.verifier.regexp.SimpleAcceptor;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import java.util.Vector;
import org.xml.sax.Attributes;
import org.xml.sax.SAXException;

/* JADX INFO: loaded from: classes.dex */
class TREXIslandVerifier extends Verifier implements IslandVerifier {
    protected Dispatcher dispatcher;
    private String lastLocalName;
    private String lastNamaespaceUri;
    private String lastQName;
    protected final Map<ElementDecl, Expression> rule2exp;
    private Set<String> unparsedEntities;

    public TREXIslandVerifier(RulesAcceptor rulesAcceptor) {
        super(null, null);
        this.rule2exp = new HashMap();
        this.current = rulesAcceptor;
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandVerifier
    public void endChildIsland(String str, ElementDecl[] elementDeclArr) throws SAXException {
        int length = elementDeclArr.length;
        ElementExp[] elementExpArr = new ElementExp[length];
        for (int i10 = 0; i10 < elementDeclArr.length; i10++) {
            ElementExp elementExp = (ElementExp) this.rule2exp.get(elementDeclArr[i10]);
            elementExpArr[i10] = elementExp;
            if (elementExp == null) {
                throw new Error();
            }
        }
        Expression[] expressionArr = new Expression[length];
        for (int i11 = 0; i11 < length; i11++) {
            expressionArr[i11] = Expression.epsilon;
        }
        this.current = new ComplexAcceptor((REDocumentDeclaration) this.docDecl, elementDeclArr.length == 0 ? Expression.nullSet : Expression.epsilon, expressionArr, elementExpArr);
        super.endElement(this.lastNamaespaceUri, this.lastLocalName, this.lastQName);
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandVerifier
    public ElementDecl[] endIsland() {
        return ((RulesAcceptor) this.current).getSatisfiedElementDecls();
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.AbstractVerifier, com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext
    public boolean isUnparsedEntity(String str) {
        if (this.unparsedEntities == null) {
            this.unparsedEntities = new HashSet();
            int iCountUnparsedEntityDecls = this.dispatcher.countUnparsedEntityDecls();
            for (int i10 = 0; i10 < iCountUnparsedEntityDecls; i10++) {
                this.unparsedEntities.add(this.dispatcher.getUnparsedEntityDecl(i10).name);
            }
        }
        return this.unparsedEntities.contains(str);
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandVerifier
    public void setDispatcher(Dispatcher dispatcher) {
        this.dispatcher = dispatcher;
        this.errorHandler = new ErrorHandlerAdaptor(dispatcher);
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.Verifier, com.ctc.wstx.shaded.msv_core.verifier.AbstractVerifier, org.xml.sax.ContentHandler
    public void startElement(String str, String str2, String str3, Attributes attributes) throws SAXException {
        super.startElement(str, str2, str3, attributes);
        Acceptor acceptor = this.current;
        int i10 = 0;
        if (acceptor instanceof SimpleAcceptor) {
            ElementExp elementExp = ((SimpleAcceptor) acceptor).owner;
            if (elementExp instanceof ExternalElementExp) {
                switchToChildIsland(new ExternalElementExp[]{(ExternalElementExp) elementExp}, str, str2, str3, attributes);
                return;
            } else {
                if (elementExp instanceof AnyOtherElementExp) {
                    switchToAnyOtherElement(new AnyOtherElementExp[]{(AnyOtherElementExp) elementExp}, str, str2, str3, attributes);
                    return;
                }
                return;
            }
        }
        if (!(acceptor instanceof ComplexAcceptor)) {
            throw new Error();
        }
        ComplexAcceptor complexAcceptor = (ComplexAcceptor) acceptor;
        Vector vector = null;
        int i11 = 0;
        while (true) {
            ElementExp[] elementExpArr = complexAcceptor.owners;
            if (i11 >= elementExpArr.length) {
                break;
            }
            if (elementExpArr[i11] instanceof ExternalElementExp) {
                if (vector == null) {
                    vector = new Vector();
                }
                vector.add(complexAcceptor.owners[i11]);
            }
            i11++;
        }
        if (vector != null) {
            ExternalElementExp[] externalElementExpArr = new ExternalElementExp[vector.size()];
            vector.toArray(externalElementExpArr);
            switchToChildIsland(externalElementExpArr, str, str2, str3, attributes);
            return;
        }
        while (true) {
            ElementExp[] elementExpArr2 = complexAcceptor.owners;
            if (i10 >= elementExpArr2.length) {
                break;
            }
            if (elementExpArr2[i10] instanceof AnyOtherElementExp) {
                if (vector == null) {
                    vector = new Vector();
                }
                vector.add(complexAcceptor.owners[i10]);
            }
            i10++;
        }
        if (vector != null) {
            AnyOtherElementExp[] anyOtherElementExpArr = new AnyOtherElementExp[vector.size()];
            vector.toArray(anyOtherElementExpArr);
            switchToAnyOtherElement(anyOtherElementExpArr, str, str2, str3, attributes);
        }
    }

    public void switchToAnyOtherElement(AnyOtherElementExp[] anyOtherElementExpArr, String str, String str2, String str3, Attributes attributes) throws SAXException {
        for (AnyOtherElementExp anyOtherElementExp : anyOtherElementExpArr) {
            this.rule2exp.put(anyOtherElementExp, anyOtherElementExp);
        }
        AnyOtherElementVerifier anyOtherElementVerifier = new AnyOtherElementVerifier(anyOtherElementExpArr);
        this.dispatcher.switchVerifier(anyOtherElementVerifier);
        this.lastNamaespaceUri = str;
        this.lastLocalName = str2;
        this.lastQName = str3;
        anyOtherElementVerifier.startElement(str, str2, str3, attributes);
    }

    public void switchToChildIsland(ExternalElementExp[] externalElementExpArr, String str, String str2, String str3, Attributes attributes) throws SAXException {
        this.lastNamaespaceUri = str;
        this.lastLocalName = str2;
        this.lastQName = str3;
        int length = externalElementExpArr.length;
        ElementDecl[] elementDeclArr = new ElementDecl[length];
        for (int i10 = 0; i10 < externalElementExpArr.length; i10++) {
            ElementDecl elementDecl = externalElementExpArr[i10].rule;
            elementDeclArr[i10] = elementDecl;
            this.rule2exp.put(elementDecl, externalElementExpArr[i10]);
        }
        if (this.rule2exp.size() != length) {
            throw new Error();
        }
        IslandVerifier islandVerifierCreateNewVerifier = this.dispatcher.getSchemaProvider().getSchemaByNamespace(str).createNewVerifier(str, elementDeclArr);
        this.dispatcher.switchVerifier(islandVerifierCreateNewVerifier);
        islandVerifierCreateNewVerifier.startElement(str, str2, str3, attributes);
    }
}
