package com.ctc.wstx.shaded.msv_core.grammar.xmlschema;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceContainer;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import java.io.Serializable;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class XMLSchemaSchema implements Serializable {
    public static final String XMLSchemaInstanceNamespace = "http://www.w3.org/2001/XMLSchema-instance";
    private static final long serialVersionUID = 1;
    public final ExpressionPool pool;
    public final String targetNamespace;
    public Expression topLevel;
    public final SimpleTypeContainer simpleTypes = new SimpleTypeContainer();
    public final ComplexTypeContainer complexTypes = new ComplexTypeContainer();
    public final AttributeGroupContainer attributeGroups = new AttributeGroupContainer();
    public final AttributeDeclContainer attributeDecls = new AttributeDeclContainer();
    public final ElementDeclContainer elementDecls = new ElementDeclContainer();
    public final GroupDeclContainer groupDecls = new GroupDeclContainer();
    public final IdentityConstraintContainer identityConstraints = new IdentityConstraintContainer();

    public final class AttributeDeclContainer extends ReferenceContainer {
        public AttributeDeclContainer() {
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.ReferenceContainer
        public ReferenceExp createReference(String str) {
            return new AttributeDeclExp(str);
        }

        public AttributeDeclExp get(String str) {
            return (AttributeDeclExp) _get(str);
        }

        public AttributeDeclExp getOrCreate(String str) {
            return (AttributeDeclExp) _getOrCreate(str);
        }
    }

    public final class AttributeGroupContainer extends ReferenceContainer {
        public AttributeGroupContainer() {
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.ReferenceContainer
        public ReferenceExp createReference(String str) {
            return new AttributeGroupExp(str);
        }

        public AttributeGroupExp get(String str) {
            return (AttributeGroupExp) _get(str);
        }

        public AttributeGroupExp getOrCreate(String str) {
            return (AttributeGroupExp) _getOrCreate(str);
        }
    }

    public final class ComplexTypeContainer extends ReferenceContainer {
        public ComplexTypeContainer() {
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.ReferenceContainer
        public ReferenceExp createReference(String str) {
            return new ComplexTypeExp(XMLSchemaSchema.this, str);
        }

        public ComplexTypeExp get(String str) {
            return (ComplexTypeExp) _get(str);
        }

        public ComplexTypeExp getOrCreate(String str) {
            return (ComplexTypeExp) _getOrCreate(str);
        }
    }

    public final class ElementDeclContainer extends ReferenceContainer {
        public ElementDeclContainer() {
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.ReferenceContainer
        public ReferenceExp createReference(String str) {
            return new ElementDeclExp(XMLSchemaSchema.this, str);
        }

        public ElementDeclExp get(String str) {
            return (ElementDeclExp) _get(str);
        }

        public ElementDeclExp getOrCreate(String str) {
            return (ElementDeclExp) _getOrCreate(str);
        }
    }

    public final class GroupDeclContainer extends ReferenceContainer {
        public GroupDeclContainer() {
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.ReferenceContainer
        public ReferenceExp createReference(String str) {
            return new GroupDeclExp(str);
        }

        public GroupDeclExp get(String str) {
            return (GroupDeclExp) _get(str);
        }

        public GroupDeclExp getOrCreate(String str) {
            return (GroupDeclExp) _getOrCreate(str);
        }
    }

    public final class IdentityConstraintContainer implements Serializable {
        private final Map<String, IdentityConstraint> storage = new HashMap();

        public IdentityConstraintContainer() {
        }

        public void add(String str, IdentityConstraint identityConstraint) {
            this.storage.put(str, identityConstraint);
        }

        public IdentityConstraint get(String str) {
            return this.storage.get(str);
        }
    }

    public final class SimpleTypeContainer extends ReferenceContainer {
        public SimpleTypeContainer() {
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.ReferenceContainer
        public ReferenceExp createReference(String str) {
            return new SimpleTypeExp(str);
        }

        public SimpleTypeExp get(String str) {
            return (SimpleTypeExp) _get(str);
        }

        public SimpleTypeExp getOrCreate(String str) {
            return (SimpleTypeExp) _getOrCreate(str);
        }
    }

    public XMLSchemaSchema(String str, XMLSchemaGrammar xMLSchemaGrammar) {
        this.pool = xMLSchemaGrammar.pool;
        this.targetNamespace = str;
        xMLSchemaGrammar.schemata.put(str, this);
    }
}
