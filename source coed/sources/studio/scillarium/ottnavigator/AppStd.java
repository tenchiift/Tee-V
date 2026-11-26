package studio.scillarium.ottnavigator;

import ag.g0;
import ag.w;
import ag.z;
import ah.a3;
import ah.i4;
import ah.j;
import ah.n1;
import ah.r4;
import android.os.Build;
import androidx.appcompat.app.q;
import cc.n;
import dc.s;
import fh.v;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import kg.f3;
import kg.g3;
import kg.v0;
import vh.p;
import wh.n0;
import wh.p0;
import wh.s0;
import xa.k;
import ze.l;

/* JADX INFO: loaded from: classes4.dex */
public final class AppStd extends b implements ze.c {
    public static final /* synthetic */ int j = 0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final List<l> f33391i;

    public AppStd() {
        List<l> list = yh.a.f37220a;
        this.f33391i = yh.a.f37220a;
    }

    @Override // ze.c
    public final List<l> b() {
        return this.f33391i;
    }

    @Override // studio.scillarium.ottnavigator.b
    public final List<Integer> d() {
        return Collections.singletonList(8);
    }

    @Override // studio.scillarium.ottnavigator.b
    public final String e() {
        return ah.a.f(7135109181427290300L, xa.a.f36799a);
    }

    @Override // studio.scillarium.ottnavigator.b
    public final String f() {
        return ah.a.f(7135109048283304124L, xa.a.f36799a);
    }

    @Override // studio.scillarium.ottnavigator.b
    public final int[] g() {
        return new int[]{6907, 5957, 7229};
    }

    @Override // studio.scillarium.ottnavigator.b
    public final String h() {
        return ah.a.f(7135108936614154428L, xa.a.f36799a);
    }

    @Override // studio.scillarium.ottnavigator.b
    public final String j() {
        return ah.a.f(7135108988153761980L, xa.a.f36799a);
    }

    @Override // studio.scillarium.ottnavigator.b
    public final String k() {
        return ah.a.f(7135108970973892796L, xa.a.f36799a);
    }

    /* JADX WARN: Code duplicated, block: B:12:0x018b  */
    @Override // studio.scillarium.ottnavigator.b
    public final void m() {
        boolean z10;
        char c10 = 1;
        v0.a.f26946i = true;
        v0.a.f26948l = true;
        boolean z11 = kg.a.f26494a;
        String[] strArr = xa.a.f36799a;
        kg.a.f26495b = ah.a.f(7135108923729252540L, strArr);
        kg.a.f26497d = ah.a.f(7135108803470168252L, strArr);
        a.f33449b.putAll(Collections.singletonMap(g3.f26772x.f26789a, ah.a.f(7135108657441280188L, strArr)));
        int i10 = 2;
        hg.b.f24013b = new v(i10);
        String str = (String) s.n0(Arrays.asList(ah.a.f(7135108635966443708L, strArr), ah.a.f(7135108567246966972L, strArr)), sc.d.f32657a);
        n1 n1Var = og.h.f29942d;
        List<String> listAsList = Arrays.asList(ah.a.f(7135108511412392124L, strArr), ah.a.f(7135108481347621052L, strArr), ah.a.f(7135108459872784572L, strArr));
        String[] strArr2 = k.f36809a;
        ah.a.f(35540854374400L, strArr2);
        og.h.f29947i = listAsList;
        og.h.f29942d = new n1(str, 1 == true ? 1 : 0);
        z<String, cg.z> zVar = cg.z.f5923m;
        int i11 = 0;
        cg.z.a.b(og.h.f29949l, og.h.f29948k);
        if (Build.VERSION.SDK_INT >= 24) {
            v0.f26934a = new fh.e(9);
        }
        og.h.f29944f = new jg.b(str, i11);
        a3 a3Var = new a3(4);
        ah.a.f(35472134897664L, strArr2);
        og.h.f29945g = a3Var;
        ah.s sVar = new ah.s(3);
        ah.a.f(35506494636032L, strArr2);
        og.h.f29946h = sVar;
        og.h.j = new r4(str, c10 == true ? 1 : 0);
        s0 s0Var = new s0(new j(i10));
        p0.f36523a = s0Var;
        cg.z.a.b(p0.a.f36524a, p0.a.f36525b, p0.a.f36526c);
        v0.f26936c = new gh.j(19);
        v0.f26937d = new n0(i11);
        v0.f26935b = new ah.e(22);
        dh.j jVar = this.f33464a;
        if (jVar != null) {
            n nVar = new n(new i4(s0Var, 15));
            ah.a.f(24923695218688L, strArr2);
            jVar.f21856e = nVar;
            dh.j.a aVar = (dh.j.a) nVar.getValue();
            aVar.getClass();
            ah.a.f(26396869001216L, strArr2);
            aVar.f21858a = jVar;
        }
        kg.a.f26507o = new a4.c();
        w wVar = vf.a.f35505a;
        vf.a.f35505a = new wf.a(Collections.singletonList(xf.b.f36857a), Collections.singletonList(yf.b.f37206a));
        vf.a.f35506b = true;
        n nVar2 = g0.f588c;
        if (q.b(3, ((long) f3.f26604c.d()) * 1000) < System.currentTimeMillis() + g0.f586a) {
            n nVar3 = p.f35950a;
            z10 = p.k() ? false : true;
        }
        vf.a.f35506b = z10;
        if (q.b(14, 1774905323798L) < System.currentTimeMillis() + g0.f586a) {
            return;
        }
        og.v.a aVar2 = og.v.f30088p;
        ag.d dVar = new ag.d(5);
        aVar2.getClass();
        og.v.f30089q = dVar;
    }

    @Override // studio.scillarium.ottnavigator.b
    public final void n() {
        CopyOnWriteArrayList<xh.c> copyOnWriteArrayList = xh.b.f36922a;
        zh.e eVar = new zh.e();
        eVar.f37680a = true;
        CopyOnWriteArrayList<xh.c> copyOnWriteArrayList2 = xh.b.f36922a;
        copyOnWriteArrayList2.add(eVar);
        yh.b bVar = new yh.b();
        bVar.f37221a = true;
        copyOnWriteArrayList2.add(bVar);
    }
}
