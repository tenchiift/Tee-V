package com.google.android.gms.internal.cast;

import j$.util.DesugarCollections;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class v7 extends b8 {
    @Override // com.google.android.gms.internal.cast.b8
    public final void a() {
        if (!this.f10925d) {
            for (int i10 = 0; i10 < this.f10923b.size(); i10++) {
                y7 y7Var = this.f10923b.get(i10);
                if (((c6) y7Var.getKey()).zzc()) {
                    y7Var.setValue(DesugarCollections.unmodifiableList((List) y7Var.getValue()));
                }
            }
            for (Map.Entry entry : this.f10924c.isEmpty() ? q1.f11124e : this.f10924c.entrySet()) {
                if (((c6) entry.getKey()).zzc()) {
                    entry.setValue(DesugarCollections.unmodifiableList((List) entry.getValue()));
                }
            }
        }
        super.a();
    }
}
