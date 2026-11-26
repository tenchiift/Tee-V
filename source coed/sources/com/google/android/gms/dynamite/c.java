package com.google.android.gms.dynamite;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public final class c implements DynamiteModule.b {
    @Override // com.google.android.gms.dynamite.DynamiteModule.b
    public final DynamiteModule.b.C0091b a(Context context, String str, DynamiteModule.b.a aVar) throws DynamiteModule.a {
        int iA;
        DynamiteModule.b.C0091b c0091b = new DynamiteModule.b.C0091b();
        int iB = aVar.b(context, str);
        c0091b.f10874a = iB;
        int i10 = 0;
        if (iB != 0) {
            iA = aVar.a(context, str, false);
            c0091b.f10875b = iA;
        } else {
            iA = aVar.a(context, str, true);
            c0091b.f10875b = iA;
        }
        int i11 = c0091b.f10874a;
        if (i11 != 0) {
            i10 = i11;
        } else if (iA == 0) {
            c0091b.f10876c = 0;
            return c0091b;
        }
        if (i10 >= iA) {
            c0091b.f10876c = -1;
            return c0091b;
        }
        c0091b.f10876c = 1;
        return c0091b;
    }
}
