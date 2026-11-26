package androidx.mediarouter.app;

import android.content.Context;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import androidx.mediarouter.media.v;
import androidx.mediarouter.media.w;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public class MediaRouteActionProvider extends t0.b {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final w f3100c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final v f3101d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final j f3102e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public MediaRouteButton f3103f;

    public static final class a extends w.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final WeakReference<MediaRouteActionProvider> f3104a;

        public a(MediaRouteActionProvider mediaRouteActionProvider) {
            this.f3104a = new WeakReference<>(mediaRouteActionProvider);
        }

        @Override // androidx.mediarouter.media.w.a
        public final void a(w wVar) {
            l(wVar);
        }

        @Override // androidx.mediarouter.media.w.a
        public final void b(w wVar) {
            l(wVar);
        }

        @Override // androidx.mediarouter.media.w.a
        public final void c(w wVar) {
            l(wVar);
        }

        @Override // androidx.mediarouter.media.w.a
        public final void d(w wVar, w.g gVar) {
            l(wVar);
        }

        @Override // androidx.mediarouter.media.w.a
        public final void e(w wVar, w.g gVar) {
            l(wVar);
        }

        @Override // androidx.mediarouter.media.w.a
        public final void f(w wVar, w.g gVar) {
            l(wVar);
        }

        public final void l(w wVar) {
            MediaRouteActionProvider mediaRouteActionProvider = this.f3104a.get();
            if (mediaRouteActionProvider == null) {
                wVar.g(this);
                return;
            }
            androidx.appcompat.view.menu.j.a aVar = mediaRouteActionProvider.f33869b;
            if (aVar != null) {
                mediaRouteActionProvider.b();
                androidx.appcompat.view.menu.h hVar = androidx.appcompat.view.menu.j.this.f1635n;
                hVar.f1605h = true;
                hVar.p(true);
            }
        }
    }

    public MediaRouteActionProvider(Context context) {
        super(context);
        this.f3101d = v.f3534c;
        this.f3102e = j.f3238a;
        this.f3100c = w.c(context);
        new a(this);
    }

    @Override // t0.b
    public final boolean b() {
        this.f3100c.getClass();
        return w.f(this.f3101d, 1);
    }

    @Override // t0.b
    public final View c() {
        if (this.f3103f != null) {
            Log.e("MRActionProvider", "onCreateActionView: this ActionProvider is already associated with a menu item. Don't reuse MediaRouteActionProvider instances! Abandoning the old menu item...");
        }
        MediaRouteButton mediaRouteButton = new MediaRouteButton(this.f33868a);
        this.f3103f = mediaRouteButton;
        mediaRouteButton.setCheatSheetEnabled(true);
        this.f3103f.setRouteSelector(this.f3101d);
        this.f3103f.setAlwaysVisible(false);
        this.f3103f.setDialogFactory(this.f3102e);
        this.f3103f.setLayoutParams(new ViewGroup.LayoutParams(-2, -1));
        return this.f3103f;
    }

    @Override // t0.b
    public final boolean e() {
        MediaRouteButton mediaRouteButton = this.f3103f;
        if (mediaRouteButton != null) {
            return mediaRouteButton.d();
        }
        return false;
    }
}
