package com.ctc.wstx.shaded.msv_core.grammar;

import java.io.Serializable;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public abstract class ReferenceContainer implements Serializable {
    private static final long serialVersionUID = 1;
    protected final Map<String, ReferenceExp> impl = new HashMap();

    public final ReferenceExp _get(String str) {
        ReferenceExp referenceExp = this.impl.get(str);
        if (referenceExp != null) {
            return referenceExp;
        }
        return null;
    }

    public final ReferenceExp _getOrCreate(String str) {
        ReferenceExp referenceExp = this.impl.get(str);
        if (referenceExp != null) {
            return referenceExp;
        }
        ReferenceExp referenceExpCreateReference = createReference(str);
        this.impl.put(str, referenceExpCreateReference);
        return referenceExpCreateReference;
    }

    public abstract ReferenceExp createReference(String str);

    public final ReferenceExp[] getAll() {
        ReferenceExp[] referenceExpArr = new ReferenceExp[size()];
        this.impl.values().toArray(referenceExpArr);
        return referenceExpArr;
    }

    public final Iterator<ReferenceExp> iterator() {
        return this.impl.values().iterator();
    }

    public void redefine(String str, ReferenceExp referenceExp) {
        if (this.impl.put(str, referenceExp) == null) {
            throw new IllegalArgumentException();
        }
    }

    public final ReferenceExp remove(String str) {
        return this.impl.remove(str);
    }

    public final int size() {
        return this.impl.size();
    }
}
