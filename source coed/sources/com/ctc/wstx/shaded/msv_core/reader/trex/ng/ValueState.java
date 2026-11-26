package com.ctc.wstx.shaded.msv_core.reader.trex.ng;

import com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype;
import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.reader.ExpressionWithoutChildState;
import com.ctc.wstx.shaded.msv_core.util.StringPair;

/* JADX INFO: loaded from: classes.dex */
public class ValueState extends ExpressionWithoutChildState {
    protected final StringBuffer text = new StringBuffer();

    @Override // com.ctc.wstx.shaded.msv_core.reader.State, org.xml.sax.ContentHandler
    public void characters(char[] cArr, int i10, int i11) {
        this.text.append(cArr, i10, i11);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.State, org.xml.sax.ContentHandler
    public void ignorableWhitespace(char[] cArr, int i10, int i11) {
        this.text.append(cArr, i10, i11);
    }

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
    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionState
    public Expression makeExpression() {
        Datatype datatypeCreateDatatype;
        StringPair stringPair;
        RELAXNGReader rELAXNGReader = (RELAXNGReader) this.reader;
        String collapsedAttribute = this.startTag.getCollapsedAttribute("type");
        if (collapsedAttribute == null) {
            try {
                datatypeCreateDatatype = rELAXNGReader.resolveDataTypeLibrary("").createDatatype("token");
                stringPair = new StringPair("", "token");
            } catch (DatatypeException e10) {
                e10.printStackTrace();
                throw new InternalError();
            }
        } else {
            datatypeCreateDatatype = rELAXNGReader.resolveDataType(collapsedAttribute);
            stringPair = new StringPair(rELAXNGReader.datatypeLibURI, collapsedAttribute);
        }
        Object objCreateValue = datatypeCreateDatatype.createValue(this.text.toString(), rELAXNGReader);
        if (objCreateValue != null) {
            return rELAXNGReader.pool.createValue(datatypeCreateDatatype, stringPair, objCreateValue);
        }
        rELAXNGReader.reportError(RELAXNGReader.ERR_BAD_DATA_VALUE, collapsedAttribute, this.text.toString().trim());
        return Expression.nullSet;
    }
}
