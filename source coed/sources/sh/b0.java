package sh;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.view.KeyEvent;
import android.view.View;
import android.view.Window;
import android.widget.TextView;
import com.applovin.impl.dc;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class b0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public TextView f32702a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f32703b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f32704c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f32705d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public TextView f32706e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public TextView f32707f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public TextView f32708g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public TextView f32709h;

    public b0() {
        cg.z zVar = kg.f3.f26600a;
        this.f32704c = kg.f3.f26615h0.d();
        this.f32705d = kg.f3.f26617i0.d();
    }

    @SuppressLint({"SetTextI18n"})
    public final void a() {
        TextView textView = this.f32706e;
        if (textView == null) {
            textView = null;
        }
        ag.x<SimpleDateFormat> xVar = vh.n.f35940a;
        double d10 = 1000L;
        textView.setText("– " + vh.n.a((long) (Integer.valueOf(this.f32704c).doubleValue() * d10)) + " ←");
        TextView textView2 = this.f32708g;
        if (textView2 == null) {
            textView2 = null;
        }
        textView2.setText("+ " + vh.n.a((long) (Integer.valueOf(this.f32704c).doubleValue() * d10)) + " →");
        TextView textView3 = this.f32707f;
        if (textView3 == null) {
            textView3 = null;
        }
        textView3.setText("– " + vh.n.a((long) (Integer.valueOf(this.f32705d).doubleValue() * d10)) + " ↓");
        TextView textView4 = this.f32709h;
        TextView textView5 = textView4 != null ? textView4 : null;
        textView5.setText("+ " + vh.n.a((long) (Integer.valueOf(this.f32705d).doubleValue() * d10)) + " ↑");
    }

    public final void b(final Activity activity, final pc.l<? super Integer, cc.r> lVar) {
        Window window;
        final androidx.appcompat.app.w wVar = new androidx.appcompat.app.w(activity, 0);
        if (kg.g3.f26665d4.l(true) && (window = wVar.getWindow()) != null) {
            window.clearFlags(2);
        }
        wVar.requestWindowFeature(1);
        wVar.setCancelable(true);
        wVar.setContentView(R.layout.manual_seek_widget);
        this.f32706e = (TextView) wVar.findViewById(R.id.minus1);
        this.f32707f = (TextView) wVar.findViewById(R.id.minus10);
        this.f32708g = (TextView) wVar.findViewById(R.id.plus1);
        this.f32709h = (TextView) wVar.findViewById(R.id.plus10);
        this.f32702a = (TextView) wVar.findViewById(R.id.status);
        View viewFindViewById = wVar.findViewById(R.id.ok);
        a();
        d();
        TextView textView = this.f32706e;
        if (textView == null) {
            textView = null;
        }
        textView.setOnClickListener(new oh.s1(this, 2));
        TextView textView2 = this.f32707f;
        if (textView2 == null) {
            textView2 = null;
        }
        textView2.setOnClickListener(new dc(this, 1));
        TextView textView3 = this.f32708g;
        if (textView3 == null) {
            textView3 = null;
        }
        textView3.setOnClickListener(new jg.f1(this, 3));
        TextView textView4 = this.f32709h;
        (textView4 != null ? textView4 : null).setOnClickListener(new com.google.android.material.datepicker.o(this, 3));
        viewFindViewById.setOnClickListener(new View.OnClickListener() { // from class: sh.y
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                int i10 = this.f33358a.f32703b;
                if (i10 != 0) {
                    lVar.invoke(Integer.valueOf(i10));
                }
                wVar.dismiss();
            }
        });
        viewFindViewById.setOnLongClickListener(new View.OnLongClickListener() { // from class: sh.z
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view) {
                this.f33374a.c(activity);
                return true;
            }
        });
        viewFindViewById.setOnKeyListener(new View.OnKeyListener() { // from class: sh.a0
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i10, KeyEvent keyEvent) {
                if (keyEvent.getAction() != 1 || keyEvent.isTracking()) {
                    return false;
                }
                int repeatCount = keyEvent.getRepeatCount();
                b0 b0Var = this.f32682a;
                if (repeatCount > 0) {
                    if (keyEvent.getRepeatCount() != 1 || !vh.k0.f35915a.contains(Integer.valueOf(i10))) {
                        return false;
                    }
                    b0Var.c(activity);
                    return true;
                }
                switch (i10) {
                    case 19:
                        b0Var.f32703b += b0Var.f32705d;
                        b0Var.d();
                        return true;
                    case 20:
                        b0Var.f32703b -= b0Var.f32705d;
                        b0Var.d();
                        return true;
                    case 21:
                        b0Var.f32703b -= b0Var.f32704c;
                        b0Var.d();
                        return true;
                    case 22:
                        b0Var.f32703b += b0Var.f32704c;
                        b0Var.d();
                        return true;
                    default:
                        return false;
                }
            }
        });
        viewFindViewById.requestFocus();
        wVar.show();
        vh.e.b(new ah.r2(wVar, 15));
        if (kg.f3.O.a()) {
            return;
        }
        boolean z10 = vh.m1.f35931a;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        Integer num = 10;
        vh.m1.B(activity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.hint_long_ok_menu), Long.valueOf((long) (num.doubleValue() * 1000)));
    }

    public final void c(Activity activity) {
        new kg.z0(false, new og.p(8), null, null, null, null, null, null, null, null, null, null, null, Arrays.asList(new kg.z0(false, new og.y(4), null, null, null, null, null, null, kg.f3.f26615h0, new kg.b2(28), null, null, null, null, new ch.h(this, 5), null, false, null, false, false, false, false, 8371453), new kg.z0(false, new og.w(2), null, null, null, null, null, null, kg.f3.f26617i0, new kg.j2(27), null, null, null, null, new ah.r4(this, 7), null, false, null, false, false, false, false, 8371453)), null, null, false, null, false, false, false, false, 8380413).a(activity, null);
    }

    public final void d() {
        TextView textView = this.f32702a;
        if (textView == null) {
            textView = null;
        }
        ag.x<SimpleDateFormat> xVar = vh.n.f35940a;
        textView.setText(vh.n.a((long) (Integer.valueOf(this.f32703b).doubleValue() * 1000)));
    }
}
