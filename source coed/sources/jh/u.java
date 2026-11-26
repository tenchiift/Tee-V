package jh;

import ag.h0;
import ah.c5;
import ah.m2;
import ah.r2;
import ah.u4;
import android.app.Activity;
import android.util.JsonReader;
import android.util.JsonToken;
import androidx.fragment.app.FragmentActivity;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import oh.s2;
import sh.a3;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.LauncherButtons;
import wh.k0;
import wh.t0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class u implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26015a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f26016b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f26017c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f26018d;

    public /* synthetic */ u(Object obj, Object obj2, Object obj3, int i10) {
        this.f26015a = i10;
        this.f26016b = obj;
        this.f26017c = obj2;
        this.f26018d = obj3;
    }

    @Override // pc.a
    public final Object invoke() throws IOException {
        String str;
        int i10 = 4;
        int i11 = 3;
        int i12 = 6;
        s2.a aVar = null;
        switch (this.f26015a) {
            case 0:
                final JsonReader jsonReader = (JsonReader) this.f26016b;
                final a0 a0Var = (a0) this.f26017c;
                kotlin.jvm.internal.y yVar = (kotlin.jvm.internal.y) this.f26018d;
                final a0.a aVar2 = new a0.a();
                JsonToken jsonTokenPeek = jsonReader.peek();
                int i13 = jsonTokenPeek == null ? -1 : a0.e.f25880a[jsonTokenPeek.ordinal()];
                if (i13 == 1) {
                    cc.n nVar = ag.k.f605a;
                    ag.k.d(jsonReader, new pc.l() { // from class: jh.y
                        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
                        /* JADX WARN: Code duplicated, block: B:51:0x0118  */
                        @Override // pc.l
                        public final Object invoke(Object obj) throws IOException {
                            JsonReader jsonReader2 = jsonReader;
                            String strA = a0.a((String) obj, jsonReader2);
                            if (strA == null) {
                                return cc.r.f5602a;
                            }
                            a0 a0Var2 = a0Var;
                            a0.a aVar3 = aVar2;
                            switch (strA) {
                                case "episode":
                                    aVar3.f25838a = jsonReader2.nextInt();
                                    break;
                                case "drmkey":
                                    cc.n nVar2 = ag.k.f605a;
                                    aVar3.f25846i = h0.E(ag.k.b(jsonReader2, strA, a0Var2.f25837k));
                                    break;
                                case "runtime_attr_url":
                                    cc.n nVar3 = ag.k.f605a;
                                    aVar3.f25842e = ag.k.b(jsonReader2, strA, a0Var2.f25837k);
                                    break;
                                case "source_format":
                                    cc.n nVar4 = ag.k.f605a;
                                    aVar3.f25843f = qg.c.a.a(ag.k.b(jsonReader2, strA, a0Var2.f25837k));
                                    break;
                                case "drm":
                                    cc.n nVar5 = ag.k.f605a;
                                    aVar3.f25845h = h0.E(ag.k.b(jsonReader2, strA, a0Var2.f25837k));
                                    break;
                                case "info":
                                    a0.b bVar = new a0.b();
                                    ag.k.d(jsonReader2, new u4(a0Var2, jsonReader2, bVar, 2));
                                    aVar3.f25841d = bVar;
                                    break;
                                case "name":
                                    cc.n nVar6 = ag.k.f605a;
                                    aVar3.f25840c = xc.n.l0(ag.k.b(jsonReader2, strA, a0Var2.f25837k)).toString();
                                    break;
                                case "part":
                                    aVar3.f25839b = jsonReader2.nextInt();
                                    break;
                                case "video":
                                    cc.n nVar7 = ag.k.f605a;
                                    aVar3.f25844g = xc.n.l0(ag.k.b(jsonReader2, strA, a0Var2.f25837k)).toString();
                                    break;
                                case "headers":
                                    cc.n nVar8 = fh.g.f22922a;
                                    aVar3.f25847k = fh.g.a.b(jsonReader2, strA, a0Var2.f25837k);
                                    break;
                                case "drmdata":
                                    cc.n nVar9 = ag.k.f605a;
                                    aVar3.j = h0.E(ag.k.b(jsonReader2, strA, a0Var2.f25837k));
                                    break;
                                default:
                                    cc.n nVar10 = ag.g0.f588c;
                                    jsonReader2.skipValue();
                                    break;
                            }
                            return cc.r.f5602a;
                        }
                    });
                } else if (i13 != 2) {
                    cc.n nVar2 = ag.g0.f588c;
                    jsonReader.skipValue();
                } else {
                    cc.n nVar3 = ag.k.f605a;
                    aVar2.f25844g = xc.n.l0(ag.k.b(jsonReader, "episodes", a0Var.f25837k)).toString();
                }
                int i14 = yVar.f27029a + 1;
                yVar.f27029a = i14;
                if (aVar2.f25838a == 0) {
                    aVar2.f25838a = i14;
                }
                return aVar2;
            case 1:
                String str2 = (String) this.f26016b;
                List list = (List) this.f26017c;
                Activity activity = (Activity) this.f26018d;
                LauncherButtons.f33641f.getClass();
                LauncherButtons.a.c(activity, str2, list);
                return cc.r.f5602a;
            case 2:
                og.o oVar = (og.o) this.f26016b;
                String str3 = (String) this.f26017c;
                s2 s2Var = (s2) this.f26018d;
                String[] strArr = xa.k.f36809a;
                og.n nVar4 = oVar.f30081c;
                pc.a<String> aVar3 = oVar.f30080b;
                int iOrdinal = nVar4.ordinal();
                if (iOrdinal == 0) {
                    a3 a3Var = new a3((String) aVar3.invoke(), false, null, 14);
                    a3.p(a3Var, str3, 2);
                    FragmentActivity fragmentActivityK = s2Var.K();
                    ah.a.f(121886876893184L, strArr);
                    a3Var.q(fragmentActivityK, new c5(s2Var, 8), new bg.e(str3, s2Var, oVar, i11));
                } else {
                    if (iOrdinal != 1) {
                        throw new cc.h();
                    }
                    s2Var.getClass();
                    sh.h hVar = new sh.h((String) aVar3.invoke(), new r2(s2Var, 10), i10);
                    s2.a aVar4 = s2Var.V;
                    if (aVar4 == null) {
                        ah.a.f(121148142518272L, strArr);
                    } else {
                        aVar = aVar4;
                    }
                    FragmentActivity fragmentActivityK2 = s2Var.K();
                    ah.a.f(121156732452864L, strArr);
                    hVar.g(fragmentActivityK2);
                }
                return cc.r.f5602a;
            case 3:
                th.m mVar = (th.m) this.f26016b;
                Map map = (Map) this.f26017c;
                List list2 = (List) this.f26018d;
                th.m.a aVar5 = mVar.f34520d;
                mh.p<Object> pVar = aVar5.f34528h;
                if (pVar == null) {
                    pVar = null;
                }
                pVar.f(map.get(dc.s.b0(list2)), null);
                mh.p<Object> pVar2 = aVar5.f34528h;
                (pVar2 != null ? pVar2 : null).e();
                return cc.r.f5602a;
            case 4:
                String str4 = (String) this.f26016b;
                String str5 = (String) this.f26017c;
                m2 m2Var = (m2) this.f26018d;
                t0 t0Var = wh.a.f36431a;
                if (t0Var == null || (str = t0Var.f36539a) == null) {
                    return cc.r.f5602a;
                }
                String[] strArr2 = xa.j.f36808a;
                wh.a.a(new nh.k(m2Var, i12), new zf.a(ah.a.f(3049426780160L, strArr2), ah.a.f(3083786518528L, strArr2), i10, dc.b0.g(new cc.j(ah.a.f(3113851289600L, strArr2), str), new cc.j(ah.a.f(3148211027968L, strArr2), str4), new cc.j(ah.a.f(3178275799040L, strArr2), str5))));
                return cc.r.f5602a;
            default:
                k0 k0Var = (k0) this.f26016b;
                String str6 = (String) this.f26017c;
                String str7 = (String) this.f26018d;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.password);
                ah.a.f(6270652252160L, xa.j.f36808a);
                new a3(string, false, null, 6).q(k0Var.f36490a, new m2(k0Var, 23), new fh.f(k0Var, str6, str7, i12));
                return cc.r.f5602a;
        }
    }
}
