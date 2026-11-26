package com.google.android.gms.dynamite;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public final class b implements DynamiteModule.b {
    @Override // com.google.android.gms.dynamite.DynamiteModule.b
    public final DynamiteModule.b.C0091b a(Context context, String str, DynamiteModule.b.a aVar) throws DynamiteModule.a {
        DynamiteModule.b.C0091b c0091b = new DynamiteModule.b.C0091b();
        int iA = aVar.a(context, str, true);
        c0091b.f10875b = iA;
        if (iA != 0) {
            c0091b.f10876c = 1;
            return c0091b;
        }
        int iB = aVar.b(context, str);
        c0091b.f10874a = iB;
        if (iB != 0) {
            c0091b.f10876c = -1;
        }
        return c0091b;
    }
}
