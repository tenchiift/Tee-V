package studio.scillarium.ottnavigator;

import ag.a0;
import ag.g0;
import ah.d5;
import ah.e2;
import ah.k5;
import android.annotation.SuppressLint;
import android.os.Handler;
import android.view.View;
import android.widget.FrameLayout;
import c5.c1;
import c5.n1;
import cc.r;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.ramotion.fluidslider.FluidSlider;
import dc.p;
import dc.s;
import g6.f0;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.concurrent.Semaphore;
import jg.q1;
import jh.j;
import kotlin.jvm.internal.l;
import sh.x;
import vh.h0;
import vh.j1;
import vh.m1;
import xa.k;
import xc.n;

/* JADX INFO: loaded from: classes4.dex */
public final class g extends pg.e.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ studio.scillarium.ottnavigator.f f33598a;

    public static final class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f33599a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Exception f33600b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ studio.scillarium.ottnavigator.f f33601c;

        public a(WeakReference weakReference, Exception exc, studio.scillarium.ottnavigator.f fVar) {
            this.f33599a = weakReference;
            this.f33600b = exc;
            this.f33601c = fVar;
        }

        /* JADX WARN: Code duplicated, block: B:35:0x0078 A[Catch: Exception -> 0x001d, TryCatch #0 {Exception -> 0x001d, blocks: (B:3:0x0007, B:5:0x000b, B:8:0x0015, B:13:0x0020, B:15:0x0026, B:17:0x002c, B:19:0x0034, B:33:0x0070, B:35:0x0078, B:37:0x007c, B:39:0x0082, B:43:0x0088, B:45:0x0090, B:49:0x0096, B:51:0x009c, B:53:0x00a6, B:59:0x00c0, B:61:0x00d9, B:63:0x00e0, B:65:0x0107, B:67:0x0132, B:69:0x013e, B:64:0x00fc, B:71:0x014a, B:75:0x0153, B:77:0x0157, B:79:0x015d, B:82:0x0165, B:84:0x0182, B:86:0x018e, B:21:0x003a, B:23:0x003e, B:26:0x0047, B:31:0x0068, B:29:0x0059), top: B:90:0x0007 }] */
        /* JADX WARN: Code duplicated, block: B:37:0x007c A[Catch: Exception -> 0x001d, TryCatch #0 {Exception -> 0x001d, blocks: (B:3:0x0007, B:5:0x000b, B:8:0x0015, B:13:0x0020, B:15:0x0026, B:17:0x002c, B:19:0x0034, B:33:0x0070, B:35:0x0078, B:37:0x007c, B:39:0x0082, B:43:0x0088, B:45:0x0090, B:49:0x0096, B:51:0x009c, B:53:0x00a6, B:59:0x00c0, B:61:0x00d9, B:63:0x00e0, B:65:0x0107, B:67:0x0132, B:69:0x013e, B:64:0x00fc, B:71:0x014a, B:75:0x0153, B:77:0x0157, B:79:0x015d, B:82:0x0165, B:84:0x0182, B:86:0x018e, B:21:0x003a, B:23:0x003e, B:26:0x0047, B:31:0x0068, B:29:0x0059), top: B:90:0x0007 }] */
        /* JADX WARN: Code duplicated, block: B:38:0x0081  */
        /* JADX WARN: Code duplicated, block: B:41:0x0086  */
        /* JADX WARN: Code duplicated, block: B:42:0x0087  */
        /* JADX WARN: Code duplicated, block: B:45:0x0090 A[Catch: Exception -> 0x001d, TryCatch #0 {Exception -> 0x001d, blocks: (B:3:0x0007, B:5:0x000b, B:8:0x0015, B:13:0x0020, B:15:0x0026, B:17:0x002c, B:19:0x0034, B:33:0x0070, B:35:0x0078, B:37:0x007c, B:39:0x0082, B:43:0x0088, B:45:0x0090, B:49:0x0096, B:51:0x009c, B:53:0x00a6, B:59:0x00c0, B:61:0x00d9, B:63:0x00e0, B:65:0x0107, B:67:0x0132, B:69:0x013e, B:64:0x00fc, B:71:0x014a, B:75:0x0153, B:77:0x0157, B:79:0x015d, B:82:0x0165, B:84:0x0182, B:86:0x018e, B:21:0x003a, B:23:0x003e, B:26:0x0047, B:31:0x0068, B:29:0x0059), top: B:90:0x0007 }] */
        /* JADX WARN: Code duplicated, block: B:47:0x0094  */
        /* JADX WARN: Code duplicated, block: B:48:0x0095  */
        /* JADX WARN: Code duplicated, block: B:51:0x009c A[Catch: Exception -> 0x001d, TryCatch #0 {Exception -> 0x001d, blocks: (B:3:0x0007, B:5:0x000b, B:8:0x0015, B:13:0x0020, B:15:0x0026, B:17:0x002c, B:19:0x0034, B:33:0x0070, B:35:0x0078, B:37:0x007c, B:39:0x0082, B:43:0x0088, B:45:0x0090, B:49:0x0096, B:51:0x009c, B:53:0x00a6, B:59:0x00c0, B:61:0x00d9, B:63:0x00e0, B:65:0x0107, B:67:0x0132, B:69:0x013e, B:64:0x00fc, B:71:0x014a, B:75:0x0153, B:77:0x0157, B:79:0x015d, B:82:0x0165, B:84:0x0182, B:86:0x018e, B:21:0x003a, B:23:0x003e, B:26:0x0047, B:31:0x0068, B:29:0x0059), top: B:90:0x0007 }] */
        /* JADX WARN: Code duplicated, block: B:52:0x00a5  */
        /* JADX WARN: Code duplicated, block: B:55:0x00ba  */
        /* JADX WARN: Code duplicated, block: B:56:0x00bb  */
        /* JADX WARN: Code duplicated, block: B:59:0x00c0 A[Catch: Exception -> 0x001d, TryCatch #0 {Exception -> 0x001d, blocks: (B:3:0x0007, B:5:0x000b, B:8:0x0015, B:13:0x0020, B:15:0x0026, B:17:0x002c, B:19:0x0034, B:33:0x0070, B:35:0x0078, B:37:0x007c, B:39:0x0082, B:43:0x0088, B:45:0x0090, B:49:0x0096, B:51:0x009c, B:53:0x00a6, B:59:0x00c0, B:61:0x00d9, B:63:0x00e0, B:65:0x0107, B:67:0x0132, B:69:0x013e, B:64:0x00fc, B:71:0x014a, B:75:0x0153, B:77:0x0157, B:79:0x015d, B:82:0x0165, B:84:0x0182, B:86:0x018e, B:21:0x003a, B:23:0x003e, B:26:0x0047, B:31:0x0068, B:29:0x0059), top: B:90:0x0007 }] */
        /* JADX WARN: Code duplicated, block: B:61:0x00d9 A[Catch: Exception -> 0x001d, TryCatch #0 {Exception -> 0x001d, blocks: (B:3:0x0007, B:5:0x000b, B:8:0x0015, B:13:0x0020, B:15:0x0026, B:17:0x002c, B:19:0x0034, B:33:0x0070, B:35:0x0078, B:37:0x007c, B:39:0x0082, B:43:0x0088, B:45:0x0090, B:49:0x0096, B:51:0x009c, B:53:0x00a6, B:59:0x00c0, B:61:0x00d9, B:63:0x00e0, B:65:0x0107, B:67:0x0132, B:69:0x013e, B:64:0x00fc, B:71:0x014a, B:75:0x0153, B:77:0x0157, B:79:0x015d, B:82:0x0165, B:84:0x0182, B:86:0x018e, B:21:0x003a, B:23:0x003e, B:26:0x0047, B:31:0x0068, B:29:0x0059), top: B:90:0x0007 }] */
        /* JADX WARN: Code duplicated, block: B:64:0x00fc A[Catch: Exception -> 0x001d, TryCatch #0 {Exception -> 0x001d, blocks: (B:3:0x0007, B:5:0x000b, B:8:0x0015, B:13:0x0020, B:15:0x0026, B:17:0x002c, B:19:0x0034, B:33:0x0070, B:35:0x0078, B:37:0x007c, B:39:0x0082, B:43:0x0088, B:45:0x0090, B:49:0x0096, B:51:0x009c, B:53:0x00a6, B:59:0x00c0, B:61:0x00d9, B:63:0x00e0, B:65:0x0107, B:67:0x0132, B:69:0x013e, B:64:0x00fc, B:71:0x014a, B:75:0x0153, B:77:0x0157, B:79:0x015d, B:82:0x0165, B:84:0x0182, B:86:0x018e, B:21:0x003a, B:23:0x003e, B:26:0x0047, B:31:0x0068, B:29:0x0059), top: B:90:0x0007 }] */
        /* JADX WARN: Code duplicated, block: B:67:0x0132 A[Catch: Exception -> 0x001d, TryCatch #0 {Exception -> 0x001d, blocks: (B:3:0x0007, B:5:0x000b, B:8:0x0015, B:13:0x0020, B:15:0x0026, B:17:0x002c, B:19:0x0034, B:33:0x0070, B:35:0x0078, B:37:0x007c, B:39:0x0082, B:43:0x0088, B:45:0x0090, B:49:0x0096, B:51:0x009c, B:53:0x00a6, B:59:0x00c0, B:61:0x00d9, B:63:0x00e0, B:65:0x0107, B:67:0x0132, B:69:0x013e, B:64:0x00fc, B:71:0x014a, B:75:0x0153, B:77:0x0157, B:79:0x015d, B:82:0x0165, B:84:0x0182, B:86:0x018e, B:21:0x003a, B:23:0x003e, B:26:0x0047, B:31:0x0068, B:29:0x0059), top: B:90:0x0007 }] */
        /* JADX WARN: Code duplicated, block: B:69:0x013e A[Catch: Exception -> 0x001d, TryCatch #0 {Exception -> 0x001d, blocks: (B:3:0x0007, B:5:0x000b, B:8:0x0015, B:13:0x0020, B:15:0x0026, B:17:0x002c, B:19:0x0034, B:33:0x0070, B:35:0x0078, B:37:0x007c, B:39:0x0082, B:43:0x0088, B:45:0x0090, B:49:0x0096, B:51:0x009c, B:53:0x00a6, B:59:0x00c0, B:61:0x00d9, B:63:0x00e0, B:65:0x0107, B:67:0x0132, B:69:0x013e, B:64:0x00fc, B:71:0x014a, B:75:0x0153, B:77:0x0157, B:79:0x015d, B:82:0x0165, B:84:0x0182, B:86:0x018e, B:21:0x003a, B:23:0x003e, B:26:0x0047, B:31:0x0068, B:29:0x0059), top: B:90:0x0007 }] */
        /* JADX WARN: Code duplicated, block: B:71:0x014a A[Catch: Exception -> 0x001d, TryCatch #0 {Exception -> 0x001d, blocks: (B:3:0x0007, B:5:0x000b, B:8:0x0015, B:13:0x0020, B:15:0x0026, B:17:0x002c, B:19:0x0034, B:33:0x0070, B:35:0x0078, B:37:0x007c, B:39:0x0082, B:43:0x0088, B:45:0x0090, B:49:0x0096, B:51:0x009c, B:53:0x00a6, B:59:0x00c0, B:61:0x00d9, B:63:0x00e0, B:65:0x0107, B:67:0x0132, B:69:0x013e, B:64:0x00fc, B:71:0x014a, B:75:0x0153, B:77:0x0157, B:79:0x015d, B:82:0x0165, B:84:0x0182, B:86:0x018e, B:21:0x003a, B:23:0x003e, B:26:0x0047, B:31:0x0068, B:29:0x0059), top: B:90:0x0007 }] */
        /* JADX WARN: Code duplicated, block: B:73:0x0151  */
        /* JADX WARN: Code duplicated, block: B:74:0x0152  */
        /* JADX WARN: Code duplicated, block: B:77:0x0157 A[Catch: Exception -> 0x001d, TryCatch #0 {Exception -> 0x001d, blocks: (B:3:0x0007, B:5:0x000b, B:8:0x0015, B:13:0x0020, B:15:0x0026, B:17:0x002c, B:19:0x0034, B:33:0x0070, B:35:0x0078, B:37:0x007c, B:39:0x0082, B:43:0x0088, B:45:0x0090, B:49:0x0096, B:51:0x009c, B:53:0x00a6, B:59:0x00c0, B:61:0x00d9, B:63:0x00e0, B:65:0x0107, B:67:0x0132, B:69:0x013e, B:64:0x00fc, B:71:0x014a, B:75:0x0153, B:77:0x0157, B:79:0x015d, B:82:0x0165, B:84:0x0182, B:86:0x018e, B:21:0x003a, B:23:0x003e, B:26:0x0047, B:31:0x0068, B:29:0x0059), top: B:90:0x0007 }] */
        /* JADX WARN: Code duplicated, block: B:79:0x015d A[Catch: Exception -> 0x001d, TryCatch #0 {Exception -> 0x001d, blocks: (B:3:0x0007, B:5:0x000b, B:8:0x0015, B:13:0x0020, B:15:0x0026, B:17:0x002c, B:19:0x0034, B:33:0x0070, B:35:0x0078, B:37:0x007c, B:39:0x0082, B:43:0x0088, B:45:0x0090, B:49:0x0096, B:51:0x009c, B:53:0x00a6, B:59:0x00c0, B:61:0x00d9, B:63:0x00e0, B:65:0x0107, B:67:0x0132, B:69:0x013e, B:64:0x00fc, B:71:0x014a, B:75:0x0153, B:77:0x0157, B:79:0x015d, B:82:0x0165, B:84:0x0182, B:86:0x018e, B:21:0x003a, B:23:0x003e, B:26:0x0047, B:31:0x0068, B:29:0x0059), top: B:90:0x0007 }] */
        /* JADX WARN: Code duplicated, block: B:82:0x0165 A[Catch: Exception -> 0x001d, TryCatch #0 {Exception -> 0x001d, blocks: (B:3:0x0007, B:5:0x000b, B:8:0x0015, B:13:0x0020, B:15:0x0026, B:17:0x002c, B:19:0x0034, B:33:0x0070, B:35:0x0078, B:37:0x007c, B:39:0x0082, B:43:0x0088, B:45:0x0090, B:49:0x0096, B:51:0x009c, B:53:0x00a6, B:59:0x00c0, B:61:0x00d9, B:63:0x00e0, B:65:0x0107, B:67:0x0132, B:69:0x013e, B:64:0x00fc, B:71:0x014a, B:75:0x0153, B:77:0x0157, B:79:0x015d, B:82:0x0165, B:84:0x0182, B:86:0x018e, B:21:0x003a, B:23:0x003e, B:26:0x0047, B:31:0x0068, B:29:0x0059), top: B:90:0x0007 }] */
        /* JADX WARN: Code duplicated, block: B:84:0x0182 A[Catch: Exception -> 0x001d, TryCatch #0 {Exception -> 0x001d, blocks: (B:3:0x0007, B:5:0x000b, B:8:0x0015, B:13:0x0020, B:15:0x0026, B:17:0x002c, B:19:0x0034, B:33:0x0070, B:35:0x0078, B:37:0x007c, B:39:0x0082, B:43:0x0088, B:45:0x0090, B:49:0x0096, B:51:0x009c, B:53:0x00a6, B:59:0x00c0, B:61:0x00d9, B:63:0x00e0, B:65:0x0107, B:67:0x0132, B:69:0x013e, B:64:0x00fc, B:71:0x014a, B:75:0x0153, B:77:0x0157, B:79:0x015d, B:82:0x0165, B:84:0x0182, B:86:0x018e, B:21:0x003a, B:23:0x003e, B:26:0x0047, B:31:0x0068, B:29:0x0059), top: B:90:0x0007 }] */
        /* JADX WARN: Code duplicated, block: B:86:0x018e A[Catch: Exception -> 0x001d, TRY_LEAVE, TryCatch #0 {Exception -> 0x001d, blocks: (B:3:0x0007, B:5:0x000b, B:8:0x0015, B:13:0x0020, B:15:0x0026, B:17:0x002c, B:19:0x0034, B:33:0x0070, B:35:0x0078, B:37:0x007c, B:39:0x0082, B:43:0x0088, B:45:0x0090, B:49:0x0096, B:51:0x009c, B:53:0x00a6, B:59:0x00c0, B:61:0x00d9, B:63:0x00e0, B:65:0x0107, B:67:0x0132, B:69:0x013e, B:64:0x00fc, B:71:0x014a, B:75:0x0153, B:77:0x0157, B:79:0x015d, B:82:0x0165, B:84:0x0182, B:86:0x018e, B:21:0x003a, B:23:0x003e, B:26:0x0047, B:31:0x0068, B:29:0x0059), top: B:90:0x0007 }] */
        /* JADX WARN: Code duplicated, block: B:93:? A[RETURN, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:94:? A[RETURN, SYNTHETIC] */
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.lang.Runnable
        public final void run() {
            String str;
            boolean z10;
            b bVar;
            studio.scillarium.ottnavigator.f.a aVar;
            j jVar;
            int iIntValue;
            long jLongValue;
            d dVar;
            ArrayList arrayListJ;
            long jDoubleValue;
            c cVar;
            cc.j<String, Integer> jVar2;
            String str2;
            studio.scillarium.ottnavigator.f.a aVar2;
            studio.scillarium.ottnavigator.f.a aVar3;
            cc.j<String, Integer> jVar3;
            int iIntValue2;
            Integer numValueOf;
            String message;
            View view;
            Exception exc = this.f33600b;
            studio.scillarium.ottnavigator.f fVar = this.f33601c;
            try {
                WeakReference weakReference = this.f33599a;
                if (weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) {
                    boolean z11 = true;
                    if (!(exc instanceof c1) || (message = exc.getMessage()) == null || !n.y(message, "EXTM3U", false)) {
                        if (exc instanceof f0) {
                            Semaphore semaphore = h0.f35876a;
                            String message2 = exc.getMessage();
                            if (message2 != null) {
                                String[] strArr = k.f36809a;
                                if (n.y(message2, ah.a.f(14388140441600L, strArr), true) || n.y(message2, ah.a.f(14435385081856L, strArr), false)) {
                                    cc.n nVar = g0.f588c;
                                    str = "hls";
                                }
                                bVar = new b(fVar, str);
                                if (z10) {
                                    z11 = z10;
                                } else {
                                    jVar2 = fVar.f33560y;
                                    if (jVar2 != null) {
                                        str2 = (String) jVar2.f5588a;
                                    } else {
                                        str2 = null;
                                    }
                                    aVar2 = fVar.f33540c;
                                    if (aVar2 == null) {
                                        aVar2 = null;
                                    }
                                    if (l.a(str2, aVar2.f33563b)) {
                                        aVar3 = fVar.f33540c;
                                        if (aVar3 == null) {
                                            aVar3 = null;
                                        }
                                        String str3 = aVar3.f33563b;
                                        jVar3 = fVar.f33560y;
                                        if (jVar3 != null) {
                                            iIntValue2 = ((Number) jVar3.f5589b).intValue();
                                        } else {
                                            iIntValue2 = 0;
                                        }
                                        numValueOf = Integer.valueOf(iIntValue2 + 1);
                                        fVar.f33560y = new cc.j(str3, numValueOf);
                                        if (numValueOf.intValue() != 2) {
                                            z11 = z10;
                                        }
                                    } else {
                                        z11 = z10;
                                    }
                                }
                                if (z11) {
                                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                                    arrayListJ = dc.l.J(studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_this_video_requires_external_player));
                                    if ((exc instanceof x5.d) || ((x5.d) exc).f36718a == null) {
                                        arrayListJ.add(ag.h0.E(exc.getMessage()));
                                    } else {
                                        p.P(dc.k.v(new String[]{ag.h0.E(exc.getMessage()), String.valueOf(((x5.d) exc).f36718a)}), arrayListJ);
                                    }
                                    boolean z12 = m1.f35931a;
                                    m1.B(fVar.f33538a, s.h0(arrayListJ, "\n", null, null, null, 62), null);
                                    cc.n nVar2 = g0.f588c;
                                    Integer num = 2;
                                    jDoubleValue = (long) (num.doubleValue() * 1000);
                                    cVar = new c(bVar);
                                    if (jDoubleValue <= 0) {
                                        ((Handler) g0.f588c.getValue()).post(cVar);
                                        return;
                                    } else {
                                        ((Handler) g0.f588c.getValue()).postDelayed(cVar, jDoubleValue);
                                        return;
                                    }
                                }
                                bVar.invoke();
                                aVar = fVar.f33540c;
                                if (aVar == null) {
                                    aVar = null;
                                }
                                jVar = aVar.f33567f;
                                if (jVar != null) {
                                    Integer numE = k5.e(jVar, null, 2);
                                    iIntValue = numE != null ? numE.intValue() : 0;
                                    if (iIntValue > 30) {
                                        cc.n nVar3 = g0.f588c;
                                        fVar.f33556t = System.currentTimeMillis() + g0.f586a;
                                        Integer num2 = -1;
                                        jLongValue = num2.longValue();
                                        dVar = new d(fVar, iIntValue);
                                        if (jLongValue <= 0) {
                                            ((Handler) g0.f588c.getValue()).post(dVar);
                                        } else {
                                            ((Handler) g0.f588c.getValue()).postDelayed(dVar, jLongValue);
                                        }
                                    }
                                }
                            }
                        }
                        str = aw.f3do;
                        z10 = true;
                        bVar = new b(fVar, str);
                        if (z10) {
                            z11 = z10;
                        } else {
                            jVar2 = fVar.f33560y;
                            if (jVar2 != null) {
                                str2 = (String) jVar2.f5588a;
                            } else {
                                str2 = null;
                            }
                            aVar2 = fVar.f33540c;
                            if (aVar2 == null) {
                                aVar2 = null;
                            }
                            if (l.a(str2, aVar2.f33563b)) {
                                z11 = z10;
                            } else {
                                aVar3 = fVar.f33540c;
                                if (aVar3 == null) {
                                    aVar3 = null;
                                }
                                String str4 = aVar3.f33563b;
                                jVar3 = fVar.f33560y;
                                if (jVar3 != null) {
                                    iIntValue2 = ((Number) jVar3.f5589b).intValue();
                                } else {
                                    iIntValue2 = 0;
                                }
                                numValueOf = Integer.valueOf(iIntValue2 + 1);
                                fVar.f33560y = new cc.j(str4, numValueOf);
                                if (numValueOf.intValue() != 2) {
                                    z11 = z10;
                                }
                            }
                        }
                        if (z11) {
                            studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                            arrayListJ = dc.l.J(studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_this_video_requires_external_player));
                            if (exc instanceof x5.d) {
                                arrayListJ.add(ag.h0.E(exc.getMessage()));
                            } else {
                                arrayListJ.add(ag.h0.E(exc.getMessage()));
                            }
                            boolean z13 = m1.f35931a;
                            m1.B(fVar.f33538a, s.h0(arrayListJ, "\n", null, null, null, 62), null);
                            cc.n nVar4 = g0.f588c;
                            Integer num3 = 2;
                            jDoubleValue = (long) (num3.doubleValue() * 1000);
                            cVar = new c(bVar);
                            if (jDoubleValue <= 0) {
                                ((Handler) g0.f588c.getValue()).post(cVar);
                                return;
                            } else {
                                ((Handler) g0.f588c.getValue()).postDelayed(cVar, jDoubleValue);
                                return;
                            }
                        }
                        bVar.invoke();
                        aVar = fVar.f33540c;
                        if (aVar == null) {
                            aVar = null;
                        }
                        jVar = aVar.f33567f;
                        if (jVar != null) {
                            Integer numE2 = k5.e(jVar, null, 2);
                            if (numE2 != null) {
                            }
                            if (iIntValue > 30) {
                                cc.n nVar5 = g0.f588c;
                                fVar.f33556t = System.currentTimeMillis() + g0.f586a;
                                Integer num4 = -1;
                                jLongValue = num4.longValue();
                                dVar = new d(fVar, iIntValue);
                                if (jLongValue <= 0) {
                                    ((Handler) g0.f588c.getValue()).post(dVar);
                                } else {
                                    ((Handler) g0.f588c.getValue()).postDelayed(dVar, jLongValue);
                                }
                            }
                        }
                    }
                    cc.n nVar6 = g0.f588c;
                    str = "ts";
                    z10 = false;
                    bVar = new b(fVar, str);
                    if (z10) {
                        z11 = z10;
                    } else {
                        jVar2 = fVar.f33560y;
                        if (jVar2 != null) {
                            str2 = (String) jVar2.f5588a;
                        } else {
                            str2 = null;
                        }
                        aVar2 = fVar.f33540c;
                        if (aVar2 == null) {
                            aVar2 = null;
                        }
                        if (l.a(str2, aVar2.f33563b)) {
                            z11 = z10;
                        } else {
                            aVar3 = fVar.f33540c;
                            if (aVar3 == null) {
                                aVar3 = null;
                            }
                            String str5 = aVar3.f33563b;
                            jVar3 = fVar.f33560y;
                            if (jVar3 != null) {
                                iIntValue2 = ((Number) jVar3.f5589b).intValue();
                            } else {
                                iIntValue2 = 0;
                            }
                            numValueOf = Integer.valueOf(iIntValue2 + 1);
                            fVar.f33560y = new cc.j(str5, numValueOf);
                            if (numValueOf.intValue() != 2) {
                                z11 = z10;
                            }
                        }
                    }
                    if (z11) {
                        studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                        arrayListJ = dc.l.J(studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_this_video_requires_external_player));
                        if (exc instanceof x5.d) {
                            arrayListJ.add(ag.h0.E(exc.getMessage()));
                        } else {
                            arrayListJ.add(ag.h0.E(exc.getMessage()));
                        }
                        boolean z14 = m1.f35931a;
                        m1.B(fVar.f33538a, s.h0(arrayListJ, "\n", null, null, null, 62), null);
                        cc.n nVar7 = g0.f588c;
                        Integer num5 = 2;
                        jDoubleValue = (long) (num5.doubleValue() * 1000);
                        cVar = new c(bVar);
                        if (jDoubleValue <= 0) {
                            ((Handler) g0.f588c.getValue()).post(cVar);
                            return;
                        } else {
                            ((Handler) g0.f588c.getValue()).postDelayed(cVar, jDoubleValue);
                            return;
                        }
                    }
                    bVar.invoke();
                    aVar = fVar.f33540c;
                    if (aVar == null) {
                        aVar = null;
                    }
                    jVar = aVar.f33567f;
                    if (jVar != null) {
                        Integer numE3 = k5.e(jVar, null, 2);
                        if (numE3 != null) {
                        }
                        if (iIntValue > 30) {
                            cc.n nVar8 = g0.f588c;
                            fVar.f33556t = System.currentTimeMillis() + g0.f586a;
                            Integer num6 = -1;
                            jLongValue = num6.longValue();
                            dVar = new d(fVar, iIntValue);
                            if (jLongValue <= 0) {
                                ((Handler) g0.f588c.getValue()).post(dVar);
                            } else {
                                ((Handler) g0.f588c.getValue()).postDelayed(dVar, jLongValue);
                            }
                        }
                    }
                }
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static final class b implements pc.a<r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ studio.scillarium.ottnavigator.f f33602a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ String f33603b;

        public b(studio.scillarium.ottnavigator.f fVar, String str) {
            this.f33602a = fVar;
            this.f33603b = str;
        }

        @Override // pc.a
        public final Object invoke() {
            studio.scillarium.ottnavigator.f fVar = this.f33602a;
            n1 n1Var = fVar.f33542e;
            if (n1Var != null) {
                cc.n nVar = pg.p.f31064a;
                VodPlayActivity vodPlayActivity = fVar.f33538a;
                studio.scillarium.ottnavigator.f.a aVar = fVar.f33540c;
                String str = (aVar != null ? aVar : null).f33563b;
                String str2 = (aVar != null ? aVar : null).f33564c;
                String str3 = (aVar != null ? aVar : null).f33565d;
                if (aVar == null) {
                    aVar = null;
                }
                n1Var.a0(pg.p.a(vodPlayActivity, str, this.f33603b, null, str2, str3, aVar.f33567f, null, 136));
            }
            n1 n1Var2 = fVar.f33542e;
            if (n1Var2 != null) {
                n1Var2.j();
            }
            n1 n1Var3 = fVar.f33542e;
            if (n1Var3 != null) {
                n1Var3.m(true);
            }
            return r.f5602a;
        }
    }

    public static final class c implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ b f33604a;

        public c(b bVar) {
            this.f33604a = bVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                this.f33604a.invoke();
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static final class d implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ studio.scillarium.ottnavigator.f f33605a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ int f33606b;

        public d(studio.scillarium.ottnavigator.f fVar, int i10) {
            this.f33605a = fVar;
            this.f33606b = i10;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                n1 n1Var = this.f33605a.f33542e;
                if (n1Var != null) {
                    n1Var.s(((long) (this.f33606b - 1)) * 1000);
                }
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static final class e implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ studio.scillarium.ottnavigator.f f33607a;

        public e(studio.scillarium.ottnavigator.f fVar) {
            this.f33607a = fVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                this.f33607a.g(true);
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static final class f implements pc.a<r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ studio.scillarium.ottnavigator.f f33608a;

        public f(studio.scillarium.ottnavigator.f fVar) {
            this.f33608a = fVar;
        }

        @Override // pc.a
        public final Object invoke() {
            this.f33608a.f33538a.finish();
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: studio.scillarium.ottnavigator.g$g, reason: collision with other inner class name */
    public static final class C0352g implements pc.a<r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ j f33609a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ studio.scillarium.ottnavigator.f f33610b;

        public C0352g(j jVar, studio.scillarium.ottnavigator.f fVar) {
            this.f33609a = jVar;
            this.f33610b = fVar;
        }

        @Override // pc.a
        public final Object invoke() {
            cc.n nVar = g0.f588c;
            e2.f761a.getClass();
            d5 d5Var = e2.f768h;
            j jVar = this.f33609a;
            d5Var.J(jVar);
            this.f33610b.k(jVar, true, true);
            return r.f5602a;
        }
    }

    public static final class h implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ x f33611a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ j f33612b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ studio.scillarium.ottnavigator.f f33613c;

        public h(x xVar, j jVar, studio.scillarium.ottnavigator.f fVar) {
            this.f33611a = xVar;
            this.f33612b = jVar;
            this.f33613c = fVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                this.f33611a.b();
                studio.scillarium.ottnavigator.f fVar = this.f33613c;
                j jVar = this.f33612b;
                if (jVar == null) {
                    fVar.f33538a.finish();
                    return;
                }
                VodPlayActivity vodPlayActivity = fVar.f33538a;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                Integer num = 10;
                sh.h.a.a(vodPlayActivity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.auto_start_next_episode), jVar.f25967c.e(), studio.scillarium.ottnavigator.b.a.a().l() ? new a0((long) (num.doubleValue() * 1000)) : null, null, new f(fVar), new C0352g(jVar, fVar), 16);
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public g(studio.scillarium.ottnavigator.f fVar) {
        this.f33598a = fVar;
    }

    @Override // pg.e.b, c5.g1.b
    @SuppressLint({"SwitchIntDef"})
    public final void S(int i10, boolean z10) {
        studio.scillarium.ottnavigator.f fVar = this.f33598a;
        if (i10 != 3) {
            if (i10 != 4) {
                return;
            }
            studio.scillarium.ottnavigator.f.a aVar = fVar.f33540c;
            j jVar = (aVar != null ? aVar : null).f33567f;
            int i11 = 0;
            if (jVar != null) {
                cc.n nVar = g0.f588c;
                if (fVar.f33556t + 10000 >= System.currentTimeMillis() + g0.f586a) {
                    fVar.k(jVar, true, false);
                    return;
                }
            }
            e2.f(e2.f761a, new q1(jVar, new x(fVar.f33538a), fVar, i11));
            return;
        }
        studio.scillarium.ottnavigator.f.a aVar2 = fVar.f33540c;
        if (aVar2 == null) {
            aVar2 = null;
        }
        n1 n1Var = fVar.f33542e;
        aVar2.f33566e = n1Var != null ? n1Var.getDuration() : 0L;
        studio.scillarium.ottnavigator.f.d dVar = fVar.f33539b;
        if (dVar == null) {
            dVar = null;
        }
        FluidSlider fluidSlider = dVar.f33577f;
        studio.scillarium.ottnavigator.f.a aVar3 = fVar.f33540c;
        fluidSlider.setEndText(j1.h((aVar3 != null ? aVar3 : null).f33566e));
        cc.n nVar2 = g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        e eVar = new e(fVar);
        if (jLongValue <= 0) {
            ((Handler) g0.f588c.getValue()).post(eVar);
        } else {
            ((Handler) g0.f588c.getValue()).postDelayed(eVar, jLongValue);
        }
    }

    @Override // pg.e.b
    public final void a(Exception exc, Throwable th2) {
        cc.n nVar = g0.f588c;
        studio.scillarium.ottnavigator.f fVar = this.f33598a;
        n1 n1Var = fVar.f33542e;
        if (n1Var != null) {
            n1Var.D(false);
        }
        Integer num = 500;
        long jLongValue = num.longValue();
        studio.scillarium.ottnavigator.f.d dVar = fVar.f33539b;
        if (dVar == null) {
            dVar = null;
        }
        FrameLayout frameLayout = dVar.f33572a;
        a aVar = new a(frameLayout != null ? new WeakReference(frameLayout) : null, exc, fVar);
        if (jLongValue <= 0) {
            ((Handler) g0.f588c.getValue()).post(aVar);
        } else {
            ((Handler) g0.f588c.getValue()).postDelayed(aVar, jLongValue);
        }
    }
}
