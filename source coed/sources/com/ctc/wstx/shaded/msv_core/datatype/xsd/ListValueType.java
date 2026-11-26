package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import java.io.Serializable;

/* JADX INFO: loaded from: classes.dex */
public class ListValueType implements Serializable {
    private static final long serialVersionUID = 1;
    public final Object[] values;

    public ListValueType(Object[] objArr) {
        this.values = objArr;
    }

    public boolean equals(Object obj) {
        if (obj == null || !(obj instanceof ListValueType)) {
            return false;
        }
        ListValueType listValueType = (ListValueType) obj;
        int length = this.values.length;
        if (length != listValueType.values.length) {
            return false;
        }
        for (int i10 = 0; i10 < length; i10++) {
            if (!this.values[i10].equals(listValueType.values[i10])) {
                return false;
            }
        }
        return true;
    }

    public int hashCode() {
        int length = this.values.length;
        int iHashCode = 1;
        for (int i10 = 0; i10 < length; i10++) {
            iHashCode += this.values[i10].hashCode();
        }
        return iHashCode;
    }
}
