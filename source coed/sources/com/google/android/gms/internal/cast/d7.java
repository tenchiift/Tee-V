package com.google.android.gms.internal.cast;

import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class d7 {
    public static final void a(Object obj, Object obj2) {
        c7 c7Var = (c7) obj;
        if (c7Var.isEmpty()) {
            return;
        }
        Iterator it = c7Var.entrySet().iterator();
        if (it.hasNext()) {
            Map.Entry entry = (Map.Entry) it.next();
            entry.getKey();
            entry.getValue();
            throw null;
        }
    }
}
