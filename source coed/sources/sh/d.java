package sh;

import android.app.Activity;
import android.content.DialogInterface;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.os.PowerManager;
import android.view.KeyEvent;
import android.view.View;
import android.view.Window;
import android.widget.FrameLayout;
import java.lang.ref.WeakReference;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public abstract class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f32750a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public w4 f32751b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final vh.m1.a f32752c = new vh.m1.a();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public PowerManager.WakeLock f32753d;

    public d(int i10) {
        this.f32750a = i10;
    }

    public final void a(Activity activity) {
        w4 w4Var = this.f32751b;
        if (w4Var == null) {
            w4Var = null;
        }
        Float f10 = lh.q.f27955b;
        if (f10 != null) {
            float fFloatValue = f10.floatValue();
            if (fFloatValue < 1.0f) {
                View view = new View(activity);
                view.setBackgroundColor(-16777216);
                view.setAlpha(fFloatValue);
                w4Var.addContentView(view, new FrameLayout.LayoutParams(-1, -1));
            }
        }
        if (g()) {
            w4 w4Var2 = this.f32751b;
            if (w4Var2 == null) {
                w4Var2 = null;
            }
            Window window = w4Var2.getWindow();
            if (window != null) {
                window.setLayout(-1, -1);
            }
        }
        w4 w4Var3 = this.f32751b;
        if (w4Var3 == null) {
            w4Var3 = null;
        }
        w4Var3.setOnKeyListener(new DialogInterface.OnKeyListener() { // from class: sh.b
            @Override // android.content.DialogInterface.OnKeyListener
            public final boolean onKey(DialogInterface dialogInterface, int i10, KeyEvent keyEvent) {
                kg.e3 e3VarD;
                d dVar = this.f32701a;
                if (dVar.f32752c.a(i10, keyEvent)) {
                    return true;
                }
                if (keyEvent.getAction() == 0 && !vh.k0.f35916b.contains(Integer.valueOf(i10)) && !vh.k0.f35915a.contains(Integer.valueOf(i10))) {
                    w4 w4Var4 = dVar.f32751b;
                    if (w4Var4 == null) {
                        w4Var4 = null;
                    }
                    if (w4Var4.isShowing() && (e3VarD = vh.h0.d(i10, null)) != kg.e3.f26561h && dVar.f(e3VarD)) {
                        w4 w4Var5 = dVar.f32751b;
                        (w4Var5 != null ? w4Var5 : null).dismiss();
                        return true;
                    }
                }
                dVar.j(i10, keyEvent);
                return false;
            }
        });
        w4 w4Var4 = this.f32751b;
        View viewFindViewById = (w4Var4 != null ? w4Var4 : null).findViewById(k());
        if (viewFindViewById == null) {
            cc.n nVar = ag.g0.f588c;
            return;
        }
        if (this instanceof w) {
            viewFindViewById.setBackgroundColor(Color.parseColor("#d0000000"));
        }
        if (b()) {
            vh.e.b(new ah.v2(viewFindViewById, 10));
        }
    }

    public boolean b() {
        return !(this instanceof oh.h3);
    }

    public boolean c() {
        return true;
    }

    public void d() {
        w4 w4Var = this.f32751b;
        if (w4Var == null) {
            w4Var = null;
        }
        if (w4Var.isShowing()) {
            w4 w4Var2 = this.f32751b;
            (w4Var2 != null ? w4Var2 : null).dismiss();
        }
    }

    public final void e(Activity activity) {
        w4 w4Var = new w4(activity, this.f32750a, new ch.f(this, 12));
        this.f32751b = w4Var;
        try {
            Window window = w4Var.getWindow();
            if (window != null) {
                window.addFlags(2);
            }
            w4 w4Var2 = this.f32751b;
            if (w4Var2 == null) {
                w4Var2 = null;
            }
            Window window2 = w4Var2.getWindow();
            if (window2 != null) {
                window2.setBackgroundDrawable(new ColorDrawable(0));
            }
            w4 w4Var3 = this.f32751b;
            if (w4Var3 == null) {
                w4Var3 = null;
            }
            w4Var3.setCancelable(!(this instanceof a));
            w4 w4Var4 = this.f32751b;
            if (w4Var4 == null) {
                w4Var4 = null;
            }
            w4Var4.requestWindowFeature(1);
            boolean z10 = vh.m1.f35931a;
            w4 w4Var5 = this.f32751b;
            if (w4Var5 == null) {
                w4Var5 = null;
            }
            vh.m1.b(w4Var5.getWindow());
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }

    public boolean f(kg.e3 e3Var) {
        return false;
    }

    public boolean g() {
        return !(this instanceof a);
    }

    public abstract int h();

    public void i() {
    }

    public void j(int i10, KeyEvent keyEvent) {
    }

    public int k() {
        return R.id.content_wrapper;
    }

    public final void l(Integer num) {
        if (num.intValue() > 0) {
            w4 w4Var = this.f32751b;
            if (w4Var == null) {
                w4Var = null;
            }
            if (w4Var.isShowing()) {
                WeakReference weakReference = new WeakReference(this);
                ah.e2 e2Var = ah.e2.f761a;
                ah.z0 z0Var = new ah.z0(12, weakReference, num);
                e2Var.getClass();
                ah.e2.e(num, z0Var);
            }
        }
    }

    public void m(Activity activity) {
        e(activity);
        w4 w4Var = this.f32751b;
        if (w4Var == null) {
            w4Var = null;
        }
        boolean z10 = vh.m1.f35931a;
        w4Var.setContentView(vh.m1.y(activity) ? n() : h());
        a(activity);
    }

    public int n() {
        return h();
    }
}
