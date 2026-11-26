package androidx.appcompat.view.menu;

import android.content.Context;
import android.graphics.Point;
import android.graphics.Rect;
import android.view.Display;
import android.view.Gravity;
import android.view.View;
import android.view.WindowManager;
import android.widget.PopupWindow;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f1649a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h f1650b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f1651c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f1652d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public View f1653e;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f1655g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public m.a f1656h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public k f1657i;
    public PopupWindow.OnDismissListener j;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f1654f = 8388611;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final a f1658k = new a();

    public class a implements PopupWindow.OnDismissListener {
        public a() {
        }

        @Override // android.widget.PopupWindow.OnDismissListener
        public final void onDismiss() {
            l.this.c();
        }
    }

    public l(Context context, h hVar, View view, boolean z10, int i10, int i11) {
        this.f1649a = context;
        this.f1650b = hVar;
        this.f1653e = view;
        this.f1651c = z10;
        this.f1652d = i10;
    }

    public final k a() {
        k qVar;
        if (this.f1657i == null) {
            Context context = this.f1649a;
            Display defaultDisplay = ((WindowManager) context.getSystemService("window")).getDefaultDisplay();
            Point point = new Point();
            defaultDisplay.getRealSize(point);
            if (Math.min(point.x, point.y) >= context.getResources().getDimensionPixelSize(R.dimen.abc_cascading_menus_min_smallest_width)) {
                qVar = new d(context, this.f1653e, this.f1652d, this.f1651c);
            } else {
                qVar = new q(this.f1649a, this.f1650b, this.f1653e, this.f1652d, this.f1651c);
            }
            qVar.j(this.f1650b);
            qVar.q(this.f1658k);
            qVar.l(this.f1653e);
            qVar.c(this.f1656h);
            qVar.m(this.f1655g);
            qVar.o(this.f1654f);
            this.f1657i = qVar;
        }
        return this.f1657i;
    }

    public final boolean b() {
        k kVar = this.f1657i;
        return kVar != null && kVar.a();
    }

    public void c() {
        this.f1657i = null;
        PopupWindow.OnDismissListener onDismissListener = this.j;
        if (onDismissListener != null) {
            onDismissListener.onDismiss();
        }
    }

    public final void d(int i10, int i11, boolean z10, boolean z11) {
        k kVarA = a();
        kVarA.r(z11);
        if (z10) {
            if ((Gravity.getAbsoluteGravity(this.f1654f, this.f1653e.getLayoutDirection()) & 7) == 5) {
                i10 -= this.f1653e.getWidth();
            }
            kVarA.p(i10);
            kVarA.s(i11);
            int i12 = (int) ((this.f1649a.getResources().getDisplayMetrics().density * 48.0f) / 2.0f);
            kVarA.f1648a = new Rect(i10 - i12, i11 - i12, i10 + i12, i11 + i12);
        }
        kVarA.show();
    }
}
