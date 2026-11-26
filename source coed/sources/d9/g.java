package d9;

import android.content.Context;
import android.graphics.Typeface;
import android.text.TextPaint;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f21645c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f21646d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final WeakReference<b> f21648f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public i9.d f21649g;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TextPaint f21643a = new TextPaint(1);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a f21644b = new a();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f21647e = true;

    public class a extends k7.c {
        public a() {
        }

        @Override // k7.c
        public final void o(int i10) {
            g gVar = g.this;
            gVar.f21647e = true;
            b bVar = gVar.f21648f.get();
            if (bVar != null) {
                bVar.a();
            }
        }

        @Override // k7.c
        public final void p(Typeface typeface, boolean z10) {
            if (z10) {
                return;
            }
            g gVar = g.this;
            gVar.f21647e = true;
            b bVar = gVar.f21648f.get();
            if (bVar != null) {
                bVar.a();
            }
        }
    }

    public interface b {
        void a();

        int[] getState();

        boolean onStateChange(int[] iArr);
    }

    public g(b bVar) {
        this.f21648f = new WeakReference<>(null);
        this.f21648f = new WeakReference<>(bVar);
    }

    public final float a(String str) {
        if (!this.f21647e) {
            return this.f21645c;
        }
        b(str);
        return this.f21645c;
    }

    public final void b(String str) {
        TextPaint textPaint = this.f21643a;
        this.f21645c = str == null ? 0.0f : textPaint.measureText((CharSequence) str, 0, str.length());
        this.f21646d = str != null ? Math.abs(textPaint.getFontMetrics().ascent) : 0.0f;
        this.f21647e = false;
    }

    public final void c(i9.d dVar, Context context) {
        if (this.f21649g != dVar) {
            this.f21649g = dVar;
            if (dVar != null) {
                TextPaint textPaint = this.f21643a;
                a aVar = this.f21644b;
                dVar.e(context, textPaint, aVar);
                b bVar = this.f21648f.get();
                if (bVar != null) {
                    textPaint.drawableState = bVar.getState();
                }
                dVar.d(context, textPaint, aVar);
                this.f21647e = true;
            }
            b bVar2 = this.f21648f.get();
            if (bVar2 != null) {
                bVar2.a();
                bVar2.onStateChange(bVar2.getState());
            }
        }
    }
}
