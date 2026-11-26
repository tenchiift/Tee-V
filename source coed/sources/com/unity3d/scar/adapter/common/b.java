package com.unity3d.scar.adapter.common;

import androidx.appcompat.widget.y;

/* JADX INFO: loaded from: classes3.dex */
public final class b extends i {
    public static b a(kb.c cVar) {
        String strE = y.e("Cannot show ad that is not loaded for placement ", cVar.f26432a);
        return new b(c.f21194s, strE, cVar.f26432a, cVar.f26433b, strE);
    }

    @Override // com.unity3d.scar.adapter.common.i
    public final String getDomain() {
        return "GMA";
    }
}
