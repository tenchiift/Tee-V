package com.applovin.impl.sdk.utils;

import android.net.Uri;
import android.widget.ImageView;
import com.applovin.impl.sdk.l;
import g6.k;
import g6.n;
import g6.u;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f8567a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f8568b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f8569c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f8570d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f8571e;

    public /* synthetic */ a(Object obj, Object obj2, Object obj3, Object obj4, int i10) {
        this.f8567a = i10;
        this.f8568b = obj;
        this.f8569c = obj2;
        this.f8570d = obj3;
        this.f8571e = obj4;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f8567a) {
            case 0:
                ImageViewUtils.a((String) this.f8568b, (l) this.f8569c, (ImageView) this.f8570d, (Uri) this.f8571e);
                break;
            default:
                u.a aVar = (u.a) this.f8568b;
                ((u) this.f8569c).X(aVar.f23272a, aVar.f23273b, (k) this.f8570d, (n) this.f8571e);
                break;
        }
    }
}
