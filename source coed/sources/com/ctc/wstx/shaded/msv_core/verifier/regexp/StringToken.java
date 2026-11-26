package com.ctc.wstx.shaded.msv_core.verifier.regexp;

import com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.StringType;
import com.ctc.wstx.shaded.msv_core.grammar.DataExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.IDContextProvider2;
import com.ctc.wstx.shaded.msv_core.grammar.ListExp;
import com.ctc.wstx.shaded.msv_core.grammar.ValueExp;
import com.ctc.wstx.shaded.msv_core.util.DatatypeRef;
import java.util.StringTokenizer;

/* JADX INFO: loaded from: classes.dex */
public class StringToken extends Token {
    private static final Datatype[] ignoredType = new Datatype[0];
    public final IDContextProvider2 context;
    protected final boolean ignorable;
    public final String literal;
    public DatatypeRef refType;
    protected final ResidualCalculator resCalc;
    protected boolean saturated;

    public StringToken(REDocumentDeclaration rEDocumentDeclaration, String str, IDContextProvider2 iDContextProvider2) {
        this(rEDocumentDeclaration.resCalc, str, iDContextProvider2, (DatatypeRef) null);
    }

    public StringToken(REDocumentDeclaration rEDocumentDeclaration, String str, IDContextProvider2 iDContextProvider2, DatatypeRef datatypeRef) {
        this(rEDocumentDeclaration.resCalc, str, iDContextProvider2, datatypeRef);
    }

    public StringToken(ResidualCalculator residualCalculator, String str, IDContextProvider2 iDContextProvider2, DatatypeRef datatypeRef) {
        this.saturated = false;
        this.resCalc = residualCalculator;
        this.literal = str;
        this.context = iDContextProvider2;
        this.refType = datatypeRef;
        boolean z10 = str.trim().length() == 0;
        this.ignorable = z10;
        if (!z10 || datatypeRef == null) {
            return;
        }
        datatypeRef.types = ignoredType;
    }

    private void assignType(Datatype datatype) {
        if (!this.saturated) {
            this.refType.types = new Datatype[]{datatype};
            this.saturated = true;
            return;
        }
        DatatypeRef datatypeRef = this.refType;
        Datatype[] datatypeArr = datatypeRef.types;
        if (datatypeArr != null) {
            if (datatypeArr[0] == datatype && datatypeArr.length == 1) {
                return;
            }
            datatypeRef.types = null;
        }
    }

    public StringToken createChildStringToken(String str, DatatypeRef datatypeRef) {
        return new StringToken(this.resCalc, str, this.context, datatypeRef);
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.regexp.Token
    public boolean isIgnorable() {
        return this.ignorable;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.regexp.Token
    public boolean match(DataExp dataExp) {
        IDContextProvider2 iDContextProvider2;
        if (!dataExp.dt.isValid(this.literal, this.context)) {
            return false;
        }
        Expression expression = dataExp.except;
        if (expression != Expression.nullSet && this.resCalc.calcResidual(expression, this).isEpsilonReducible()) {
            return false;
        }
        if (this.refType != null) {
            assignType(dataExp.dt);
        }
        if (dataExp.dt.getIdType() == 0 || (iDContextProvider2 = this.context) == null) {
            return true;
        }
        iDContextProvider2.onID(dataExp.dt, this);
        return true;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.regexp.Token
    public boolean match(ListExp listExp) {
        DatatypeRef datatypeRef;
        Datatype[] datatypeArr;
        StringTokenizer stringTokenizer = new StringTokenizer(this.literal);
        Expression expressionCalcResidual = listExp.exp;
        if (this.refType != null) {
            datatypeRef = new DatatypeRef();
            datatypeArr = new Datatype[stringTokenizer.countTokens()];
        } else {
            datatypeRef = null;
            datatypeArr = null;
        }
        int i10 = 0;
        while (stringTokenizer.hasMoreTokens()) {
            expressionCalcResidual = this.resCalc.calcResidual(expressionCalcResidual, createChildStringToken(stringTokenizer.nextToken(), datatypeRef));
            if (expressionCalcResidual == Expression.nullSet) {
                return false;
            }
            if (datatypeRef != null) {
                Datatype[] datatypeArr2 = datatypeRef.types;
                if (datatypeArr2 == null) {
                    this.saturated = true;
                    this.refType.types = null;
                    datatypeRef = null;
                } else {
                    if (datatypeArr2.length != 1) {
                        throw new Error();
                    }
                    datatypeArr[i10] = datatypeArr2[0];
                    i10++;
                }
            }
        }
        if (!expressionCalcResidual.isEpsilonReducible()) {
            return false;
        }
        if (datatypeArr != null) {
            if (this.saturated) {
                this.refType.types = null;
            } else {
                this.refType.types = datatypeArr;
            }
            this.saturated = true;
        }
        return true;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.regexp.Token
    public boolean match(ValueExp valueExp) {
        IDContextProvider2 iDContextProvider2;
        if (!valueExp.dt.sameValue(valueExp.dt.createValue(this.literal, this.context), valueExp.value)) {
            return false;
        }
        if (this.refType != null) {
            assignType(valueExp.dt);
        }
        if (valueExp.dt.getIdType() == 0 || (iDContextProvider2 = this.context) == null) {
            return true;
        }
        iDContextProvider2.onID(valueExp.dt, this);
        return true;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.regexp.Token
    public boolean matchAnyString() {
        if (this.refType == null) {
            return true;
        }
        assignType(StringType.theInstance);
        return true;
    }
}
