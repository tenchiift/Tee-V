package ag;

import ah.a4;
import ah.e2;
import ah.r1;
import android.app.ActivityManager;
import android.content.Context;
import android.util.SparseArray;
import com.applovin.impl.v8;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import defpackage.nl;
import fh.i0;
import j$.util.DesugarTimeZone;
import java.io.File;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.concurrent.ScheduledThreadPoolExecutor;
import kg.g3;
import kg.v0;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class e0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f577a;

    public /* synthetic */ e0(int i10) {
        this.f577a = i10;
    }

    public /* synthetic */ e0(studio.scillarium.ottnavigator.b bVar) {
        this.f577a = 4;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = 4;
        int i11 = 3;
        boolean z10 = false;
        switch (this.f577a) {
            case 0:
                int iAvailableProcessors = Runtime.getRuntime().availableProcessors();
                ScheduledThreadPoolExecutor scheduledThreadPoolExecutor = new ScheduledThreadPoolExecutor(Math.min(12, Math.max(6, iAvailableProcessors)));
                scheduledThreadPoolExecutor.setThreadFactory(new g0.a());
                scheduledThreadPoolExecutor.setMaximumPoolSize(Math.max(16, iAvailableProcessors * 2));
                return scheduledThreadPoolExecutor;
            case 1:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return Integer.valueOf(((ActivityManager) studio.scillarium.ottnavigator.b.a.a().getSystemService("activity")).getLargeMemoryClass() * aw.fU);
            case 2:
                return i0.values();
            case 3:
                return ah.a.f(21187073671168L, xa.k.f36809a);
            case 4:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                ArrayList arrayListA = new a4().a(true);
                if (!arrayListA.isEmpty()) {
                    int size = arrayListA.size();
                    int i12 = 0;
                    while (i12 < size) {
                        int i13 = i12 + 1;
                        bh.a aVar = (bh.a) arrayListA.get(i12);
                        cc.n nVar = g0.f588c;
                        try {
                            aVar.a();
                        } catch (Exception e10) {
                            cc.n nVar2 = g0.f588c;
                            g0.b(e10, null);
                        }
                        i12 = i13;
                    }
                }
                Context context = cg.k.f5863a;
                Context context2 = cg.k.f5863a;
                File file = new File((context2 != null ? context2 : null).getFilesDir(), "blob2");
                file.mkdirs();
                cg.k.f5867e = new eg.d(file, false);
                d7.j.f21510b = new w();
                if (kg.a.f26501h && g3.f26701k3.l(false)) {
                    cc.n nVar3 = g0.f588c;
                    long jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a;
                    x<SparseArray<String>> xVar = lg.a.f27900a;
                    if (jCurrentTimeMillis < nl.f29247a.m() || !vh.p.h()) {
                        long jCurrentTimeMillis2 = System.currentTimeMillis() + g0.f586a;
                        while (true) {
                            if (!z10) {
                                cc.n nVar4 = g0.f588c;
                                z10 = true;
                            }
                            try {
                                Thread.sleep(100L);
                                break;
                            } catch (InterruptedException unused) {
                            }
                            cc.n nVar5 = g0.f588c;
                            Integer num = 10;
                            if (((long) (num.doubleValue() * 1000)) + jCurrentTimeMillis2 >= System.currentTimeMillis() + g0.f586a) {
                                long jCurrentTimeMillis3 = System.currentTimeMillis() + g0.f586a;
                                x<SparseArray<String>> xVar2 = lg.a.f27900a;
                                if (jCurrentTimeMillis3 >= nl.f29247a.m() && vh.p.h()) {
                                    break;
                                }
                            } else {
                                break;
                            }
                        }
                    }
                }
                if (v0.a.f26946i) {
                    e2.f(e2.f761a, new ah.s(i10));
                }
                e2 e2Var = e2.f761a;
                Long lValueOf = Long.valueOf(h0.t(5));
                r1 r1Var = new r1(i11);
                e2Var.getClass();
                e2.e(lValueOf, r1Var);
                return cc.r.f5602a;
            case 5:
                return new gg.a(89);
            case 6:
                return ah.a.f(152041842278400L, xa.k.f36809a);
            case 7:
                return ah.a.f(153068339462144L, xa.k.f36809a);
            case 8:
                String[] strArr = xa.k.f36809a;
                return dc.b0.g(new cc.j(ah.a.f(159467840733184L, strArr), new cc.j(0, Integer.valueOf(R.string.settings_codec_auto))), new cc.j(ah.a.f(159489315569664L, strArr), new cc.j(1, Integer.valueOf(R.string.settings_codec_hard))), new cc.j(ah.a.f(159510790406144L, strArr), new cc.j(6, Integer.valueOf(R.string.hardware_codec_exo1))), new cc.j(ah.a.f(159532265242624L, strArr), new cc.j(5, Integer.valueOf(R.string.cfg_codec_system))), new cc.j(ah.a.f(159562330013696L, strArr), new cc.j(3, Integer.valueOf(R.string.settings_codec_soft_vlc))), new cc.j(ah.a.f(159600984719360L, strArr), new cc.j(4, Integer.valueOf(R.string.settings_codec_external))));
            case 9:
                return g3.values();
            case 10:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.radio_stations);
                ah.a.f(116599772151808L, xa.k.f36809a);
                return string;
            case 11:
                return Boolean.valueOf(v0.a.f26939b);
            case 12:
                return new pg.o();
            case 13:
                int i14 = ShowDescriptionView.U;
                return new fh.c();
            case 14:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_pip_title);
            case 15:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_show_timetable_title);
            case 16:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.pla_menu_type_grid), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.on_bottom), ")");
            case 17:
                return cc.r.f5602a;
            case 18:
                return ah.a.f(44732084387840L, xa.k.f36809a);
            case 19:
                SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss'Z'");
                simpleDateFormat.setTimeZone(DesugarTimeZone.getTimeZone("UTC"));
                return simpleDateFormat;
            case 20:
                return ah.a.f(17721035063296L, xa.k.f36809a);
            default:
                return ah.a.f(17201344020480L, xa.k.f36809a);
        }
    }
}
