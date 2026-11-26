package k;

import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.util.StateSet;

/* JADX INFO: loaded from: classes.dex */
public class d extends b {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public a f26089n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f26090o;

    public static class a extends b.c {
        public int[][] H;

        @Override // k.b.c
        public void e() {
            throw null;
        }

        public final int f(int[] iArr) {
            int[][] iArr2 = this.H;
            int i10 = this.f26071h;
            for (int i11 = 0; i11 < i10; i11++) {
                if (StateSet.stateSetMatches(iArr2[i11], iArr)) {
                    return i11;
                }
            }
            return -1;
        }
    }

    @Override // k.b, android.graphics.drawable.Drawable
    public final void applyTheme(Resources.Theme theme) {
        super.applyTheme(theme);
        onStateChange(getState());
    }

    @Override // k.b
    public void e(b.c cVar) {
        this.f26051a = cVar;
        int i10 = this.f26057g;
        if (i10 >= 0) {
            Drawable drawableD = cVar.d(i10);
            this.f26053c = drawableD;
            if (drawableD != null) {
                c(drawableD);
            }
        }
        this.f26054d = null;
        if (cVar instanceof a) {
            this.f26089n = (a) cVar;
        }
    }

    @Override // android.graphics.drawable.Drawable
    public boolean isStateful() {
        return true;
    }

    @Override // k.b, android.graphics.drawable.Drawable
    public Drawable mutate() {
        if (!this.f26090o) {
            super.mutate();
            this.f26089n.e();
            this.f26090o = true;
        }
        return this;
    }

    @Override // android.graphics.drawable.Drawable
    public boolean onStateChange(int[] iArr) {
        throw null;
    }
}
