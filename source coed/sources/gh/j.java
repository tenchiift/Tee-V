package gh;

import ag.g0;
import ag.x;
import ah.b3;
import ah.e2;
import android.util.SparseArray;
import cc.r;
import dc.b0;
import dc.s;
import defpackage.nl;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import kg.z0;
import og.a0;
import og.u;
import oh.v3;
import sh.q1;
import sh.x1;
import studio.scillarium.ottnavigator.R;
import vh.p;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class j implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23565a;

    public /* synthetic */ j(int i10) {
        this.f23565a = i10;
    }

    public /* synthetic */ j(studio.scillarium.ottnavigator.b bVar) {
        this.f23565a = 1;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = 6;
        int i11 = 2;
        int i12 = 5;
        switch (this.f23565a) {
            case 0:
                List listAsList = Arrays.asList("sd", "hd", "hd 50fps", "fhd", "50fps", "uhd", "4k", "orig");
                ArrayList arrayList = new ArrayList(dc.m.O(listAsList));
                Iterator it = listAsList.iterator();
                while (it.hasNext()) {
                    arrayList.add(" " + ((String) it.next()));
                }
                return s.r0(arrayList, new l.b());
            case 1:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                x<SparseArray<String>> xVar = lg.a.f27900a;
                if (nl.f29247a.n() != 1101952) {
                    cc.n nVar = g0.f588c;
                    xa.k.a(27964532064256L);
                    e2.f761a.getClass();
                    e2.g();
                }
                return r.f5602a;
            case 2:
                return 1170;
            case 3:
                return ah.a.f(152943785410560L, xa.k.f36809a);
            case 4:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.animations);
                ah.a.f(152600188026880L, xa.k.f36809a);
                return string;
            case 5:
                String[] strArr = xa.k.f36809a;
                cc.n nVar2 = p.f35950a;
                if (p.i()) {
                    return ah.a.f(158583077470208L, strArr);
                }
                return p.j() ? ah.a.f(158608847273984L, strArr) : ah.a.f(158634617077760L, strArr);
            case 6:
                return b3.f660b.f21824b;
            case 7:
                return studio.scillarium.ottnavigator.c.b.f33488f.f33498a.invoke();
            case 8:
                og.i iVar = og.i.QuickSwitch;
                String[] strArr2 = xa.k.f36809a;
                String strF = ah.a.f(29025388986368L, strArr2);
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_qs_provider);
                ah.a.f(29064043692032L, strArr2);
                return new ng.c(iVar, strF, string2);
            case 9:
                String[] strArr3 = xa.k.f36809a;
                return b0.g(new cc.j(ah.a.f(36893769072640L, strArr3), 1), new cc.j(ah.a.f(36919538876416L, strArr3), 1), new cc.j(ah.a.f(36945308680192L, strArr3), 2), new cc.j(ah.a.f(36988258353152L, strArr3), 2), new cc.j(ah.a.f(37018323124224L, strArr3), 2), new cc.j(ah.a.f(37048387895296L, strArr3), 2), new cc.j(ah.a.f(37082747633664L, strArr3), 3), new cc.j(ah.a.f(37104222470144L, strArr3), 3), new cc.j(ah.a.f(37138582208512L, strArr3), 3), new cc.j(ah.a.f(37168646979584L, strArr3), 4), new cc.j(ah.a.f(37198711750656L, strArr3), 4), new cc.j(ah.a.f(37224481554432L, strArr3), 5), new cc.j(ah.a.f(37258841292800L, strArr3), 5), new cc.j(ah.a.f(37306085933056L, strArr3), 5), new cc.j(ah.a.f(37357625540608L, strArr3), 5));
            case 10:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                File file = new File(studio.scillarium.ottnavigator.b.a.a().getCacheDir(), "tmdb");
                if (!file.exists()) {
                    file.mkdirs();
                }
                return file;
            case 11:
                return r.f5602a;
            case 12:
                a0 a0Var = a0.f29882a;
                return Boolean.valueOf(!((Collection) a0.f29883b).isEmpty());
            case 13:
                q1.c cVar = q1.j;
                return q1.a.c();
            case 14:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_settings);
            case 15:
                return ah.a.f(44629005172736L, xa.k.f36809a);
            case 16:
                cc.n nVar3 = p.f35950a;
                return p.b().getApplicationInfo();
            case 17:
                return ah.a.f(16406775070720L, xa.k.f36809a);
            case 18:
                return ah.a.f(46484431044608L, xa.k.f36809a);
            default:
                boolean z10 = kg.a.f26494a;
                return new z0(false, new u(i12), null, null, new v3(i10), null, null, null, null, null, null, null, null, null, null, new x1(i11), false, null, false, false, false, false, 8355821);
        }
    }
}
