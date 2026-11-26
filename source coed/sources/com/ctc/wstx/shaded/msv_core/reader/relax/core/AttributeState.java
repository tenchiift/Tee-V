package com.ctc.wstx.shaded.msv_core.reader.relax.core;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.SimpleNameClass;
import com.ctc.wstx.shaded.msv_core.reader.ExpressionState;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.FacetStateParent;
import com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSTypeIncubator;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;

/* JADX INFO: loaded from: classes.dex */
public class AttributeState extends ExpressionState implements FacetStateParent {
    protected XSTypeIncubator incubator;

    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        return ((RELAXCoreReader) this.reader).createFacetState(this, startTagInfo);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.FacetStateParent
    public XSTypeIncubator getIncubator() {
        return this.incubator;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionState
    public Expression makeExpression() {
        try {
            String attribute = this.startTag.getAttribute("name");
            String attribute2 = this.startTag.getAttribute("required");
            if (attribute == null) {
                this.reader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, "attribute", "name");
                return Expression.epsilon;
            }
            Expression expressionCreateAttribute = this.reader.pool.createAttribute(new SimpleNameClass("", attribute), this.incubator.derive(null, null), null);
            return !"true".equals(attribute2) ? this.reader.pool.createOptional(expressionCreateAttribute) : expressionCreateAttribute;
        } catch (DatatypeException e10) {
            this.reader.reportError(e10, GrammarReader.ERR_BAD_TYPE, e10.getMessage());
            return Expression.anyString;
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.State
    public void startSelf() {
        super.startSelf();
        RELAXCoreReader rELAXCoreReader = (RELAXCoreReader) this.reader;
        String attribute = this.startTag.getAttribute("type");
        if (attribute == null) {
            attribute = "string";
        }
        this.incubator = rELAXCoreReader.resolveXSDatatype(attribute).createIncubator();
    }
}
