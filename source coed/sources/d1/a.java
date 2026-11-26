package d1;

import android.animation.ValueAnimator;
import android.os.Build;
import android.os.Looper;
import android.view.Choreographer;
import androidx.mediarouter.media.b0;
import java.util.ArrayList;
import v.g;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final ThreadLocal<a> f21248i = new ThreadLocal<>();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final d f21253e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public c f21256h;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final g<b, Long> f21249a = new g();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList<b> f21250b = new ArrayList<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final C0207a f21251c = new C0207a();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final b0 f21252d = new b0(this, 4);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f21254f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f21255g = 1.0f;

    /* JADX INFO: renamed from: d1.a$a, reason: collision with other inner class name */
    public class C0207a {
        public C0207a() {
        }
    }

    public interface b {
        boolean a(long j);
    }

    public class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public d1.b f21258a;

        public c() {
        }

        public final boolean a() {
            boolean zUnregisterDurationScaleChangeListener = ValueAnimator.unregisterDurationScaleChangeListener(this.f21258a);
            this.f21258a = null;
            return zUnregisterDurationScaleChangeListener;
        }
    }

    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Choreographer f21260a = Choreographer.getInstance();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Looper f21261b = Looper.myLooper();
    }

    public a(d dVar) {
        this.f21253e = dVar;
    }

    /* JADX WARN: Type inference failed for: r2v3, types: [android.animation.ValueAnimator$DurationScaleChangeListener, d1.b] */
    public final void a(e eVar) {
        ArrayList<b> arrayList = this.f21250b;
        if (arrayList.size() == 0) {
            this.f21253e.f21260a.postFrameCallback(new d1.c(this.f21252d));
            if (Build.VERSION.SDK_INT >= 33) {
                this.f21255g = ValueAnimator.getDurationScale();
                if (this.f21256h == null) {
                    this.f21256h = new c();
                }
                final c cVar = this.f21256h;
                if (cVar.f21258a == null) {
                    ?? r10 = new ValueAnimator.DurationScaleChangeListener() { // from class: d1.b
                        @Override // android.animation.ValueAnimator.DurationScaleChangeListener
                        public final void onChanged(float f10) {
                            a.this.f21255g = f10;
                        }
                    };
                    cVar.f21258a = r10;
                    ValueAnimator.registerDurationScaleChangeListener(r10);
                }
            }
        }
        if (arrayList.contains(eVar)) {
            return;
        }
        arrayList.add(eVar);
    }
}
