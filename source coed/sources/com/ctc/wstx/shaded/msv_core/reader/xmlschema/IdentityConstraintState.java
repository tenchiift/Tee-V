package com.ctc.wstx.shaded.msv_core.reader.xmlschema;

import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NamespaceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.SimpleNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.Field;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.IdentityConstraint;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.KeyConstraint;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.KeyRefConstraint;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.UniqueConstraint;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XPath;
import com.ctc.wstx.shaded.msv_core.reader.ChildlessState;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.SimpleState;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.StringTokenizer;
import java.util.Vector;
import org.xml.sax.Locator;

/* JADX INFO: loaded from: classes.dex */
public class IdentityConstraintState extends SimpleState {
    protected final Vector<Field> fields = new Vector<>();
    protected XPath[] selector;

    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        if (startTagInfo.localName.equals("selector")) {
            String attribute = startTagInfo.getAttribute("xpath");
            if (attribute != null) {
                this.selector = parseSelector(attribute);
            } else {
                this.reader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, "selector", "xpath");
                this.selector = new XPath[0];
            }
            return new ChildlessState();
        }
        if (!startTagInfo.localName.equals("field")) {
            return null;
        }
        String attribute2 = startTagInfo.getAttribute("xpath");
        if (attribute2 != null) {
            this.fields.add(parseField(attribute2));
        } else {
            this.reader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, "field", "xpath");
        }
        return new ChildlessState();
    }

    /* JADX WARN: Code duplicated, block: B:26:0x00a2  */
    /* JADX WARN: Code duplicated, block: B:27:0x00bb  */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public void createIdentityConstraint() {
        IdentityConstraintState identityConstraintState;
        IdentityConstraint uniqueConstraint;
        IdentityConstraint identityConstraint;
        final XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        String attribute = this.startTag.getAttribute("name");
        if (attribute == null) {
            xMLSchemaReader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, this.startTag.localName, "name");
            return;
        }
        Vector<Field> vector = this.fields;
        Field[] fieldArr = (Field[]) vector.toArray(new Field[vector.size()]);
        if (!this.startTag.localName.equals("key")) {
            if (this.startTag.localName.equals("unique")) {
                uniqueConstraint = new UniqueConstraint(xMLSchemaReader.currentSchema.targetNamespace, attribute, this.selector, fieldArr);
            } else {
                if (!this.startTag.localName.equals("keyref")) {
                    throw new Error();
                }
                final String attribute2 = this.startTag.getAttribute("refer");
                if (attribute2 == null) {
                    xMLSchemaReader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, this.startTag.localName, "refer");
                    return;
                }
                final String[] strArrSplitQName = xMLSchemaReader.splitQName(attribute2);
                if (strArrSplitQName == null) {
                    xMLSchemaReader.reportError(XMLSchemaReader.ERR_UNDECLARED_PREFIX, strArrSplitQName);
                    return;
                }
                final KeyRefConstraint keyRefConstraint = new KeyRefConstraint(xMLSchemaReader.currentSchema.targetNamespace, attribute, this.selector, fieldArr);
                identityConstraintState = this;
                xMLSchemaReader.addBackPatchJob(new GrammarReader.BackPatch() { // from class: com.ctc.wstx.shaded.msv_core.reader.xmlschema.IdentityConstraintState.1
                    @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReader.BackPatch
                    public State getOwnerState() {
                        return IdentityConstraintState.this;
                    }

                    @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReader.BackPatch
                    public void patch() {
                        XMLSchemaSchema byNamespace = xMLSchemaReader.grammar.getByNamespace(strArrSplitQName[0]);
                        if (byNamespace == null) {
                            xMLSchemaReader.reportError(XMLSchemaReader.ERR_UNDEFINED_SCHEMA, strArrSplitQName[0]);
                            return;
                        }
                        IdentityConstraint identityConstraint2 = byNamespace.identityConstraints.get(strArrSplitQName[1]);
                        if (identityConstraint2 == null) {
                            xMLSchemaReader.reportError(XMLSchemaReader.ERR_UNDEFINED_KEY, attribute2);
                            return;
                        }
                        if (!(identityConstraint2 instanceof KeyConstraint)) {
                            xMLSchemaReader.reportError(XMLSchemaReader.ERR_KEYREF_REFERRING_NON_KEY, attribute2);
                            return;
                        }
                        int length = identityConstraint2.fields.length;
                        KeyRefConstraint keyRefConstraint2 = keyRefConstraint;
                        if (length == keyRefConstraint2.fields.length) {
                            keyRefConstraint2.key = (KeyConstraint) identityConstraint2;
                            return;
                        }
                        XMLSchemaReader xMLSchemaReader2 = xMLSchemaReader;
                        Locator[] locatorArr = {IdentityConstraintState.this.getLocation(), xMLSchemaReader.getDeclaredLocationOf(identityConstraint2)};
                        String str = identityConstraint2.localName;
                        Integer num = new Integer(identityConstraint2.fields.length);
                        KeyRefConstraint keyRefConstraint3 = keyRefConstraint;
                        xMLSchemaReader2.reportError(locatorArr, XMLSchemaReader.ERR_KEY_FIELD_NUMBER_MISMATCH, new Object[]{str, num, keyRefConstraint3.localName, new Integer(keyRefConstraint3.fields.length)});
                    }
                });
                identityConstraint = keyRefConstraint;
            }
            if (xMLSchemaReader.currentSchema.identityConstraints.get(attribute) != null) {
                xMLSchemaReader.reportError(new Locator[]{identityConstraintState.location, xMLSchemaReader.getDeclaredLocationOf(identityConstraint)}, XMLSchemaReader.ERR_DUPLICATE_IDENTITY_CONSTRAINT_DEFINITION, new Object[]{attribute});
            } else {
                xMLSchemaReader.currentSchema.identityConstraints.add(attribute, identityConstraint);
            }
            xMLSchemaReader.setDeclaredLocationOf(identityConstraint);
            ((ElementDeclState) identityConstraintState.parentState).onIdentityConstraint(identityConstraint);
        }
        uniqueConstraint = new KeyConstraint(xMLSchemaReader.currentSchema.targetNamespace, attribute, this.selector, fieldArr);
        identityConstraint = uniqueConstraint;
        identityConstraintState = this;
        if (xMLSchemaReader.currentSchema.identityConstraints.get(attribute) != null) {
            xMLSchemaReader.reportError(new Locator[]{identityConstraintState.location, xMLSchemaReader.getDeclaredLocationOf(identityConstraint)}, XMLSchemaReader.ERR_DUPLICATE_IDENTITY_CONSTRAINT_DEFINITION, new Object[]{attribute});
        } else {
            xMLSchemaReader.currentSchema.identityConstraints.add(attribute, identityConstraint);
        }
        xMLSchemaReader.setDeclaredLocationOf(identityConstraint);
        ((ElementDeclState) identityConstraintState.parentState).onIdentityConstraint(identityConstraint);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public void endSelf() {
        createIdentityConstraint();
        super.endSelf();
    }

    public Field parseField(String str) {
        Vector vector = new Vector();
        Field field = new Field();
        StringTokenizer stringTokenizer = new StringTokenizer(str, aw.aI);
        while (stringTokenizer.hasMoreTokens()) {
            XPath xPath = new XPath();
            vector.add(xPath);
            if (!parsePath(xPath, stringTokenizer.nextToken(), true)) {
                return new Field();
            }
        }
        field.paths = (XPath[]) vector.toArray(new XPath[vector.size()]);
        return field;
    }

    public boolean parsePath(XPath xPath, String str, boolean z10) {
        boolean z11;
        Vector vector = new Vector();
        if (str.startsWith(".//")) {
            xPath.isAnyDescendant = true;
            str = str.substring(3);
        }
        StringTokenizer stringTokenizer = new StringTokenizer(str, "/");
        vector.clear();
        while (stringTokenizer.hasMoreTokens()) {
            String strNextToken = stringTokenizer.nextToken();
            if (!strNextToken.equals(".")) {
                if (strNextToken.equals("*")) {
                    vector.add(NameClass.ALL);
                } else {
                    if (strNextToken.charAt(0) == '@' && z10 && !stringTokenizer.hasMoreTokens()) {
                        strNextToken = strNextToken.substring(1);
                        z11 = true;
                    } else {
                        z11 = false;
                    }
                    String[] strArrSplitQName = this.reader.splitQName(strNextToken);
                    if (strArrSplitQName == null) {
                        this.reader.reportError(XMLSchemaReader.ERR_BAD_XPATH, strNextToken);
                        return false;
                    }
                    if (z11 && strNextToken.indexOf(58) < 0) {
                        strArrSplitQName[0] = "";
                    }
                    NameClass namespaceNameClass = strArrSplitQName[1].equals("*") ? new NamespaceNameClass(strArrSplitQName[0]) : new SimpleNameClass(strArrSplitQName[0], strArrSplitQName[1]);
                    if (z11) {
                        xPath.attributeStep = namespaceNameClass;
                    } else {
                        vector.add(namespaceNameClass);
                    }
                }
            }
        }
        xPath.steps = (NameClass[]) vector.toArray(new NameClass[vector.size()]);
        return true;
    }

    public XPath[] parseSelector(String str) {
        Vector vector = new Vector();
        StringTokenizer stringTokenizer = new StringTokenizer(str, aw.aI);
        while (stringTokenizer.hasMoreTokens()) {
            XPath xPath = new XPath();
            vector.add(xPath);
            if (!parsePath(xPath, stringTokenizer.nextToken(), false)) {
                return new XPath[0];
            }
        }
        return (XPath[]) vector.toArray(new XPath[vector.size()]);
    }
}
