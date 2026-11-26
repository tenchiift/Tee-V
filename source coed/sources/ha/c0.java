package ha;

import ag.h0;
import android.text.TextUtils;
import com.google.android.gms.cast.ApplicationMetadata;
import com.google.android.gms.cast.internal.zzy;
import com.google.android.gms.cast.zzar;
import com.huawei.openalliance.ad.ppskit.beans.inner.CountryCodeBean;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ad;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.opendevice.open.BaseWebActivity;
import com.huawei.opendevice.open.PpsAdActivity;

/* JADX INFO: loaded from: classes3.dex */
public final class c0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23874a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f23875b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f23876c;

    public /* synthetic */ c0(int i10, Object obj, Object obj2) {
        this.f23874a = i10;
        this.f23875b = obj;
        this.f23876c = obj2;
    }

    public c0(m2.a aVar, t2.p pVar) {
        this.f23874a = 2;
        this.f23876c = aVar;
        this.f23875b = pVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        String str;
        boolean z10;
        boolean z11;
        boolean z12;
        int i10 = this.f23874a;
        Object obj = this.f23876c;
        Object obj2 = this.f23875b;
        switch (i10) {
            case 0:
                PpsAdActivity ppsAdActivity = (PpsAdActivity) obj2;
                boolean zC = com.huawei.openalliance.ad.ppskit.s.a(ppsAdActivity).c();
                lw.b("PrivacyUrlUtil", "config ad info url, isChina: %s.", Boolean.valueOf(zC));
                String strC = h0.c(ppsAdActivity, zC);
                z zVarA = h0.a(strC);
                String strH = h0.h(ppsAdActivity, strC);
                if (zC) {
                    str = strC;
                } else {
                    str = (ad.b(strC, null) || ad.c(strC, null) || ad.d(strC, null)) ? CountryCodeBean.OVERSEA : "NOSERVICE";
                }
                String str2 = de.a(ppsAdActivity, "hiad_adInfoPath") + str;
                String strD = a9.a.d(strH, str2);
                String strK = h0.k(ppsAdActivity, strC);
                if (TextUtils.isEmpty(strK)) {
                    lw.b("PrivacyUrlUtil", "configAdInfoUrl grs url return null or empty, use local defalut url.");
                } else {
                    strD = a9.a.d(strK, str2);
                }
                h0.e(ppsAdActivity, zVarA, zC ? "20221030" : "20221216");
                h0.f(h0.i(strD, zVarA), (BaseWebActivity) obj, zVarA);
                break;
            case 1:
                zzy zzyVar = (zzy) obj;
                i7.c0 c0Var = ((i7.b0) obj2).f24427a;
                o7.b bVar = i7.c0.F;
                ApplicationMetadata applicationMetadata = zzyVar.f10634d;
                zzar zzarVar = zzyVar.f10636f;
                ApplicationMetadata applicationMetadata2 = c0Var.f24437s;
                j7.e0 e0Var = c0Var.C;
                if (!o7.a.d(applicationMetadata, applicationMetadata2)) {
                    c0Var.f24437s = applicationMetadata;
                    e0Var.c(applicationMetadata);
                }
                double d10 = zzyVar.f10631a;
                if (Double.isNaN(d10) || Math.abs(d10 - c0Var.u) <= 1.0E-7d) {
                    z10 = false;
                } else {
                    c0Var.u = d10;
                    z10 = true;
                }
                boolean z13 = zzyVar.f10632b;
                if (z13 != c0Var.f24439v) {
                    c0Var.f24439v = z13;
                    z10 = true;
                }
                o7.b bVar2 = i7.c0.F;
                bVar2.a("hasVolumeChanged=%b, mFirstDeviceStatusUpdate=%b", Boolean.valueOf(z10), Boolean.valueOf(c0Var.f24430l));
                if (e0Var != null && (z10 || c0Var.f24430l)) {
                    e0Var.f();
                }
                Double.isNaN(zzyVar.f10637g);
                int i11 = zzyVar.f10633c;
                if (i11 != c0Var.f24440w) {
                    c0Var.f24440w = i11;
                    z11 = true;
                } else {
                    z11 = false;
                }
                bVar2.a("hasActiveInputChanged=%b, mFirstDeviceStatusUpdate=%b", Boolean.valueOf(z11), Boolean.valueOf(c0Var.f24430l));
                if (e0Var != null && (z11 || c0Var.f24430l)) {
                    e0Var.a(c0Var.f24440w);
                }
                int i12 = zzyVar.f10635e;
                if (i12 != c0Var.f24441x) {
                    c0Var.f24441x = i12;
                    z12 = true;
                } else {
                    z12 = false;
                }
                bVar2.a("hasStandbyStateChanged=%b, mFirstDeviceStatusUpdate=%b", Boolean.valueOf(z12), Boolean.valueOf(c0Var.f24430l));
                if (e0Var != null && (z12 || c0Var.f24430l)) {
                    e0Var.e(c0Var.f24441x);
                }
                if (!o7.a.d(c0Var.f24442y, zzarVar)) {
                    c0Var.f24442y = zzarVar;
                }
                c0Var.f24430l = false;
                break;
            default:
                k2.k kVarC = k2.k.c();
                int i13 = m2.a.f28016d;
                kVarC.a(new Throwable[0]);
                ((m2.a) obj).f28017a.f((t2.p) obj2);
                break;
        }
    }
}
