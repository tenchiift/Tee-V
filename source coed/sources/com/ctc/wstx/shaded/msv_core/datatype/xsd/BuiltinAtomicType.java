package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import java.io.ObjectStreamException;

/* JADX INFO: loaded from: classes.dex */
public abstract class BuiltinAtomicType extends ConcreteType {
    private static final long serialVersionUID = 1;

    public BuiltinAtomicType(String str) {
        this(str, WhiteSpaceProcessor.theCollapse);
    }

    public BuiltinAtomicType(String str, WhiteSpaceProcessor whiteSpaceProcessor) {
        super("http://www.w3.org/2001/XMLSchema", str, whiteSpaceProcessor);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public final String displayName() {
        return getName();
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public final int getVariety() {
        return 1;
    }

    public Object readResolve() throws ObjectStreamException {
        String name = getName();
        if (name != null) {
            try {
                return DatatypeFactory.getTypeByName(name);
            } catch (DatatypeException unused) {
            }
        }
        return this;
    }
}
