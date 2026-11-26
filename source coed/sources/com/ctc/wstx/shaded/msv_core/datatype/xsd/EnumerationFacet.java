package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import a0.a;
import androidx.appcompat.app.t;
import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;
import java.util.Collection;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class EnumerationFacet extends DataTypeWithValueConstraintFacet {
    private static final long serialVersionUID = 1;
    public final Set values;

    public EnumerationFacet(String str, String str2, XSDatatypeImpl xSDatatypeImpl, Collection collection, boolean z10) throws DatatypeException {
        super(str, str2, xSDatatypeImpl, XSDatatype.FACET_ENUMERATION, z10);
        this.values = new HashSet(collection);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public Object _createValue(String str, ValidationContext validationContext) {
        Object obj_createValue = this.baseType._createValue(str, validationContext);
        if (obj_createValue == null || !this.values.contains(obj_createValue)) {
            return null;
        }
        return obj_createValue;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.DataTypeWithFacet
    public void diagnoseByFacet(String str, ValidationContext validationContext) throws DatatypeException {
        if (_createValue(str, validationContext) != null) {
            return;
        }
        if (this.values.size() <= 4) {
            Object[] array = this.values.toArray();
            Object obj = array[0];
            if ((obj instanceof String) || (obj instanceof Number)) {
                String string = "\"" + array[0].toString() + "\"";
                for (int i10 = 1; i10 < array.length; i10++) {
                    StringBuilder sbF = t.f(string, "/\"");
                    sbF.append(array[i10].toString());
                    sbF.append("\"");
                    string = sbF.toString();
                }
                throw new DatatypeException(-1, XSDatatypeImpl.localize(XSDatatypeImpl.ERR_ENUMERATION_WITH_ARG, a.b("(", string, ")")));
            }
        }
        throw new DatatypeException(-1, XSDatatypeImpl.localize(XSDatatypeImpl.ERR_ENUMERATION));
    }
}
