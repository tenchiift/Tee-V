package sh;

import android.app.Activity;
import android.view.View;
import android.widget.TextView;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class e3 extends d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f32777e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f32778f;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e3(int i10, String str) {
        super(23);
        ah.a.f(141063905869824L, xa.k.f36809a);
        this.f32777e = i10;
        this.f32778f = str;
    }

    @Override // sh.d
    public final int h() {
        return R.layout.tutorial_widget;
    }

    @Override // sh.d
    public final void m(Activity activity) {
        ah.a.f(141085380706304L, xa.k.f36809a);
        super.m(activity);
        cc.n nVar = ag.g0.f588c;
        final long jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
        w4 w4Var = this.f32751b;
        if (w4Var == null) {
            w4Var = null;
        }
        ((TextView) w4Var.findViewById(R.id.main_text)).setText(this.f32778f);
        w4 w4Var2 = this.f32751b;
        if (w4Var2 == null) {
            w4Var2 = null;
        }
        View viewFindViewById = w4Var2.findViewById(R.id.button_ok);
        boolean z10 = vh.m1.f35931a;
        vh.m1.a(viewFindViewById);
        viewFindViewById.setOnClickListener(new View.OnClickListener() { // from class: sh.c3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                cc.n nVar2 = ag.g0.f588c;
                Integer num = 1;
                if (jCurrentTimeMillis + ((long) (num.doubleValue() * 1000)) < System.currentTimeMillis() + ag.g0.f586a) {
                    e3 e3Var = this;
                    int i10 = e3Var.f32777e;
                    cg.z zVar = kg.f3.N;
                    String strC = zVar.c();
                    ArrayList arrayList = new ArrayList(strC != null ? xc.n.X(strC, new String[]{","}, 0, 6) : dc.u.f21755a);
                    String strValueOf = String.valueOf(i10);
                    if (!arrayList.contains(strValueOf)) {
                        arrayList.add(strValueOf);
                        zVar.e(dc.s.h0(arrayList, ",", null, null, null, 62));
                    }
                    e3Var.d();
                }
            }
        });
        w4 w4Var3 = this.f32751b;
        if (w4Var3 == null) {
            w4Var3 = null;
        }
        View viewFindViewById2 = w4Var3.findViewById(R.id.button_never_show);
        vh.m1.a(viewFindViewById2);
        viewFindViewById2.setOnClickListener(new View.OnClickListener() { // from class: sh.d3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                cc.n nVar2 = ag.g0.f588c;
                Integer num = 1;
                if (jCurrentTimeMillis + ((long) (num.doubleValue() * 1000)) < System.currentTimeMillis() + ag.g0.f586a) {
                    e3 e3Var = this;
                    int i10 = e3Var.f32777e;
                    cg.z zVar = kg.f3.N;
                    String strC = zVar.c();
                    ArrayList arrayList = new ArrayList(strC != null ? xc.n.X(strC, new String[]{","}, 0, 6) : dc.u.f21755a);
                    String strValueOf = String.valueOf(i10);
                    if (!arrayList.contains(strValueOf)) {
                        arrayList.add(strValueOf);
                        zVar.e(dc.s.h0(arrayList, ",", null, null, null, 62));
                    }
                    kg.f3.O.e(Boolean.TRUE);
                    e3Var.d();
                }
            }
        });
        w4 w4Var4 = this.f32751b;
        (w4Var4 != null ? w4Var4 : null).show();
    }
}
