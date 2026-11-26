package ah;

import android.content.SharedPreferences;
import com.applovin.mediation.nativeAds.MaxNativeAdView;
import java.io.BufferedOutputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class p5 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f968a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f969b;

    public /* synthetic */ p5(Object obj, int i10) {
        this.f968a = i10;
        this.f969b = obj;
    }

    /* JADX WARN: Type inference failed for: r2v29, types: [kotlin.jvm.internal.m, pc.a] */
    @Override // java.lang.Runnable
    public final void run() {
        List<fg.c> list;
        cg.t tVar;
        List<fg.c> list2;
        cg.t tVar2;
        int i10 = this.f968a;
        Object obj = this.f969b;
        switch (i10) {
            case 0:
                ag.z<String, q5.a> zVar = ((q5) obj).f984b;
                cg.l lVar = cg.l.f5880q;
                lVar.getClass();
                cg.w wVarB = cg.k.b(lVar, null);
                List<fg.c> list3 = dc.u.f21755a;
                if (wVarB == null || (tVar2 = (cg.t) wVarB.f5920d) == null || (list = tVar2.f5908b) == null) {
                    list = list3;
                }
                cg.l lVar2 = cg.l.f5881r;
                lVar2.getClass();
                cg.w wVarB2 = cg.k.b(lVar2, null);
                if (wVarB2 != null && (tVar = (cg.t) wVarB2.f5920d) != null && (list2 = tVar.f5908b) != null) {
                    list3 = list2;
                }
                List<fg.c> list4 = list;
                ArrayList arrayList = new ArrayList(dc.m.O(list4));
                Iterator<T> it = list4.iterator();
                while (it.hasNext()) {
                    arrayList.add(new q5.a((fg.c) it.next(), true));
                }
                int iC = dc.a0.c(dc.m.O(arrayList));
                if (iC < 16) {
                    iC = 16;
                }
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
                int size = arrayList.size();
                int i11 = 0;
                int i12 = 0;
                while (i12 < size) {
                    Object obj2 = arrayList.get(i12);
                    i12++;
                    linkedHashMap.put(((q5.a) obj2).a(), obj2);
                }
                zVar.g(linkedHashMap);
                List<fg.c> list5 = list3;
                ArrayList arrayList2 = new ArrayList(dc.m.O(list5));
                Iterator<T> it2 = list5.iterator();
                while (it2.hasNext()) {
                    arrayList2.add(new q5.a((fg.c) it2.next(), false));
                }
                int iC2 = dc.a0.c(dc.m.O(arrayList2));
                LinkedHashMap linkedHashMap2 = new LinkedHashMap(iC2 >= 16 ? iC2 : 16);
                int size2 = arrayList2.size();
                while (i11 < size2) {
                    Object obj3 = arrayList2.get(i11);
                    i11++;
                    linkedHashMap2.put(((q5.a) obj3).a(), obj3);
                }
                zVar.g(linkedHashMap2);
                return;
            case 1:
                androidx.lifecycle.a0 a0Var = (androidx.lifecycle.a0) obj;
                androidx.lifecycle.t tVar3 = a0Var.f2914f;
                if (a0Var.f2910b == 0) {
                    a0Var.f2911c = true;
                    tVar3.f(androidx.lifecycle.k.a.ON_PAUSE);
                }
                if (a0Var.f2909a == 0 && a0Var.f2911c) {
                    tVar3.f(androidx.lifecycle.k.a.ON_STOP);
                    a0Var.f2912d = true;
                    return;
                }
                return;
            case 2:
                ((com.applovin.impl.adview.a) obj).r();
                return;
            case 3:
                ((SharedPreferences.Editor) obj).commit();
                return;
            case 4:
                ((com.applovin.impl.l4) obj).f();
                return;
            case 5:
                ((com.applovin.impl.n4) obj).n();
                return;
            case 6:
                ((com.applovin.impl.sdk.b) obj).c();
                return;
            case 7:
                ((MaxNativeAdView) obj).a();
                return;
            case 8:
                ((com.google.android.material.textfield.g) obj).s(true);
                return;
            case 9:
                try {
                    ((Runnable) obj).run();
                    return;
                } catch (Exception e10) {
                    d7.p.c("Util", "postOrRun: " + e10.getMessage(), e10);
                    return;
                }
            case 10:
                com.google.android.exoplayer2.source.rtsp.f.a((com.google.android.exoplayer2.source.rtsp.f) obj);
                return;
            case 11:
                tf.d dVar = (tf.d) obj;
                try {
                    Map mapO = dc.b0.o((Map) ((AtomicReference) dVar.f34437b.getValue()).get());
                    DataOutputStream dataOutputStream = new DataOutputStream(new BufferedOutputStream(new FileOutputStream((File) dVar.f34436a.invoke())));
                    try {
                        dataOutputStream.writeInt(1);
                        dataOutputStream.writeInt(mapO.size());
                        Iterator it3 = mapO.entrySet().iterator();
                        while (true) {
                            if (!it3.hasNext()) {
                                cc.r rVar = cc.r.f5602a;
                                dataOutputStream.close();
                                return;
                            }
                            Map.Entry entry = (Map.Entry) it3.next();
                            dataOutputStream.writeUTF((String) entry.getKey());
                            Object value = entry.getValue();
                            if (value instanceof Boolean) {
                                dataOutputStream.writeInt(2);
                                dataOutputStream.writeBoolean(((Boolean) value).booleanValue());
                            } else if (value instanceof Integer) {
                                dataOutputStream.writeInt(3);
                                dataOutputStream.writeInt(((Number) value).intValue());
                            } else if (value instanceof Long) {
                                dataOutputStream.writeInt(4);
                                dataOutputStream.writeLong(((Number) value).longValue());
                            } else if (value instanceof Float) {
                                dataOutputStream.writeInt(5);
                                dataOutputStream.writeFloat(((Number) value).floatValue());
                            } else if (value instanceof Double) {
                                dataOutputStream.writeInt(6);
                                dataOutputStream.writeDouble(((Number) value).doubleValue());
                            } else {
                                if (!(value instanceof String)) {
                                    throw new IllegalArgumentException("Write unknown type of value " + value);
                                }
                                dataOutputStream.writeInt(1);
                                dataOutputStream.writeUTF((String) value);
                            }
                        }
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            jd.a.c(dataOutputStream, th2);
                            throw th3;
                        }
                    }
                } catch (Exception unused) {
                    return;
                }
                break;
            default:
                wb.m mVar = (wb.m) obj;
                mVar.getClass();
                wb.o.t(mVar);
                return;
        }
    }
}
