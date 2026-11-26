package e7;

import android.content.Context;
import android.hardware.display.DisplayManager;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.view.Choreographer;
import android.view.Surface;
import android.view.WindowManager;
import c5.d0;
import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e7.b f22391a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a f22392b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final d f22393c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f22394d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Surface f22395e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public float f22396f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f22397g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f22398h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f22399i;
    public long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f22400k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f22401l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f22402m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f22403n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f22404o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public long f22405p;

    public interface a {
        void a();

        void b(d0 d0Var);
    }

    public static final class b implements a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final WindowManager f22406a;

        public b(WindowManager windowManager) {
            this.f22406a = windowManager;
        }

        @Override // e7.i.a
        public final void a() {
        }

        @Override // e7.i.a
        public final void b(d0 d0Var) {
            d0Var.b(this.f22406a.getDefaultDisplay());
        }
    }

    public static final class c implements a, DisplayManager.DisplayListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final DisplayManager f22407a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public d0 f22408b;

        public c(DisplayManager displayManager) {
            this.f22407a = displayManager;
        }

        @Override // e7.i.a
        public final void a() {
            this.f22407a.unregisterDisplayListener(this);
            this.f22408b = null;
        }

        @Override // e7.i.a
        public final void b(d0 d0Var) {
            this.f22408b = d0Var;
            Handler handlerN = j0.n(null);
            DisplayManager displayManager = this.f22407a;
            displayManager.registerDisplayListener(this, handlerN);
            d0Var.b(displayManager.getDisplay(0));
        }

        @Override // android.hardware.display.DisplayManager.DisplayListener
        public final void onDisplayAdded(int i10) {
        }

        @Override // android.hardware.display.DisplayManager.DisplayListener
        public final void onDisplayChanged(int i10) {
            d0 d0Var = this.f22408b;
            if (d0Var == null || i10 != 0) {
                return;
            }
            d0Var.b(this.f22407a.getDisplay(0));
        }

        @Override // android.hardware.display.DisplayManager.DisplayListener
        public final void onDisplayRemoved(int i10) {
        }
    }

    public static final class d implements Choreographer.FrameCallback, Handler.Callback {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final d f22409e = new d();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public volatile long f22410a = -9223372036854775807L;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Handler f22411b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Choreographer f22412c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f22413d;

        public d() {
            HandlerThread handlerThread = new HandlerThread("ExoPlayer:FrameReleaseChoreographer");
            handlerThread.start();
            Looper looper = handlerThread.getLooper();
            int i10 = j0.f21513a;
            Handler handler = new Handler(looper, this);
            this.f22411b = handler;
            handler.sendEmptyMessage(0);
        }

        @Override // android.view.Choreographer.FrameCallback
        public final void doFrame(long j) {
            this.f22410a = j;
            Choreographer choreographer = this.f22412c;
            choreographer.getClass();
            choreographer.postFrameCallbackDelayed(this, 500L);
        }

        @Override // android.os.Handler.Callback
        public final boolean handleMessage(Message message) {
            int i10 = message.what;
            if (i10 == 0) {
                this.f22412c = Choreographer.getInstance();
                return true;
            }
            if (i10 == 1) {
                int i11 = this.f22413d + 1;
                this.f22413d = i11;
                if (i11 == 1) {
                    Choreographer choreographer = this.f22412c;
                    choreographer.getClass();
                    choreographer.postFrameCallback(this);
                }
                return true;
            }
            if (i10 != 2) {
                return false;
            }
            int i12 = this.f22413d - 1;
            this.f22413d = i12;
            if (i12 == 0) {
                Choreographer choreographer2 = this.f22412c;
                choreographer2.getClass();
                choreographer2.removeFrameCallback(this);
                this.f22410a = -9223372036854775807L;
            }
            return true;
        }
    }

    /* JADX WARN: Code duplicated, block: B:14:0x004f  */
    public i(Context context) {
        a cVar;
        DisplayManager displayManager;
        e7.b bVar = new e7.b();
        bVar.f22358a = new e7.b.a();
        bVar.f22359b = new e7.b.a();
        bVar.f22361d = -9223372036854775807L;
        this.f22391a = bVar;
        if (context != null) {
            Context applicationContext = context.getApplicationContext();
            cVar = (j0.f21513a < 17 || (displayManager = (DisplayManager) applicationContext.getSystemService("display")) == null) ? null : new c(displayManager);
            if (cVar == null) {
                WindowManager windowManager = (WindowManager) applicationContext.getSystemService("window");
                if (windowManager != null) {
                    cVar = new b(windowManager);
                } else {
                    cVar = null;
                }
            }
        } else {
            cVar = null;
        }
        this.f22392b = cVar;
        this.f22393c = cVar != null ? d.f22409e : null;
        this.j = -9223372036854775807L;
        this.f22400k = -9223372036854775807L;
        this.f22396f = -1.0f;
        this.f22399i = 1.0f;
    }

    public final void a() {
        Surface surface;
        if (j0.f21513a < 30 || (surface = this.f22395e) == null || this.f22398h == 0.0f) {
            return;
        }
        this.f22398h = 0.0f;
        try {
            surface.setFrameRate(0.0f, 0);
        } catch (IllegalStateException e10) {
            d7.p.c("VideoFrameReleaseHelper", "Failed to call Surface.setFrameRate", e10);
        }
    }

    /* JADX WARN: Code duplicated, block: B:34:0x0072  */
    public final void b() {
        float f10;
        float f11;
        if (j0.f21513a < 30 || this.f22395e == null) {
            return;
        }
        e7.b bVar = this.f22391a;
        if (!bVar.f22358a.a()) {
            f10 = this.f22396f;
        } else if (bVar.f22358a.a()) {
            e7.b.a aVar = bVar.f22358a;
            long j = aVar.f22367e;
            f10 = (float) (1.0E9d / (j != 0 ? aVar.f22368f / j : 0L));
        } else {
            f10 = -1.0f;
        }
        float f12 = this.f22397g;
        if (f10 == f12) {
            return;
        }
        if (f10 != -1.0f && f12 != -1.0f) {
            if (bVar.f22358a.a()) {
                if ((bVar.f22358a.a() ? bVar.f22358a.f22368f : -9223372036854775807L) >= 5000000000L) {
                    f11 = 0.02f;
                } else {
                    f11 = 1.0f;
                }
            } else {
                f11 = 1.0f;
            }
            if (Math.abs(f10 - this.f22397g) < f11) {
                return;
            }
        } else if (f10 == -1.0f && bVar.f22362e < 30) {
            return;
        }
        this.f22397g = f10;
        c(false);
    }

    /* JADX WARN: Code duplicated, block: B:12:0x001d  */
    public final void c(boolean z10) {
        Surface surface;
        float f10;
        if (j0.f21513a < 30 || (surface = this.f22395e) == null) {
            return;
        }
        if (this.f22394d) {
            float f11 = this.f22397g;
            if (f11 != -1.0f) {
                f10 = f11 * this.f22399i;
            } else {
                f10 = 0.0f;
            }
        } else {
            f10 = 0.0f;
        }
        if (z10 || this.f22398h != f10) {
            this.f22398h = f10;
            try {
                surface.setFrameRate(f10, f10 == 0.0f ? 0 : 1);
            } catch (IllegalStateException e10) {
                d7.p.c("VideoFrameReleaseHelper", "Failed to call Surface.setFrameRate", e10);
            }
        }
    }
}
