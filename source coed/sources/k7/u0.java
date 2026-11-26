package k7;

import android.graphics.Bitmap;
import androidx.work.impl.WorkDatabase_Impl;
import com.google.android.gms.cast.framework.media.MediaNotificationService;

/* JADX INFO: loaded from: classes.dex */
public final class u0 implements l7.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f26391a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f26392b;

    public u0(WorkDatabase_Impl workDatabase_Impl) {
        this.f26391a = workDatabase_Impl;
        this.f26392b = new t2.j(workDatabase_Impl);
    }

    public u0(MediaNotificationService mediaNotificationService, g4.k kVar) {
        this.f26392b = mediaNotificationService;
        this.f26391a = kVar;
    }

    @Override // l7.a
    public void f(Bitmap bitmap) {
        g4.k kVar = (g4.k) this.f26391a;
        kVar.f23162c = bitmap;
        MediaNotificationService mediaNotificationService = (MediaNotificationService) this.f26392b;
        mediaNotificationService.f10561l = kVar;
        mediaNotificationService.c();
    }
}
