package k7;

import com.google.android.gms.cast.framework.media.MediaNotificationService;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class s0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ MediaNotificationService f26387a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f26388b;

    public /* synthetic */ s0(MediaNotificationService mediaNotificationService, int i10) {
        this.f26387a = mediaNotificationService;
        this.f26388b = i10;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f26387a.stopSelf(this.f26388b);
    }
}
