package com.google.android.exoplayer2.ext.cast;

import android.content.Context;
import com.google.android.gms.cast.framework.CastOptions;
import j7.d;
import j7.i;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class DefaultCastOptionsProvider implements d {
    @Override // j7.d
    public List<i> getAdditionalSessionProviders(Context context) {
        return Collections.EMPTY_LIST;
    }

    @Override // j7.d
    public CastOptions getCastOptions(Context context) {
        CastOptions.a aVar = new CastOptions.a();
        aVar.f10528e = false;
        aVar.f10530g = false;
        aVar.f10524a = "A12D4273";
        aVar.f10526c = true;
        return aVar.a();
    }
}
