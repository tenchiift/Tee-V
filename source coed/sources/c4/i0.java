package c4;

import android.content.Context;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Message;
import android.view.Choreographer;
import android.view.WindowManager;

/* JADX INFO: loaded from: classes.dex */
public final class i0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f4794a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f4795b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f4796c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f4797d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f4798e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f4799f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f4800g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f4801h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f4802i;
    public long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f4803k;

    public static final class a implements Choreographer.FrameCallback, Handler.Callback {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final a f4804e = new a();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public volatile long f4805a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Handler f4806b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Choreographer f4807c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f4808d;

        public a() {
            HandlerThread handlerThread = new HandlerThread("ChoreographerOwner:Handler");
            handlerThread.start();
            Handler handler = new Handler(handlerThread.getLooper(), this);
            this.f4806b = handler;
            handler.sendEmptyMessage(0);
        }

        @Override // android.view.Choreographer.FrameCallback
        public final void doFrame(long j) {
            this.f4805a = j;
            this.f4807c.postFrameCallbackDelayed(this, 500L);
        }

        @Override // android.os.Handler.Callback
        public final boolean handleMessage(Message message) {
            int i10 = message.what;
            if (i10 == 0) {
                this.f4807c = Choreographer.getInstance();
                return true;
            }
            if (i10 == 1) {
                int i11 = this.f4808d + 1;
                this.f4808d = i11;
                if (i11 == 1) {
                    this.f4807c.postFrameCallback(this);
                }
                return true;
            }
            if (i10 != 2) {
                return false;
            }
            int i12 = this.f4808d - 1;
            this.f4808d = i12;
            if (i12 == 0) {
                this.f4807c.removeFrameCallback(this);
                this.f4805a = 0L;
            }
            return true;
        }
    }

    public i0(Context context) {
        float refreshRate = ((WindowManager) context.getSystemService("window")).getDefaultDisplay().getRefreshRate();
        this.f4795b = true;
        this.f4794a = a.f4804e;
        long j = (long) (1.0E9d / ((double) refreshRate));
        this.f4796c = j;
        this.f4797d = (j * 80) / 100;
    }
}
