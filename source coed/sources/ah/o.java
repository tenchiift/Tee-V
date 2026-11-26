package ah;

import android.content.ComponentName;
import android.content.Context;
import android.os.Build;
import com.google.android.material.carousel.CarouselLayoutManager;
import java.io.ByteArrayInputStream;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collection;
import java.util.LinkedHashSet;
import java.util.RandomAccess;
import java.util.Set;
import java.util.concurrent.ConcurrentSkipListSet;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class o implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f939a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f940b;

    public /* synthetic */ o(Object obj, int i10) {
        this.f939a = i10;
        this.f940b = obj;
    }

    /* JADX WARN: Code duplicated, block: B:35:0x0098  */
    @Override // java.lang.Runnable
    public final void run() {
        cg.s sVar;
        byte[] bArr;
        cg.s sVar2;
        byte[] bArr2;
        p0.f fVar;
        Context contextE;
        Object systemService = null;
        switch (this.f939a) {
            case 0:
                Runnable runnable = (Runnable) this.f940b;
                try {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    if (studio.scillarium.ottnavigator.b.a.a().f33466c) {
                        return;
                    }
                    runnable.run();
                    return;
                } catch (InterruptedException unused) {
                    return;
                } catch (Exception e10) {
                    og.b0.b(e10);
                    return;
                }
            case 1:
                d5 d5Var = (d5) this.f940b;
                ConcurrentSkipListSet<String> concurrentSkipListSet = d5Var.f744e;
                RandomAccess randomAccess = dc.u.f21755a;
                cg.l lVar = cg.l.u;
                lVar.getClass();
                cg.w wVarB = cg.k.b(lVar, null);
                if (wVarB != null && (sVar2 = (cg.s) wVarB.f5920d) != null && (bArr2 = sVar2.f5907b) != null) {
                    try {
                        ArrayList arrayList = new ArrayList();
                        ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(bArr2);
                        try {
                            oe.m mVarB = oe.g.b(byteArrayInputStream);
                            try {
                                ArrayList arrayListB = new ag.m(mVarB).b();
                                if (arrayListB != null) {
                                    arrayList.addAll(arrayListB);
                                }
                                mVarB.close();
                                byteArrayInputStream.close();
                                randomAccess = arrayList;
                                break;
                            } catch (Throwable th2) {
                                try {
                                    throw th2;
                                } catch (Throwable th3) {
                                    jd.a.c(mVarB, th2);
                                    throw th3;
                                }
                            }
                        } catch (Throwable th4) {
                            try {
                                throw th4;
                            } catch (Throwable th5) {
                                jd.a.c(byteArrayInputStream, th4);
                                throw th5;
                            }
                        }
                    } catch (Exception e11) {
                        ag.g0.b(e11, null);
                    }
                }
                concurrentSkipListSet.addAll((Collection) randomAccess);
                Set<String> set = dc.w.f21757a;
                cg.l lVar2 = cg.l.f5883t;
                lVar2.getClass();
                cg.w wVarB2 = cg.k.b(lVar2, null);
                if (wVarB2 != null && (sVar = (cg.s) wVarB2.f5920d) != null && (bArr = sVar.f5907b) != null) {
                    try {
                        LinkedHashSet linkedHashSet = new LinkedHashSet();
                        ByteArrayInputStream byteArrayInputStream2 = new ByteArrayInputStream(bArr);
                        try {
                            oe.m mVarB2 = oe.g.b(byteArrayInputStream2);
                            try {
                                ag.m mVar = new ag.m(mVarB2);
                                mVarB2.v();
                                ArrayList arrayListB2 = mVar.b();
                                if (arrayListB2 != null) {
                                    linkedHashSet.addAll(arrayListB2);
                                }
                                mVarB2.close();
                                byteArrayInputStream2.close();
                                set = linkedHashSet;
                                break;
                            } catch (Throwable th6) {
                                try {
                                    throw th6;
                                } catch (Throwable th7) {
                                    jd.a.c(mVarB2, th6);
                                    throw th7;
                                }
                            }
                        } catch (Throwable th8) {
                            try {
                                throw th8;
                            } catch (Throwable th9) {
                                jd.a.c(byteArrayInputStream2, th8);
                                throw th9;
                            }
                        }
                    } catch (Exception e12) {
                        ag.g0.b(e12, null);
                    }
                }
                d5Var.f746g = set;
                return;
            case 2:
                Context context = (Context) this.f940b;
                int i10 = Build.VERSION.SDK_INT;
                if (i10 >= 33) {
                    ComponentName componentName = new ComponentName(context, "androidx.appcompat.app.AppLocalesMetadataHolderService");
                    if (context.getPackageManager().getComponentEnabledSetting(componentName) != 1) {
                        if (i10 >= 33) {
                            v.b<WeakReference<androidx.appcompat.app.k>> bVar2 = androidx.appcompat.app.k.f1429g;
                            bVar2.getClass();
                            v.b.a aVar = new v.b.a();
                            while (aVar.hasNext()) {
                                androidx.appcompat.app.k kVar = (androidx.appcompat.app.k) ((WeakReference) aVar.next()).get();
                                if (kVar != null && (contextE = kVar.e()) != null) {
                                    systemService = contextE.getSystemService("locale");
                                    break;
                                }
                            }
                            if (systemService != null) {
                                fVar = new p0.f(new p0.i(androidx.appcompat.app.k.b.a(systemService)));
                            } else {
                                fVar = p0.f.f30757b;
                            }
                        } else {
                            fVar = androidx.appcompat.app.k.f1425c;
                            if (fVar == null) {
                                fVar = p0.f.f30757b;
                            }
                        }
                        if (fVar.f30758a.isEmpty()) {
                            String strB = h0.f.b(context);
                            Object systemService2 = context.getSystemService("locale");
                            if (systemService2 != null) {
                                androidx.appcompat.app.k.b.b(systemService2, androidx.appcompat.app.k.a.a(strB));
                            }
                        }
                        context.getPackageManager().setComponentEnabledSetting(componentName, 1, 1);
                    }
                }
                androidx.appcompat.app.k.f1428f = true;
                return;
            case 3:
                ((com.applovin.impl.g5) this.f940b).c();
                return;
            case 4:
                ((com.applovin.impl.n4) this.f940b).r();
                return;
            case 5:
                ((com.applovin.impl.sdk.g) this.f940b).i();
                return;
            case 6:
                ((fg.b) this.f940b).f22863a.evictAll();
                return;
            case 7:
                l6.l lVar3 = (l6.l) this.f940b;
                lVar3.B = true;
                lVar3.B();
                return;
            default:
                ((CarouselLayoutManager) this.f940b).h1();
                return;
        }
    }
}
