package c5;

import android.net.Uri;
import android.support.v4.media.MediaMetadataCompat;
import com.applovin.impl.j5;
import com.applovin.shadow.okhttp3.Call;
import com.applovin.shadow.okhttp3.EventListener;
import com.applovin.shadow.okhttp3.internal.Util;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class u implements d7.o.b, q.a, EventListener.Factory, j5.a.e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Object f5272a;

    public /* synthetic */ u(Object obj) {
        this.f5272a = obj;
    }

    @Override // d7.o.b
    public void a(Object obj, d7.i iVar) {
        ((g1.b) obj).i((e) this.f5272a, new g1.c(iVar));
    }

    @Override // q.a
    public Object apply(Object obj) {
        return ((com.applovin.impl.sdk.ad.b) this.f5272a).g((j5) obj);
    }

    @Override // j5.a.e
    public MediaMetadataCompat b(g1 g1Var) {
        String strDisplayName;
        pg.m mVar = (pg.m) this.f5272a;
        MediaMetadataCompat.b bVar = new MediaMetadataCompat.b();
        nh.u uVar = mVar.f29996a;
        Uri uri = ah.u.c(6, uVar.f29190b).f1034a;
        bVar.d("android.media.metadata.DISPLAY_ICON_URI", uri != null ? uri.toString() : null);
        fg.c cVarM = uVar.m(false);
        if (cVarM == null || (strDisplayName = cVarM.e()) == null) {
            strDisplayName = uVar.f29190b.displayName();
        }
        bVar.d("android.media.metadata.DISPLAY_TITLE", strDisplayName);
        bVar.d("android.media.metadata.DISPLAY_SUBTITLE", uVar.f29190b.displayName());
        fg.c cVarM2 = uVar.m(false);
        bVar.d("android.media.metadata.DISPLAY_DESCRIPTION", cVarM2 != null ? cVarM2.i() : null);
        return bVar.a();
    }

    @Override // com.applovin.shadow.okhttp3.EventListener.Factory
    public EventListener create(Call call) {
        return Util.asFactory$lambda$8((EventListener) this.f5272a, call);
    }
}
