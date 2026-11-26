package ah;

import android.content.Context;
import android.graphics.Bitmap;
import com.huawei.openalliance.ad.ppskit.constant.et;
import j$.util.concurrent.ConcurrentHashMap;
import java.io.File;
import java.util.Iterator;
import java.util.Map;
import net.steamcrafted.materialiconlib.MaterialIconView;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class d0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f730a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f731b;

    public /* synthetic */ d0(Object obj, int i10) {
        this.f730a = i10;
        this.f731b = obj;
    }

    @Override // pc.a
    public final Object invoke() {
        ng.c cVar;
        String parent;
        fg.c cVar2;
        a3.g gVarA;
        dh.j jVar = null;
        boolean z10 = true;
        switch (this.f730a) {
            case 0:
                i0 i0Var = (i0) this.f731b;
                ConcurrentHashMap<String, ng.e> concurrentHashMap = i0Var.f824b.f833d;
                if (concurrentHashMap.isEmpty()) {
                    z10 = false;
                } else {
                    Iterator it = concurrentHashMap.entrySet().iterator();
                    do {
                        if (it.hasNext()) {
                            Map.Entry entry = (Map.Entry) it.next();
                            if (kotlin.jvm.internal.l.a(((ng.e) entry.getValue()).a("type"), "radio")) {
                                break;
                            }
                            cVar = ((ng.e) entry.getValue()).f29048f;
                        } else {
                            z10 = false;
                        }
                    } while ((cVar != null ? cVar.f29017a : null) != og.i.Radio);
                }
                i0Var.f829g = z10;
                return cc.r.f5602a;
            case 1:
                dh.j jVar2 = ((dh.d) this.f731b).f21858a;
                if (jVar2 != null) {
                    jVar = jVar2;
                } else {
                    a.f(26375394164736L, xa.k.f36809a);
                }
                jVar.g();
                return cc.r.f5602a;
            case 2:
                try {
                    File file = new File(xc.n.d0((String) this.f731b, et.f14873c));
                    if (file.exists() && (parent = file.getParent()) != null && xc.l.q(parent, "imgepg", false)) {
                        cc.n nVar = ag.g0.f588c;
                        file.setLastModified(System.currentTimeMillis() + ag.g0.f586a);
                    }
                    break;
                } catch (Exception unused) {
                }
                return cc.r.f5602a;
            case 3:
                studio.scillarium.ottnavigator.b bVar = (studio.scillarium.ottnavigator.b) this.f731b;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                a3.a.C0003a c0003a = new a3.a.C0003a();
                File cacheDir = bVar.getCacheDir();
                String[] strArr = xa.k.f36809a;
                a.f(27728308862976L, strArr);
                File fileB = nc.d.B(cacheDir, a.f(27801323307008L, strArr));
                String str = vd.z.f35459b;
                c0003a.f278a = vd.z.a.a(fileB);
                c0003a.f280c = 0.02d;
                return c0003a.a();
            case 4:
                studio.scillarium.ottnavigator.i iVar = (studio.scillarium.ottnavigator.i) this.f731b;
                studio.scillarium.ottnavigator.f.a aVar = iVar.f33616b.f33540c;
                jh.j jVar3 = (aVar != null ? aVar : null).f33567f;
                if (jVar3 != null && (cVar2 = jVar3.f25967c) != null) {
                    new xg.c(iVar.f33615a, cVar2, new gh.h(iVar, 3)).d();
                }
                return cc.r.f5602a;
            case 5:
                kotlin.jvm.internal.w wVar = (kotlin.jvm.internal.w) this.f731b;
                wVar.f27027a = !wVar.f27027a;
                return cc.r.f5602a;
            case 6:
                nh.u uVar = ((nh.l) this.f731b).f29142b;
                fg.c cVarM = uVar.m(false);
                if (cVarM != null) {
                    og.b0.f(uVar.f29190b.f29045c);
                    PlayerActivity.B(uVar.f29189a, 1, new ng.h(cVarM), uVar.f29190b, uVar.f29193e, 1, 0L, false, 96);
                }
                return cc.r.f5602a;
            case 7:
                return Integer.valueOf((int) ((nh.f0) this.f731b).f29123a.getResources().getDimension(R.dimen.play_menu_cell_edge_height3));
            case 8:
                String str2 = ((og.a0.a) this.f731b).f29893h;
                if (str2 == null) {
                    return null;
                }
                String[] strArr2 = xa.k.f36809a;
                ag.c0 c0VarA = ag.c0.a.a(4, a.f(99364068392960L, strArr2), null);
                ag.c0.c(c0VarA, a.f(99419902967808L, strArr2));
                ag.c0.c(c0VarA, a.f(kotlin.jvm.internal.l.a(kg.g3.f26787z3.y(true), "ts") ? 99458557673472L : 99484327477248L, strArr2));
                ag.c0.c(c0VarA, str2.concat(".m3u"));
                return c0VarA.f570a.build();
            case 9:
                ng.e eVar = (ng.e) this.f731b;
                String str3 = eVar.f29043a;
                cg.z zVar = kg.f3.f26627o;
                if (kotlin.jvm.internal.l.a(str3, zVar.c())) {
                    zVar.e(null);
                } else {
                    zVar.e(eVar.f29043a);
                }
                return cc.r.f5602a;
            case 10:
                r rVarP = ((ng.c) this.f731b).p();
                rVarP.getClass();
                Boolean bool = rVarP.f989c;
                rVarP.f989c = Boolean.valueOf(!(bool != null ? bool.booleanValue() : false));
                cc.r rVar = cc.r.f5602a;
                e2.f761a.getClass();
                e2.f769i.m();
                return cc.r.f5602a;
            case 11:
                ((oh.p1) this.f731b).V();
                return cc.r.f5602a;
            case 12:
                jh.j jVar4 = (jh.j) this.f731b;
                e2.f761a.getClass();
                e2.f768h.x(jVar4, false);
                return cc.r.f5602a;
            case 13:
                ((b0) this.f731b).invoke("cba");
                return cc.r.f5602a;
            case 14:
                return Integer.valueOf(((sh.q1) this.f731b).f33159e.f29189a.getResources().getDimensionPixelSize(R.dimen.play_menu_cell_width));
            case 15:
                MaterialIconView materialIconView = (MaterialIconView) this.f731b;
                int i10 = MaterialIconView.f29001e;
                return new td.a(materialIconView.getContext());
            case 16:
                ((wh.e) this.f731b).b();
                return cc.r.f5602a;
            case 17:
                ((wh.k0) this.f731b).b();
                return cc.r.f5602a;
            default:
                y2.d.a aVar2 = (y2.d.a) this.f731b;
                m3.q qVar = m3.q.f28053a;
                Context context = aVar2.f37006a;
                synchronized (qVar) {
                    try {
                        gVarA = m3.q.f28054b;
                        if (gVarA == null) {
                            a3.a.C0003a c0003a2 = new a3.a.C0003a();
                            Bitmap.Config[] configArr = m3.j.f28036a;
                            File cacheDir2 = context.getCacheDir();
                            if (cacheDir2 == null) {
                                throw new IllegalStateException("cacheDir == null");
                            }
                            cacheDir2.mkdirs();
                            File fileB2 = nc.d.B(cacheDir2, "image_cache");
                            String str4 = vd.z.f35459b;
                            c0003a2.f278a = vd.z.a.a(fileB2);
                            gVarA = c0003a2.a();
                            m3.q.f28054b = gVarA;
                        }
                    } catch (Throwable th2) {
                        throw th2;
                    }
                }
                return gVarA;
        }
    }
}
