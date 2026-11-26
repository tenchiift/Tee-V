package sh;

import android.R;
import android.app.Activity;
import android.content.DialogInterface;
import android.os.Handler;
import android.os.Looper;
import android.view.KeyEvent;
import android.view.View;
import android.view.Window;
import android.widget.TextView;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import studio.scillarium.ottnavigator.ui.views.ChannelIconView;

/* JADX INFO: loaded from: classes4.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f33009a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ng.c f33010b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f33011c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final pc.l<ng.e, cc.r> f33012d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TextView f33013e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final View f33014f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final TextView f33015g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TextView f33016h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ChannelIconView f33017i;
    public final Handler j = new Handler(Looper.getMainLooper());

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public a f33018k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final androidx.appcompat.app.w f33019l;

    public static final class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ m f33020a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ ng.e f33021b;

        public a(ng.e eVar, m mVar) {
            this.f33020a = mVar;
            this.f33021b = eVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            m mVar = this.f33020a;
            androidx.appcompat.app.w wVar = mVar.f33019l;
            if (mVar.f33009a.isFinishing()) {
                return;
            }
            if (wVar.isShowing()) {
                cc.n nVar = ag.g0.f588c;
                try {
                    wVar.dismiss();
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                }
            }
            ng.e eVar = this.f33021b;
            if (eVar != null) {
                mVar.f33012d.invoke(eVar);
            }
        }
    }

    public static final class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ ng.e f33022a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ m f33023b;

        public b(ng.e eVar, m mVar) {
            this.f33022a = eVar;
            this.f33023b = mVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            double dDoubleValue;
            m mVar = this.f33023b;
            View view = mVar.f33014f;
            ng.e eVar = this.f33022a;
            try {
                if (eVar != null) {
                    view.setVisibility(0);
                    mVar.f33017i.c(eVar);
                    TextView textView = mVar.f33015g;
                    boolean z10 = vh.m1.f35931a;
                    textView.setText(vh.m1.g(mVar.f33010b, eVar));
                    TextView textView2 = mVar.f33016h;
                    ah.e2.f761a.getClass();
                    textView2.setText(ah.i0.u(ah.e2.f765e, this.f33022a, false, 0L, 6).r());
                } else {
                    view.setVisibility(4);
                }
                a aVar = new a(eVar, mVar);
                Handler handler = mVar.j;
                long jT = kg.g3.f26669e3.t(true);
                List listAsList = Arrays.asList("Huge", "Giant");
                kg.g3 g3Var = kg.g3.V0;
                if (dc.s.U(listAsList, g3Var.y(true))) {
                    Integer num = 2;
                    dDoubleValue = num.doubleValue();
                } else if (dc.s.U(Collections.singletonList("Large"), g3Var.y(true))) {
                    dDoubleValue = 1.5d;
                } else {
                    Integer num2 = 1;
                    dDoubleValue = num2.doubleValue();
                }
                handler.postDelayed(aVar, Math.max(jT, (long) (dDoubleValue * 1000)));
                mVar.f33018k = aVar;
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public m(Activity activity, ng.c cVar, int i10, pc.l<? super ng.e, cc.r> lVar) {
        Window window;
        this.f33009a = activity;
        this.f33010b = cVar;
        this.f33011c = i10;
        this.f33012d = lVar;
        androidx.appcompat.app.w wVar = new androidx.appcompat.app.w(activity, 0);
        this.f33019l = wVar;
        wVar.setOnKeyListener(new DialogInterface.OnKeyListener() { // from class: sh.l
            @Override // android.content.DialogInterface.OnKeyListener
            public final boolean onKey(DialogInterface dialogInterface, int i11, KeyEvent keyEvent) {
                int i12;
                int action = keyEvent.getAction();
                if (action != 0) {
                    if (action != 1) {
                        return false;
                    }
                    boolean zContains = vh.k0.f35917c.contains(Integer.valueOf(i11));
                    m mVar = this.f32996a;
                    if (zContains) {
                        mVar.a();
                        dialogInterface.dismiss();
                        return true;
                    }
                    if (i11 == 67) {
                        mVar.a();
                        mVar.f33011c /= 10;
                        mVar.b();
                        return true;
                    }
                    if (!vh.k0.f35915a.contains(Integer.valueOf(i11))) {
                        if (7 > i11 || i11 >= 17) {
                            return false;
                        }
                        mVar.a();
                        int i13 = mVar.f33011c;
                        if (i13 == 0) {
                            i12 = i11 - 7;
                        } else {
                            i12 = (i11 - 7) + (i13 * 10);
                        }
                        mVar.f33011c = i12;
                        if (i12 > 9999) {
                            mVar.f33011c = i12 % 10;
                        }
                        mVar.b();
                        return true;
                    }
                    mVar.a();
                    dialogInterface.dismiss();
                    ah.e2.f761a.getClass();
                    ah.v1 v1Var = ah.e2.f769i;
                    int i14 = mVar.f33011c;
                    ng.c cVar2 = mVar.f33010b;
                    v1Var.getClass();
                    ng.e eVarE = ah.v1.e(i14, true, cVar2);
                    if (eVarE != null) {
                        mVar.f33012d.invoke(eVarE);
                        return true;
                    }
                } else {
                    if (7 > i11 || i11 >= 17) {
                        return false;
                    }
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    if (!studio.scillarium.ottnavigator.b.a.a().l()) {
                        return false;
                    }
                }
                return true;
            }
        });
        if (kg.g3.f26665d4.l(true) && (window = wVar.getWindow()) != null) {
            window.clearFlags(2);
        }
        Window window2 = wVar.getWindow();
        if (window2 != null) {
            window2.setBackgroundDrawableResource(R.color.transparent);
        }
        Window window3 = wVar.getWindow();
        if (window3 != null) {
            window3.setGravity(8388613);
        }
        wVar.requestWindowFeature(1);
        wVar.setCancelable(true);
        wVar.setContentView(studio.scillarium.ottnavigator.R.layout.channel_number_switch_widget);
        this.f33013e = (TextView) wVar.findViewById(studio.scillarium.ottnavigator.R.id.number);
        this.f33014f = wVar.findViewById(studio.scillarium.ottnavigator.R.id.channel_frame);
        this.f33015g = (TextView) wVar.findViewById(studio.scillarium.ottnavigator.R.id.channel_title);
        this.f33016h = (TextView) wVar.findViewById(studio.scillarium.ottnavigator.R.id.show_title);
        this.f33017i = (ChannelIconView) wVar.findViewById(studio.scillarium.ottnavigator.R.id.icon);
        b();
        wVar.show();
    }

    public final void a() {
        a aVar = this.f33018k;
        if (aVar != null) {
            this.j.removeCallbacks(aVar);
            this.f33018k = null;
        }
    }

    public final void b() {
        this.f33013e.setText(String.valueOf(this.f33011c));
        ag.g0.d(new ah.c1(this, 13));
    }
}
