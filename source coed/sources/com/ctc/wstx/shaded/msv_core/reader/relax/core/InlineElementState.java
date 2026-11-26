package com.ctc.wstx.shaded.msv_core.reader.relax.core;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.SimpleNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.relax.AttPoolClause;
import com.ctc.wstx.shaded.msv_core.grammar.relax.ElementRule;
import com.ctc.wstx.shaded.msv_core.grammar.relax.TagClause;
import com.ctc.wstx.shaded.msv_core.reader.ExpressionState;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.FacetStateParent;
import com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSTypeIncubator;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;

/* JADX INFO: loaded from: classes.dex */
public class InlineElementState extends ExpressionState implements FacetStateParent {
    protected XSTypeIncubator incubator;

    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        if (this.incubator != null) {
            return ((RELAXCoreReader) this.reader).createFacetState(this, startTagInfo);
        }
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.FacetStateParent
    public XSTypeIncubator getIncubator() {
        return this.incubator;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionState
    public Expression makeExpression() {
        Expression orCreate;
        try {
            RELAXCoreReader rELAXCoreReader = (RELAXCoreReader) this.reader;
            String attribute = this.startTag.getAttribute("name");
            if (attribute == null) {
                rELAXCoreReader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, "element", "name");
                return Expression.nullSet;
            }
            XSTypeIncubator xSTypeIncubator = this.incubator;
            if (xSTypeIncubator != null) {
                orCreate = xSTypeIncubator.derive(null, null);
            } else {
                String attribute2 = this.startTag.getAttribute("label");
                if (attribute2 == null) {
                    throw new Error();
                }
                orCreate = rELAXCoreReader.module.hedgeRules.getOrCreate(attribute2);
                rELAXCoreReader.backwardReference.memorizeLink(orCreate);
            }
            TagClause tagClause = new TagClause();
            tagClause.nameClass = new SimpleNameClass(rELAXCoreReader.module.targetNamespace, attribute);
            String attribute3 = this.startTag.getAttribute("role");
            if (attribute3 == null) {
                tagClause.exp = Expression.epsilon;
            } else {
                AttPoolClause orCreate2 = rELAXCoreReader.module.attPools.getOrCreate(attribute3);
                tagClause.exp = orCreate2;
                rELAXCoreReader.backwardReference.memorizeLink(orCreate2);
            }
            return new ElementRule(rELAXCoreReader.pool, tagClause, orCreate);
        } catch (DatatypeException e10) {
            this.reader.reportError(e10, GrammarReader.ERR_BAD_TYPE, e10.getMessage());
            return Expression.nullSet;
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.State
    public void startSelf() {
        super.startSelf();
        RELAXCoreReader rELAXCoreReader = (RELAXCoreReader) this.reader;
        String attribute = this.startTag.getAttribute("type");
        String attribute2 = this.startTag.getAttribute("label");
        if (attribute != null && attribute2 != null) {
            rELAXCoreReader.reportError(GrammarReader.ERR_CONFLICTING_ATTRIBUTES, "type", "label");
        }
        if (attribute == null && attribute2 == null) {
            rELAXCoreReader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE_2, "element", "type", "label");
            attribute = "string";
        }
        if (attribute2 != null) {
            this.incubator = null;
        } else {
            this.incubator = rELAXCoreReader.resolveXSDatatype(attribute).createIncubator();
        }
    }
}
