package com.ctc.wstx.shaded.msv_core.grammar.relaxng.datatype;

import com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype;
import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeBuilder;
import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeLibrary;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.StringType;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.TokenType;

/* JADX INFO: loaded from: classes.dex */
public class BuiltinDatatypeLibrary implements DatatypeLibrary {
    public static final BuiltinDatatypeLibrary theInstance = new BuiltinDatatypeLibrary();

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeLibrary
    public Datatype createDatatype(String str) throws DatatypeException {
        if (str.equals("string")) {
            return StringType.theInstance;
        }
        if (str.equals("token")) {
            return TokenType.theInstance;
        }
        throw new DatatypeException("undefined built-in type:".concat(str));
    }

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeLibrary
    public DatatypeBuilder createDatatypeBuilder(String str) throws DatatypeException {
        return new DatatypeBuilderImpl(createDatatype(str));
    }
}
