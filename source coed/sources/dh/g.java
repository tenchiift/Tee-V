package dh;

import ag.g0;
import ah.a4;
import ah.d1;
import ah.e2;
import ah.l4;
import ah.m2;
import ah.p2;
import ah.q5;
import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.RectF;
import android.graphics.drawable.BitmapDrawable;
import android.media.AudioManager;
import cc.n;
import cc.r;
import cg.z;
import dc.m;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import kg.f3;
import kotlin.jvm.internal.l;
import mg.s;
import nh.u;
import og.a0;
import oh.i1;
import oh.k4;
import pc.p;
import sh.g2;
import sh.q1;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.StudioActivity;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity.b;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;
import studio.scillarium.ottnavigator.ui.views.StackedIconView;
import xa.k;
import z2.v;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class g implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f21846a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f21847b;

    public /* synthetic */ g(Object obj, int i10) {
        this.f21846a = i10;
        this.f21847b = obj;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // pc.a
    public final Object invoke() throws IOException {
        float fWidth;
        float fHeight;
        int i10;
        int i11;
        float fMax;
        int i12 = 0;
        int i13 = 1;
        switch (this.f21846a) {
            case 0:
                return ((j.a) ((j) this.f21847b).f21856e.getValue()).a();
            case 1:
                studio.scillarium.ottnavigator.b bVar = (studio.scillarium.ottnavigator.b) this.f21847b;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                int i14 = jg.a.f25653b | 64;
                if (i14 != jg.a.f25653b) {
                    jg.a.f25653b = i14;
                    CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
                    d1.b(new bg.d(2));
                }
                z zVar = f3.f26628p;
                j jVar = bVar.f33464a;
                zVar.e(Boolean.valueOf(jVar != null ? jVar.d() : false));
                e2.f761a.getClass();
                e2.f764d.getClass();
                p2.k(true);
                new a4().b();
                return r.f5602a;
            case 2:
                StackedIconView stackedIconView = (StackedIconView) this.f21847b;
                cc.j<Long, ? extends p<? super Activity, ? super studio.scillarium.ottnavigator.c, r>> jVar2 = studio.scillarium.ottnavigator.c.o0;
                if (vh.p.h()) {
                    stackedIconView.b("net");
                } else {
                    StackedIconView.a(stackedIconView, "net", 2291, null, null, 28);
                }
                n nVar = g0.f588c;
                long jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a;
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                studio.scillarium.ottnavigator.b.a.a().getClass();
                if (jCurrentTimeMillis > 1774905323798L) {
                    stackedIconView.b("time");
                } else {
                    StackedIconView.a(stackedIconView, "time", 1485, null, null, 28);
                }
                List<a0.a> list = a0.f29884c;
                if (!(list instanceof Collection) || !list.isEmpty()) {
                    Iterator<T> it = list.iterator();
                    while (true) {
                        if (it.hasNext()) {
                            if (((a0.a) it.next()).f29898n) {
                                StackedIconView.a(stackedIconView, "cache", 355, null, null, 28);
                                break;
                            }
                        } else {
                            stackedIconView.b("cache");
                        }
                    }
                } else {
                    stackedIconView.b("cache");
                }
                return r.f5602a;
            case 3:
                StudioActivity studioActivity = (StudioActivity) this.f21847b;
                int i15 = StudioActivity.u;
                studioActivity.y();
                return r.f5602a;
            case 4:
                ((studio.scillarium.ottnavigator.f) this.f21847b).i(1);
                return r.f5602a;
            case 5:
                BaseTopLevelActivity baseTopLevelActivity = (BaseTopLevelActivity) this.f21847b;
                int i16 = BaseTopLevelActivity.f33629l;
                return baseTopLevelActivity.new b();
            case 6:
                pc.a aVar = (pc.a) this.f21847b;
                e2.f761a.getClass();
                p2 p2Var = e2.f764d;
                String strF = ah.a.f(125825361903616L, k.f36809a);
                n nVar2 = g0.f588c;
                Long lValueOf = Long.valueOf(System.currentTimeMillis() + g0.f586a);
                p2Var.getClass();
                cg.k.l(strF, lValueOf.toString());
                e2.f765e.f826d = false;
                if (aVar != null) {
                    aVar.invoke();
                }
                return r.f5602a;
            case 7:
                ((i1) this.f21847b).b();
                return r.f5602a;
            case 8:
                jh.j jVar3 = (jh.j) this.f21847b;
                e2.f761a.getClass();
                e2.f768h.e(jVar3);
                return r.f5602a;
            case 9:
                ((k4) this.f21847b).a();
                return r.f5602a;
            case 10:
                s sVar = ((qh.a) this.f21847b).f31824c;
                a0 a0Var = a0.f29882a;
                sVar.invoke(a0.p(lg.a.a(26)));
                return r.f5602a;
            case 11:
                PlayerLayerOverlayView playerLayerOverlayView = (PlayerLayerOverlayView) this.f21847b;
                AudioManager audioManager = playerLayerOverlayView.f33778i;
                playerLayerOverlayView.f33771b.setProgress((audioManager != null ? audioManager : null).getStreamVolume(3));
                return r.f5602a;
            case 12:
                sh.r rVar = (sh.r) this.f21847b;
                e2.f761a.getClass();
                q5 q5Var = e2.f767g;
                ng.h hVar = rVar.f33210a;
                if (q5Var.f984b.f627a != 0) {
                    List<ag.z<String, q5.a>.a> listE = q5Var.f984b.e();
                    ArrayList arrayList = new ArrayList();
                    for (Object obj : listE) {
                        ag.z.a aVar2 = (ag.z.a) obj;
                        if (l.a(((q5.a) aVar2.f631b).f985a.f22876i, hVar.f29064a) && ((q5.a) aVar2.f631b).f985a.f22874g == hVar.u()) {
                            arrayList.add(obj);
                        }
                    }
                    if (!arrayList.isEmpty()) {
                        int size = arrayList.size();
                        while (i12 < size) {
                            Object obj2 = arrayList.get(i12);
                            i12++;
                            q5Var.f984b.i(((ag.z.a) obj2).f630a, null);
                        }
                    }
                }
                return r.f5602a;
            case 13:
                q1 q1Var = (q1) this.f21847b;
                u uVar = q1Var.f33159e;
                fg.c cVar = uVar.f29199l.f29133a;
                if (cVar != null) {
                    new xg.c(uVar.f29189a, cVar, new nh.k(q1Var, i13)).d();
                }
                return r.f5602a;
            case 14:
                g2 g2Var = (g2) this.f21847b;
                HashSet hashSet = new HashSet();
                List<a0.a> list2 = a0.f29884c;
                e2.f761a.getClass();
                e2.f764d.getClass();
                int[] iArrF = p2.f();
                if (iArrF.length == 0) {
                    List<a0.a> list3 = list2;
                    ArrayList arrayList2 = new ArrayList(m.O(list3));
                    Iterator<T> it2 = list3.iterator();
                    while (it2.hasNext()) {
                        arrayList2.add(Integer.valueOf(((a0.a) it2.next()).f29886a));
                    }
                    hashSet.addAll(arrayList2);
                } else {
                    hashSet.addAll(dc.k.B(iArrF));
                }
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                int i17 = 4;
                sh.h hVar2 = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_qs_provider_multiple), new m2(g2Var, 16), i17);
                for (a0.a aVar3 : list2) {
                    sh.h.d(hVar2, aVar3.f29889d, null, new s(i17, hashSet, aVar3), false, false, null, null, null, null, null, Boolean.valueOf(hashSet.contains(Integer.valueOf(aVar3.f29886a))), false, null, null, false, new l4(7, hashSet, aVar3), 64506);
                    i17 = 4;
                }
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_provider_select_apply), null, null, false, false, null, 306, null, null, null, null, false, null, null, false, new ag.a(9, hashSet, g2Var), 65470);
                hVar2.g(g2Var.f32793a);
                return r.f5602a;
            case 15:
                pc.a<r> aVar4 = ((tg.a) this.f21847b).f34462b;
                if (aVar4 != null) {
                    aVar4.invoke();
                }
                return r.f5602a;
            default:
                v vVar = (v) this.f21847b;
                z2.r rVar2 = vVar.f37338a;
                h3.l lVar = vVar.f37339b;
                vd.g gVarH = rVar2.h();
                try {
                    o3.g gVarF = new o3.j().f(gVarH.inputStream());
                    gVarH.close();
                    o3.g.e0 e0Var = gVarF.f29335a;
                    if (e0Var == null) {
                        throw new IllegalArgumentException("SVG document is empty");
                    }
                    o3.g.a aVar5 = e0Var.f29492o;
                    RectF rectF = aVar5 != null ? new RectF(aVar5.f29338a, aVar5.f29339b, aVar5.a(), aVar5.b()) : null;
                    if (vVar.f37340c && rectF != null) {
                        fWidth = rectF.width();
                        fHeight = rectF.height();
                    } else {
                        if (gVarF.f29335a == null) {
                            throw new IllegalArgumentException("SVG document is empty");
                        }
                        fWidth = gVarF.a().f29340c;
                        if (gVarF.f29335a == null) {
                            throw new IllegalArgumentException("SVG document is empty");
                        }
                        fHeight = gVarF.a().f29341d;
                    }
                    i3.f fVar = lVar.f23790e;
                    i3.g gVar = lVar.f23789d;
                    cc.j jVar4 = l.a(gVar, i3.g.f24197c) ? new cc.j(Float.valueOf(fWidth > 0.0f ? fWidth : 512.0f), Float.valueOf(fHeight > 0.0f ? fHeight : 512.0f)) : new cc.j(Float.valueOf(m3.i.a(gVar.f24198a, fVar)), Float.valueOf(m3.i.a(gVar.f24199b, fVar)));
                    float fFloatValue = ((Number) jVar4.f5588a).floatValue();
                    float fFloatValue2 = ((Number) jVar4.f5589b).floatValue();
                    if (fWidth <= 0.0f || fHeight <= 0.0f) {
                        int iM = a4.b.m(fFloatValue);
                        int iM2 = a4.b.m(fFloatValue2);
                        i10 = iM;
                        i11 = iM2;
                    } else {
                        float f10 = fFloatValue / fWidth;
                        float f11 = fFloatValue2 / fHeight;
                        int iOrdinal = lVar.f23790e.ordinal();
                        if (iOrdinal == 0) {
                            fMax = Math.max(f10, f11);
                        } else {
                            if (iOrdinal != 1) {
                                throw new cc.h();
                            }
                            fMax = Math.min(f10, f11);
                        }
                        i10 = (int) (fMax * fWidth);
                        i11 = (int) (fMax * fHeight);
                    }
                    if (rectF == null && fWidth > 0.0f && fHeight > 0.0f) {
                        o3.g.e0 e0Var2 = gVarF.f29335a;
                        if (e0Var2 == null) {
                            throw new IllegalArgumentException("SVG document is empty");
                        }
                        e0Var2.f29492o = new o3.g.a(0.0f, 0.0f, fWidth, fHeight);
                    }
                    o3.g.e0 e0Var3 = gVarF.f29335a;
                    if (e0Var3 == null) {
                        throw new IllegalArgumentException("SVG document is empty");
                    }
                    e0Var3.f29433r = o3.j.t("100%");
                    o3.g.e0 e0Var4 = gVarF.f29335a;
                    if (e0Var4 == null) {
                        throw new IllegalArgumentException("SVG document is empty");
                    }
                    e0Var4.f29434s = o3.j.t("100%");
                    Bitmap bitmapCreateBitmap = Bitmap.createBitmap(i10, i11, m3.i.b(lVar.f23787b));
                    lVar.f23796l.f23801a.get("coil#css");
                    Canvas canvas = new Canvas(bitmapCreateBitmap);
                    o3.f fVar2 = new o3.f();
                    fVar2.f29334b = new o3.g.a(0.0f, 0.0f, canvas.getWidth(), canvas.getHeight());
                    new o3.h(canvas).J(gVarF, fVar2);
                    return new z2.e(new BitmapDrawable(lVar.f23786a.getResources(), bitmapCreateBitmap), true);
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        jd.a.c(gVarH, th2);
                        throw th3;
                    }
                }
        }
    }
}
