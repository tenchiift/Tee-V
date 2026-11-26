package androidx.core.view.insets;

import android.content.res.Configuration;
import android.graphics.RectF;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.ViewGroup;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.WeakHashMap;
import t0.i0;
import t0.p0;
import t0.t0;
import t0.x0;

/* JADX INFO: loaded from: classes.dex */
public final class SystemBarStateMonitor {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final View f2583a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList<b> f2584b = new ArrayList<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public l0.b f2585c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public l0.b f2586d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f2587e;

    public class a extends t0.b {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final HashMap<t0, Integer> f2590b = new HashMap<>();

        public a() {
        }

        @Override // t0.t0.b
        public final void a(t0 t0Var) {
            ArrayList<b> arrayList = SystemBarStateMonitor.this.f2584b;
            if ((t0Var.f33951a.d() & 519) != 0) {
                this.f2590b.remove(t0Var);
                for (int size = arrayList.size() - 1; size >= 0; size--) {
                    arrayList.get(size).b();
                }
            }
        }

        @Override // t0.t0.b
        public final void b(t0 t0Var) {
            ArrayList<b> arrayList = SystemBarStateMonitor.this.f2584b;
            if ((t0Var.f33951a.d() & 519) != 0) {
                for (int size = arrayList.size() - 1; size >= 0; size--) {
                    arrayList.get(size).a();
                }
            }
        }

        @Override // t0.t0.b
        public final x0 c(x0 x0Var, List<t0> list) {
            ArrayList<b> arrayList = SystemBarStateMonitor.this.f2584b;
            RectF rectF = new RectF(1.0f, 1.0f, 1.0f, 1.0f);
            for (int size = list.size() - 1; size >= 0; size--) {
                t0 t0Var = list.get(size);
                Integer num = this.f2590b.get(t0Var);
                if (num != null) {
                    int iIntValue = num.intValue();
                    float fA = t0Var.f33951a.a();
                    if ((iIntValue & 1) != 0) {
                        rectF.left = fA;
                    }
                    if ((iIntValue & 2) != 0) {
                        rectF.top = fA;
                    }
                    if ((iIntValue & 4) != 0) {
                        rectF.right = fA;
                    }
                    if ((iIntValue & 8) != 0) {
                        rectF.bottom = fA;
                    }
                }
            }
            l0.b.b(x0Var.f33986a.f(519), x0Var.f33986a.f(64));
            for (int size2 = arrayList.size() - 1; size2 >= 0; size2--) {
                arrayList.get(size2).e();
            }
            return x0Var;
        }

        @Override // t0.t0.b
        public final t0.a d(t0 t0Var, t0.a aVar) {
            if ((t0Var.f33951a.d() & 519) != 0) {
                l0.b bVar = aVar.f33953b;
                l0.b bVar2 = aVar.f33952a;
                int i10 = bVar.f27036a != bVar2.f27036a ? 1 : 0;
                if (bVar.f27037b != bVar2.f27037b) {
                    i10 |= 2;
                }
                if (bVar.f27038c != bVar2.f27038c) {
                    i10 |= 4;
                }
                if (bVar.f27039d != bVar2.f27039d) {
                    i10 |= 8;
                }
                this.f2590b.put(t0Var, Integer.valueOf(i10));
            }
            return aVar;
        }
    }

    public interface b {
        void a();

        void b();

        void c();

        void d(l0.b bVar, l0.b bVar2);

        void e();
    }

    public SystemBarStateMonitor(final ViewGroup viewGroup) {
        l0.b bVar = l0.b.f27035e;
        this.f2585c = bVar;
        this.f2586d = bVar;
        Drawable background = viewGroup.getBackground();
        this.f2587e = background instanceof ColorDrawable ? ((ColorDrawable) background).getColor() : 0;
        View view = new View(viewGroup.getContext()) { // from class: androidx.core.view.insets.SystemBarStateMonitor.1
            @Override // android.view.View
            public final void onConfigurationChanged(Configuration configuration) {
                SystemBarStateMonitor systemBarStateMonitor = SystemBarStateMonitor.this;
                ArrayList<b> arrayList = systemBarStateMonitor.f2584b;
                Drawable background2 = viewGroup.getBackground();
                int color = background2 instanceof ColorDrawable ? ((ColorDrawable) background2).getColor() : 0;
                if (systemBarStateMonitor.f2587e != color) {
                    systemBarStateMonitor.f2587e = color;
                    for (int size = arrayList.size() - 1; size >= 0; size--) {
                        arrayList.get(size).c();
                    }
                }
            }
        };
        this.f2583a = view;
        view.setWillNotDraw(true);
        androidx.core.view.insets.a aVar = new androidx.core.view.insets.a(this);
        WeakHashMap<View, p0> weakHashMap = i0.f33904a;
        i0.d.l(view, aVar);
        i0.u(view, new a());
        viewGroup.addView(view, 0);
    }
}
