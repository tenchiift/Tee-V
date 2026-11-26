package hh;

import ah.e2;
import android.os.Handler;
import android.util.JsonReader;
import androidx.fragment.app.FragmentActivity;
import com.ramotion.fluidslider.FluidSlider;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Locale;
import kg.z0;
import org.videolan.libvlc.LibVLC;
import sh.r2;
import studio.scillarium.ottnavigator.ui.Bread;
import vh.j1;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class p implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24113a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f24114b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f24115c;

    public /* synthetic */ p(int i10, Object obj, Object obj2) {
        this.f24113a = i10;
        this.f24114b = obj;
        this.f24115c = obj2;
    }

    public /* synthetic */ p(JsonReader jsonReader, String str, ArrayList arrayList) {
        this.f24113a = 3;
        this.f24115c = jsonReader;
        this.f24114b = arrayList;
    }

    public /* synthetic */ p(fg.c cVar, JsonReader jsonReader, String str) {
        this.f24113a = 7;
        this.f24114b = cVar;
        this.f24115c = jsonReader;
    }

    /* JADX WARN: Code duplicated, block: B:45:0x0139  */
    /* JADX WARN: Code duplicated, block: B:56:0x016c  */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        pc.a<String> aVar;
        String strE;
        int i10 = this.f24113a;
        String[] strArr = xa.k.f36809a;
        int i11 = 0;
        String str = null;
        Object obj2 = this.f24115c;
        Object obj3 = this.f24114b;
        switch (i10) {
            case 0:
                ArrayList arrayList = (ArrayList) obj3;
                v vVar = (v) obj2;
                ag.m mVar = (ag.m) obj;
                int iX = mVar.f608a.x();
                cc.n nVar = ag.g0.f588c;
                if (ag.h0.t(20) + (((long) iX) * 1000) >= System.currentTimeMillis() + ag.g0.f586a) {
                    mVar.a(new t(mVar, arrayList, vVar, i11));
                }
                break;
            case 1:
                FragmentActivity fragmentActivity = (FragmentActivity) obj3;
                ng.c cVar = (ng.c) obj2;
                ng.e eVar = (ng.e) obj;
                if (cVar != null) {
                    str = cVar.f29019c;
                } else {
                    ng.c cVar2 = eVar.f29048f;
                    if (cVar2 != null) {
                        str = cVar2.f29019c;
                    }
                }
                nh.u.a.a(fragmentActivity, 0, eVar, null, new Bread(str, eVar.f29043a), 0L, null, false, false, 0, 992);
                break;
            case 2:
                studio.scillarium.ottnavigator.f.d dVar = (studio.scillarium.ottnavigator.f.d) obj2;
                float fFloatValue = ((Float) obj).floatValue();
                studio.scillarium.ottnavigator.f.a aVar2 = ((studio.scillarium.ottnavigator.f) obj3).f33540c;
                String strH = j1.h((long) (fFloatValue * (aVar2 != null ? aVar2 : null).f33566e));
                FluidSlider fluidSlider = dVar.f33577f;
                if (xc.l.w(strH, "0:", false)) {
                    strH = xc.n.c0(':', strH, strH);
                }
                fluidSlider.setBubbleText(strH);
                break;
            case 3:
                JsonReader jsonReader = (JsonReader) obj2;
                ArrayList arrayList2 = (ArrayList) obj3;
                String str2 = (String) obj;
                if (kotlin.jvm.internal.l.a(str2, com.huawei.openalliance.ad.constant.w.ck)) {
                    String strE2 = ag.h0.E(jsonReader.nextString());
                    if (strE2 != null) {
                        arrayList2.add(strE2);
                    }
                } else if (kotlin.jvm.internal.l.a(str2, "id")) {
                    jsonReader.skipValue();
                } else {
                    cc.n nVar2 = ag.g0.f588c;
                    jsonReader.skipValue();
                }
                break;
            case 4:
                z0 z0Var = (z0) obj3;
                kg.k kVar = (kg.k) obj2;
                sh.h.c cVar3 = (sh.h.c) obj;
                pc.l<kg.k, String> lVar = z0Var.f26988b;
                cg.z zVar = z0Var.f26995i;
                if (lVar == null || (strE = (String) lVar.invoke(kVar)) == null) {
                    aVar = zVar.f5935k;
                    if (aVar != null || (strE = (String) aVar.invoke()) == null) {
                        strE = null;
                    } else if (strE.length() > 0) {
                        StringBuilder sb2 = new StringBuilder();
                        char cCharAt = strE.charAt(0);
                        strE = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), strE, 1);
                    }
                } else {
                    if (strE.length() > 0) {
                        StringBuilder sb3 = new StringBuilder();
                        char cCharAt2 = strE.charAt(0);
                        strE = a0.g.e(sb3, Character.isLowerCase(cCharAt2) ? a4.c.q(cCharAt2, Locale.getDefault()) : String.valueOf(cCharAt2), strE, 1);
                    }
                    if (strE == null) {
                        aVar = zVar.f5935k;
                        if (aVar != null) {
                            strE = null;
                        } else {
                            strE = null;
                        }
                    }
                }
                cVar3.f32828b = strE;
                cVar3.a(zVar.a());
                pc.l<kg.k, CharSequence> lVar2 = z0Var.f26990d;
                cVar3.f32830d = lVar2 != null ? (CharSequence) lVar2.invoke(kVar) : null;
                break;
            case 5:
                pc.a aVar3 = (pc.a) obj2;
                ah.a.f(125571958833152L, strArr);
                ah.r rVarP = ((ng.c) obj3).p();
                rVarP.getClass();
                ah.a.f(125559073931264L, strArr);
                rVarP.f993g = ag.h0.E((String) obj);
                cc.r rVar = cc.r.f5602a;
                e2.f761a.getClass();
                e2.f769i.m();
                if (aVar3 != null) {
                    aVar3.invoke();
                }
                break;
            case 6:
                r2.c cVar4 = (r2.c) obj3;
                int iIncrementAndGet = cVar4.f33252x.incrementAndGet();
                cc.n nVar3 = ag.g0.f588c;
                Integer num = 500;
                long jLongValue = num.longValue();
                r2.c.b bVar = new r2.c.b(iIncrementAndGet, cVar4, (String) obj, (r2) obj2);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(bVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(bVar, jLongValue);
                }
                break;
            case 7:
                fg.c cVar5 = (fg.c) obj3;
                JsonReader jsonReader2 = (JsonReader) obj2;
                String str3 = (String) obj;
                ah.a.f(46660524703744L, strArr);
                if (kotlin.jvm.internal.l.a(str3, wg.a.f36405d.getValue())) {
                    cVar5.f22874g = ((long) jsonReader2.nextInt()) * 1000;
                } else if (kotlin.jvm.internal.l.a(str3, wg.a.f36406e.getValue())) {
                    cVar5.f22875h = ((long) jsonReader2.nextInt()) * 1000;
                } else if (kotlin.jvm.internal.l.a(str3, wg.a.f36407f.getValue())) {
                    String strNextString = jsonReader2.nextString();
                    ah.a.f(46677704572928L, strArr);
                    cVar5.f22868a = strNextString;
                } else {
                    cc.n nVar4 = ag.g0.f588c;
                    xa.k.a(46746424049664L);
                    jsonReader2.skipValue();
                }
                break;
            default:
                zg.c cVar6 = (zg.c) obj3;
                pc.a aVar4 = (pc.a) obj2;
                cVar6.f37668s = (LibVLC) obj;
                cVar6.b();
                if (aVar4 != null) {
                    aVar4.invoke();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
