package com.google.android.material.snackbar;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static g f12049e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f12050a = new Object();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Handler f12051b = new Handler(Looper.getMainLooper(), new a());

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public c f12052c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public c f12053d;

    public class a implements Handler.Callback {
        public a() {
        }

        @Override // android.os.Handler.Callback
        public final boolean handleMessage(Message message) {
            if (message.what != 0) {
                return false;
            }
            g gVar = g.this;
            c cVar = (c) message.obj;
            synchronized (gVar.f12050a) {
                try {
                    if (gVar.f12052c == cVar || gVar.f12053d == cVar) {
                        gVar.a(cVar, 2);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            return true;
        }
    }

    public interface b {
        void a(int i10);

        void show();
    }

    public static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final WeakReference<b> f12055a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f12056b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f12057c;

        public c(int i10, BaseTransientBottomBar.e eVar) {
            this.f12055a = new WeakReference<>(eVar);
            this.f12056b = i10;
        }
    }

    public static g b() {
        if (f12049e == null) {
            f12049e = new g();
        }
        return f12049e;
    }

    public final boolean a(c cVar, int i10) {
        b bVar = cVar.f12055a.get();
        if (bVar == null) {
            return false;
        }
        this.f12051b.removeCallbacksAndMessages(cVar);
        bVar.a(i10);
        return true;
    }

    public final boolean c(b bVar) {
        c cVar = this.f12052c;
        return (cVar == null || bVar == null || cVar.f12055a.get() != bVar) ? false : true;
    }

    public final void d(BaseTransientBottomBar.e eVar) {
        synchronized (this.f12050a) {
            try {
                if (c(eVar)) {
                    c cVar = this.f12052c;
                    if (!cVar.f12057c) {
                        cVar.f12057c = true;
                        this.f12051b.removeCallbacksAndMessages(cVar);
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void e(BaseTransientBottomBar.e eVar) {
        synchronized (this.f12050a) {
            try {
                if (c(eVar)) {
                    c cVar = this.f12052c;
                    if (cVar.f12057c) {
                        cVar.f12057c = false;
                        f(cVar);
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void f(c cVar) {
        int i10 = cVar.f12056b;
        if (i10 == -2) {
            return;
        }
        if (i10 <= 0) {
            i10 = i10 == -1 ? 1500 : 2750;
        }
        Handler handler = this.f12051b;
        handler.removeCallbacksAndMessages(cVar);
        handler.sendMessageDelayed(Message.obtain(handler, 0, cVar), i10);
    }
}
