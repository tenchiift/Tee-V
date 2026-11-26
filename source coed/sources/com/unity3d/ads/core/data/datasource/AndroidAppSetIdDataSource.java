package com.unity3d.ads.core.data.datasource;

import android.content.Context;
import androidx.core.view.insets.a;
import cc.r;
import cd.g0;
import cd.t0;
import com.google.android.gms.appset.AppSet;
import com.google.android.gms.appset.AppSetIdInfo;
import kotlin.jvm.internal.m;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidAppSetIdDataSource {
    private final Context applicationContext;
    private final g0<Boolean> isCollecting = t0.a(Boolean.FALSE);
    private final g0<String> _appSetIdFlow = t0.a(null);

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.datasource.AndroidAppSetIdDataSource$invoke$2, reason: invalid class name */
    public static final class AnonymousClass2 extends m implements l<AppSetIdInfo, r> {
        public AnonymousClass2() {
            super(1);
        }

        @Override // pc.l
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((AppSetIdInfo) obj);
            return r.f5602a;
        }

        public final void invoke(AppSetIdInfo appSetIdInfo) {
            AndroidAppSetIdDataSource.this._appSetIdFlow.setValue(appSetIdInfo.getId());
        }
    }

    public AndroidAppSetIdDataSource(Context context) {
        this.applicationContext = context;
    }

    public final String getAppSetId() {
        return (String) this._appSetIdFlow.getValue();
    }

    public final void invoke() {
        Object value;
        Boolean bool;
        g0<Boolean> g0Var = this.isCollecting;
        do {
            value = g0Var.getValue();
            bool = (Boolean) value;
            bool.getClass();
        } while (!g0Var.f(value, Boolean.TRUE));
        if (bool.booleanValue()) {
            return;
        }
        try {
            AppSet.getClient(this.applicationContext).getAppSetIdInfo().addOnSuccessListener(new a(new AnonymousClass2()));
        } catch (Throwable unused) {
        }
    }
}
