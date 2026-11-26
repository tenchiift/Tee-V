package n;

import ag.w;
import android.view.View;
import android.view.animation.Interpolator;
import java.util.ArrayList;
import t0.p0;
import t0.q0;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Interpolator f28562c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public q0 f28563d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f28564e;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f28561b = -1;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final a f28565f = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList<p0> f28560a = new ArrayList<>();

    public class a extends w {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f28566a = false;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f28567b = 0;

        public a() {
        }

        @Override // ag.w, t0.q0
        public final void a() {
            if (this.f28566a) {
                return;
            }
            this.f28566a = true;
            q0 q0Var = g.this.f28563d;
            if (q0Var != null) {
                q0Var.a();
            }
        }

        @Override // t0.q0
        public final void b() {
            int i10 = this.f28567b + 1;
            this.f28567b = i10;
            g gVar = g.this;
            if (i10 == gVar.f28560a.size()) {
                q0 q0Var = gVar.f28563d;
                if (q0Var != null) {
                    q0Var.b();
                }
                this.f28567b = 0;
                this.f28566a = false;
                gVar.f28564e = false;
            }
        }
    }

    public final void a() {
        if (this.f28564e) {
            ArrayList<p0> arrayList = this.f28560a;
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                p0 p0Var = arrayList.get(i10);
                i10++;
                p0Var.b();
            }
            this.f28564e = false;
        }
    }

    public final void b() {
        View view;
        if (this.f28564e) {
            return;
        }
        ArrayList<p0> arrayList = this.f28560a;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            p0 p0Var = arrayList.get(i10);
            i10++;
            p0 p0Var2 = p0Var;
            long j = this.f28561b;
            if (j >= 0) {
                p0Var2.c(j);
            }
            Interpolator interpolator = this.f28562c;
            if (interpolator != null && (view = p0Var2.f33948a.get()) != null) {
                view.animate().setInterpolator(interpolator);
            }
            if (this.f28563d != null) {
                p0Var2.d(this.f28565f);
            }
            View view2 = p0Var2.f33948a.get();
            if (view2 != null) {
                view2.animate().start();
            }
        }
        this.f28564e = true;
    }
}
