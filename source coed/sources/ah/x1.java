package ah;

import android.os.Handler;
import android.os.Looper;
import java.io.File;
import java.util.Arrays;
import java.util.Iterator;
import java.util.Locale;
import studio.scillarium.ottnavigator.MainActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class x1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1087a;

    public /* synthetic */ x1(int i10) {
        this.f1087a = i10;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f1087a;
        String[] strArr = xa.k.f36809a;
        boolean z10 = false;
        switch (i10) {
            case 0:
                Iterator it = Arrays.asList(e2.f764d, e2.f769i, e2.f765e, e2.f766f, e2.f767g, e2.f768h).iterator();
                while (it.hasNext()) {
                    ((p) it.next()).c();
                }
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                dh.j jVar = studio.scillarium.ottnavigator.b.a.a().f33464a;
                if (jVar != null) {
                    jVar.f();
                }
                cc.n nVar = x3.f1092a;
                x3.f1096e = 0L;
                x3.f1097f = 0L;
                x3.f1098g = false;
                return cc.r.f5602a;
            case 1:
                return kg.g3.W.v();
            case 2:
                return new ch.o();
            case 3:
                boolean z11 = MainActivity.f33393p;
                return Boolean.valueOf(kg.g3.R1.l(true));
            case 4:
                String str = studio.scillarium.ottnavigator.b.f33463h.get("vod-series");
                if (str != null) {
                    return str;
                }
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.vod_folder_series);
                if (string.length() <= 0) {
                    return string;
                }
                StringBuilder sb2 = new StringBuilder();
                char cCharAt = string.charAt(0);
                return a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string, 1);
            case 5:
                cc.n nVar2 = vh.p.f35950a;
                if (vh.p.i()) {
                    return a.f(152857886064640L, strArr);
                }
                return studio.scillarium.ottnavigator.a.f33453f ? a.f(152866475999232L, strArr) : a.f(152875065933824L, strArr);
            case 6:
                cc.n nVar3 = vh.p.f35950a;
                return vh.p.i() ? a.f(152076202016768L, strArr) : a.f(152084791951360L, strArr);
            case 7:
                return dc.b0.g(new cc.j(a.f(160056251252736L, strArr), vh.c0.b.f35800b), new cc.j(a.f(160077726089216L, strArr), vh.c0.b.f35801c), new cc.j(a.f(160099200925696L, strArr), vh.c0.b.f35799a), new cc.j(a.f(160120675762176L, strArr), vh.c0.b.f35802d));
            case 8:
                return dc.b0.g(new cc.j(a.f(159141423218688L, strArr), Integer.valueOf(R.string.settings_player_pip_position_tl)), new cc.j(a.f(159154308120576L, strArr), Integer.valueOf(R.string.pos_center_top)), new cc.j(a.f(159167193022464L, strArr), Integer.valueOf(R.string.settings_player_pip_position_tr)), new cc.j(a.f(159180077924352L, strArr), Integer.valueOf(R.string.pos_center_left)), new cc.j(a.f(159192962826240L, strArr), Integer.valueOf(R.string.pos_center_right)), new cc.j(a.f(159205847728128L, strArr), Integer.valueOf(R.string.settings_player_pip_position_bl)), new cc.j(a.f(159218732630016L, strArr), Integer.valueOf(R.string.pos_center_bottom)), new cc.j(a.f(159231617531904L, strArr), Integer.valueOf(R.string.settings_player_pip_position_br)));
            case 9:
                return new nh.f.a(0);
            case 10:
                int i11 = ShowDescriptionView.U;
                return Boolean.valueOf(kg.g3.f26751t0.l(true));
            case 11:
                kg.g3.a aVar = kg.g3.f26686i;
                kg.g3 g3Var = kg.g3.P3;
                kg.g3.a.c(aVar, g3Var, ((int) g3Var.t(true)) < 0 ? "1" : "-1");
                return cc.r.f5602a;
            case 12:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.future_show_sheet_search_title);
            case 13:
                return new Handler(Looper.getMainLooper());
            case 14:
                return new ag.y();
            case 15:
                return Integer.valueOf((int) kg.g3.U.t(true));
            case 16:
                cc.n nVar4 = vh.p.f35950a;
                if (vh.p.g() || vh.p.f() || (!vh.p.i() && ((Boolean) vh.p.f35955f.getValue()).booleanValue())) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 17:
                return a.f(17931488460800L, strArr);
            default:
                cc.n nVar5 = ag.g0.f588c;
                long jCurrentTimeMillis = (System.currentTimeMillis() + ag.g0.f586a) - ag.h0.r(30);
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                File[] fileArrListFiles = studio.scillarium.ottnavigator.b.a.a().getCacheDir().listFiles();
                if (fileArrListFiles != null) {
                    for (File file : fileArrListFiles) {
                        if (xc.l.q(file.getPath(), ".cc", false) && file.lastModified() < jCurrentTimeMillis) {
                            file.delete();
                        }
                    }
                }
                return cc.r.f5602a;
        }
    }
}
