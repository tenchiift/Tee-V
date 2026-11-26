package androidx.mediarouter.media;

import android.content.Intent;
import android.os.Bundle;
import android.os.Messenger;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import j$.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public final class u extends w.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ MediaRouteProviderService.c.a f3524a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Intent f3525b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Messenger f3526c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f3527d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ MediaRouteProviderService.c f3528e;

    public u(MediaRouteProviderService.c cVar, MediaRouteProviderService.c.a aVar, int i10, Intent intent, Messenger messenger, int i11) {
        this.f3528e = cVar;
        this.f3524a = aVar;
        this.f3525b = intent;
        this.f3526c = messenger;
        this.f3527d = i11;
    }

    @Override // androidx.mediarouter.media.w.c
    public final void a(Bundle bundle, String str) {
        if (MediaRouteProviderService.f3366f) {
            Objects.toString(this.f3524a);
            Objects.toString(this.f3525b);
            Objects.toString(bundle);
        }
        if (this.f3528e.d(this.f3526c) >= 0) {
            if (str == null) {
                MediaRouteProviderService.f(this.f3526c, 4, this.f3527d, 0, bundle, null);
                return;
            }
            Bundle bundle2 = new Bundle();
            bundle2.putString(fv.f15047q, str);
            MediaRouteProviderService.f(this.f3526c, 4, this.f3527d, 0, bundle, bundle2);
        }
    }

    @Override // androidx.mediarouter.media.w.c
    public final void b(Bundle bundle) {
        if (MediaRouteProviderService.f3366f) {
            Objects.toString(this.f3524a);
            Objects.toString(this.f3525b);
            Objects.toString(bundle);
        }
        if (this.f3528e.d(this.f3526c) >= 0) {
            MediaRouteProviderService.f(this.f3526c, 3, this.f3527d, 0, bundle, null);
        }
    }
}
