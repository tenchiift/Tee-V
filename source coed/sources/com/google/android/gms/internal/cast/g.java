package com.google.android.gms.internal.cast;

import android.os.Build;
import android.support.v4.media.session.MediaSessionCompat;
import androidx.mediarouter.media.w.d.C0034d;
import com.google.android.gms.cast.framework.CastOptions;
import j$.util.Objects;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class g extends c8 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final androidx.mediarouter.media.w f10998a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashMap f10999b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final i f11000c;

    public g(androidx.mediarouter.media.w wVar, CastOptions castOptions) {
        super("com.google.android.gms.cast.framework.internal.IMediaRouter");
        this.f10999b = new HashMap();
        this.f10998a = wVar;
        int i10 = Build.VERSION.SDK_INT;
        if (i10 > 30) {
            boolean z10 = castOptions.j;
            boolean z11 = castOptions.f10523k;
            androidx.mediarouter.media.n0.a aVar = new androidx.mediarouter.media.n0.a();
            if (i10 >= 30) {
                aVar.f3435a = z10;
            }
            if (i10 >= 30) {
                aVar.f3436b = z11;
            }
            androidx.mediarouter.media.n0 n0Var = new androidx.mediarouter.media.n0(aVar);
            androidx.mediarouter.media.w.b();
            androidx.mediarouter.media.w.d dVar = androidx.mediarouter.media.w.f3556d;
            androidx.mediarouter.media.n0 n0Var2 = dVar.f3575n;
            dVar.f3575n = n0Var;
            if (dVar.f3564b) {
                if ((n0Var2 == null ? false : n0Var2.f3433b) != n0Var.f3433b) {
                    androidx.mediarouter.media.e eVar = dVar.f3565c;
                    eVar.f3444e = dVar.f3583w;
                    if (!eVar.f3445f) {
                        eVar.f3445f = true;
                        eVar.f3442c.sendEmptyMessage(2);
                    }
                }
            }
            if (z10) {
                c3.a(c2.CAST_OUTPUT_SWITCHER_ENABLED);
            }
            if (z11) {
                i iVar = new i();
                this.f11000c = iVar;
                d dVar2 = new d(iVar);
                androidx.mediarouter.media.w.b();
                androidx.mediarouter.media.w.f3556d.f3585y = dVar2;
                c3.a(c2.CAST_TRANSFER_TO_LOCAL_ENABLED);
            }
        }
    }

    public final void e1(MediaSessionCompat mediaSessionCompat) {
        this.f10998a.getClass();
        if (androidx.mediarouter.media.w.f3555c) {
            Objects.toString(mediaSessionCompat);
        }
        androidx.mediarouter.media.w.d dVar = androidx.mediarouter.media.w.f3556d;
        dVar.B = mediaSessionCompat;
        androidx.mediarouter.media.w.d.C0034d c0034d = mediaSessionCompat != null ? dVar.new C0034d(mediaSessionCompat) : null;
        androidx.mediarouter.media.w.d.C0034d c0034d2 = dVar.A;
        if (c0034d2 != null) {
            c0034d2.a();
        }
        dVar.A = c0034d;
        if (c0034d != null) {
            dVar.k();
        }
    }

    public final void t1(androidx.mediarouter.media.v vVar, int i10) {
        Iterator it = ((Set) this.f10999b.get(vVar)).iterator();
        while (it.hasNext()) {
            this.f10998a.a(vVar, (androidx.mediarouter.media.w.a) it.next(), i10);
        }
    }

    public final void u1(androidx.mediarouter.media.v vVar) {
        Iterator it = ((Set) this.f10999b.get(vVar)).iterator();
        while (it.hasNext()) {
            this.f10998a.g((androidx.mediarouter.media.w.a) it.next());
        }
    }
}
