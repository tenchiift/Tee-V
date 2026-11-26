package ah;

import android.hardware.input.InputManager;
import android.net.Uri;
import android.os.Build;
import android.view.InputDevice;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import studio.scillarium.ottnavigator.AppStd;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class s implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1008a;

    public /* synthetic */ s(int i10) {
        this.f1008a = i10;
    }

    /* JADX WARN: Code duplicated, block: B:194:0x03c2  */
    /* JADX WARN: Code duplicated, block: B:195:0x03c3 A[Catch: Exception -> 0x03d2, TryCatch #0 {Exception -> 0x03d2, blocks: (B:192:0x03ae, B:196:0x03c7, B:201:0x03d5, B:202:0x03ea, B:204:0x03f0, B:208:0x0405, B:210:0x040b, B:207:0x03fd, B:211:0x040f, B:212:0x0420, B:214:0x0426, B:216:0x0434, B:219:0x043a, B:226:0x044d, B:221:0x043f, B:224:0x0445, B:195:0x03c3), top: B:231:0x03ae }] */
    /* JADX WARN: Code duplicated, block: B:198:0x03cf  */
    /* JADX WARN: Code duplicated, block: B:204:0x03f0 A[Catch: Exception -> 0x03d2, TryCatch #0 {Exception -> 0x03d2, blocks: (B:192:0x03ae, B:196:0x03c7, B:201:0x03d5, B:202:0x03ea, B:204:0x03f0, B:208:0x0405, B:210:0x040b, B:207:0x03fd, B:211:0x040f, B:212:0x0420, B:214:0x0426, B:216:0x0434, B:219:0x043a, B:226:0x044d, B:221:0x043f, B:224:0x0445, B:195:0x03c3), top: B:231:0x03ae }] */
    /* JADX WARN: Code duplicated, block: B:206:0x03fc  */
    /* JADX WARN: Code duplicated, block: B:207:0x03fd A[Catch: Exception -> 0x03d2, TryCatch #0 {Exception -> 0x03d2, blocks: (B:192:0x03ae, B:196:0x03c7, B:201:0x03d5, B:202:0x03ea, B:204:0x03f0, B:208:0x0405, B:210:0x040b, B:207:0x03fd, B:211:0x040f, B:212:0x0420, B:214:0x0426, B:216:0x0434, B:219:0x043a, B:226:0x044d, B:221:0x043f, B:224:0x0445, B:195:0x03c3), top: B:231:0x03ae }] */
    /* JADX WARN: Code duplicated, block: B:214:0x0426 A[Catch: Exception -> 0x03d2, TryCatch #0 {Exception -> 0x03d2, blocks: (B:192:0x03ae, B:196:0x03c7, B:201:0x03d5, B:202:0x03ea, B:204:0x03f0, B:208:0x0405, B:210:0x040b, B:207:0x03fd, B:211:0x040f, B:212:0x0420, B:214:0x0426, B:216:0x0434, B:219:0x043a, B:226:0x044d, B:221:0x043f, B:224:0x0445, B:195:0x03c3), top: B:231:0x03ae }] */
    /* JADX WARN: Code duplicated, block: B:216:0x0434 A[Catch: Exception -> 0x03d2, TryCatch #0 {Exception -> 0x03d2, blocks: (B:192:0x03ae, B:196:0x03c7, B:201:0x03d5, B:202:0x03ea, B:204:0x03f0, B:208:0x0405, B:210:0x040b, B:207:0x03fd, B:211:0x040f, B:212:0x0420, B:214:0x0426, B:216:0x0434, B:219:0x043a, B:226:0x044d, B:221:0x043f, B:224:0x0445, B:195:0x03c3), top: B:231:0x03ae }] */
    /* JADX WARN: Code duplicated, block: B:217:0x0437  */
    /* JADX WARN: Code duplicated, block: B:219:0x043a A[Catch: Exception -> 0x03d2, TryCatch #0 {Exception -> 0x03d2, blocks: (B:192:0x03ae, B:196:0x03c7, B:201:0x03d5, B:202:0x03ea, B:204:0x03f0, B:208:0x0405, B:210:0x040b, B:207:0x03fd, B:211:0x040f, B:212:0x0420, B:214:0x0426, B:216:0x0434, B:219:0x043a, B:226:0x044d, B:221:0x043f, B:224:0x0445, B:195:0x03c3), top: B:231:0x03ae }] */
    /* JADX WARN: Code duplicated, block: B:220:0x043d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:221:0x043f A[Catch: Exception -> 0x03d2, TryCatch #0 {Exception -> 0x03d2, blocks: (B:192:0x03ae, B:196:0x03c7, B:201:0x03d5, B:202:0x03ea, B:204:0x03f0, B:208:0x0405, B:210:0x040b, B:207:0x03fd, B:211:0x040f, B:212:0x0420, B:214:0x0426, B:216:0x0434, B:219:0x043a, B:226:0x044d, B:221:0x043f, B:224:0x0445, B:195:0x03c3), top: B:231:0x03ae }] */
    /* JADX WARN: Code duplicated, block: B:222:0x0442  */
    /* JADX WARN: Code duplicated, block: B:224:0x0445 A[Catch: Exception -> 0x03d2, TryCatch #0 {Exception -> 0x03d2, blocks: (B:192:0x03ae, B:196:0x03c7, B:201:0x03d5, B:202:0x03ea, B:204:0x03f0, B:208:0x0405, B:210:0x040b, B:207:0x03fd, B:211:0x040f, B:212:0x0420, B:214:0x0426, B:216:0x0434, B:219:0x043a, B:226:0x044d, B:221:0x043f, B:224:0x0445, B:195:0x03c3), top: B:231:0x03ae }] */
    /* JADX WARN: Code duplicated, block: B:225:0x044c  */
    /* JADX WARN: Code duplicated, block: B:249:0x040b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:252:0x03ea A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:77:0x0178  */
    /* JADX WARN: Type inference failed for: r9v13, types: [java.lang.Object, java.util.Map] */
    @Override // pc.a
    public final Object invoke() {
        Map<String, String> map;
        LinkedHashMap linkedHashMapB;
        Map mapE;
        String strY;
        ArrayList arrayList;
        vh.y.a aVarA;
        String str;
        Uri uri;
        String string;
        String strE;
        File[] fileArrListFiles;
        Map<String, String> map2;
        int i10 = 0;
        z = false;
        z = false;
        z = false;
        z = false;
        z = false;
        z = false;
        z = false;
        boolean z10 = false;
        z = false;
        boolean z11 = false;
        switch (this.f1008a) {
            case 0:
                cg.l lVar = cg.l.f5869e;
                lVar.getClass();
                cg.w wVarB = cg.k.b(lVar, null);
                if (wVarB == null || (map2 = wVarB.f5919c) == null) {
                    map = map2;
                    map = dc.v.f21756a;
                }
                map = map2;
                e2.f761a.getClass();
                for (ng.e eVar : i0.l(e2.f765e, null, false, 50)) {
                    String lowerCase = eVar.f29045c;
                    if (lowerCase.length() != 0) {
                        lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                    }
                    String str2 = map.get(lowerCase);
                    if (str2 == null) {
                        String lowerCase2 = eVar.f29046d;
                        if (lowerCase2 == null) {
                            lowerCase2 = null;
                        } else if (lowerCase2.length() != 0) {
                            lowerCase2 = lowerCase2.toLowerCase(Locale.getDefault());
                        }
                        str2 = map.get(lowerCase2);
                        if (str2 == null) {
                            String lowerCase3 = (String) eVar.q().u.get("epg");
                            if (lowerCase3 == null) {
                                lowerCase3 = null;
                            } else if (lowerCase3.length() != 0) {
                                lowerCase3 = lowerCase3.toLowerCase(Locale.getDefault());
                            }
                            str2 = map.get(lowerCase3);
                        }
                    }
                    eVar.b("ie", str2);
                }
                String strY2 = kg.g3.f26677g1.y(true);
                if (strY2 != null && !xc.n.J(strY2) && !vh.a0.f35777a) {
                    vh.a0.b(strY2, new t(i10));
                }
                boolean z12 = kg.a.f26494a;
                String strY3 = z12 ? kg.g3.f26667e1.y(true) : null;
                if (strY3 != null || z12) {
                    try {
                        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                        linkedHashMapB = vh.y.b(strY3, studio.scillarium.ottnavigator.b.a.a());
                        mapE = vh.a0.e();
                        if (mapE.isEmpty()) {
                            linkedHashMapB = dc.b0.i(mapE, linkedHashMapB);
                        }
                        strY = kg.g3.f26672f1.y(true);
                        if (strY == null) {
                            strY = "";
                        }
                        List<String> listW = xc.n.W(strY, new char[]{' ', ',', ';'}, 6);
                        arrayList = new ArrayList();
                        while (r1.hasNext()) {
                            if (lowerCase.length() == 0) {
                                lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                            }
                            strE = ag.h0.E(lowerCase);
                            if (strE != null) {
                                arrayList.add(strE);
                            }
                        }
                        e2.f761a.getClass();
                        while (r1.hasNext()) {
                            aVarA = u.a(eVar, linkedHashMapB, arrayList);
                            if (aVarA != null) {
                                str = aVarA.f36023c;
                            } else {
                                str = null;
                            }
                            if (str != null) {
                                string = aVarA.f36023c;
                            } else {
                                if (aVarA != null) {
                                    uri = aVarA.f36024d;
                                } else {
                                    uri = null;
                                }
                                if (uri != null) {
                                    string = aVarA.f36024d.toString();
                                } else {
                                    string = null;
                                }
                            }
                            eVar.b("if", string);
                        }
                    } catch (Exception e10) {
                        ag.g0.b(e10, null);
                    }
                    break;
                } else {
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    File file = new File(studio.scillarium.ottnavigator.b.a.a().getCacheDir(), "logopack");
                    if (file.exists() && (fileArrListFiles = file.listFiles()) != null) {
                        int length = fileArrListFiles.length;
                        int i11 = 0;
                        while (true) {
                            if (i11 < length) {
                                if (fileArrListFiles[i11].isFile()) {
                                    break;
                                }
                                i11++;
                            }
                        }
                        studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                        linkedHashMapB = vh.y.b(strY3, studio.scillarium.ottnavigator.b.a.a());
                        mapE = vh.a0.e();
                        if (mapE.isEmpty()) {
                            linkedHashMapB = dc.b0.i(mapE, linkedHashMapB);
                        }
                        strY = kg.g3.f26672f1.y(true);
                        if (strY == null) {
                            strY = "";
                        }
                        List<String> listW2 = xc.n.W(strY, new char[]{' ', ',', ';'}, 6);
                        arrayList = new ArrayList();
                        for (String lowerCase4 : listW2) {
                            if (lowerCase4.length() == 0) {
                                lowerCase4 = lowerCase4.toLowerCase(Locale.getDefault());
                            }
                            strE = ag.h0.E(lowerCase4);
                            if (strE != null) {
                                arrayList.add(strE);
                            }
                        }
                        e2.f761a.getClass();
                        for (ng.e eVar2 : i0.l(e2.f765e, null, false, 50)) {
                            aVarA = u.a(eVar2, linkedHashMapB, arrayList);
                            if (aVarA != null) {
                                str = aVarA.f36023c;
                            } else {
                                str = null;
                            }
                            if (str != null) {
                                string = aVarA.f36023c;
                            } else {
                                if (aVarA != null) {
                                    uri = aVarA.f36024d;
                                } else {
                                    uri = null;
                                }
                                if (uri != null) {
                                    string = aVarA.f36024d.toString();
                                } else {
                                    string = null;
                                }
                            }
                            eVar2.b("if", string);
                        }
                    }
                    break;
                }
                return cc.r.f5602a;
            case 1:
                new l2().run();
                return cc.r.f5602a;
            case 2:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                File file2 = new File(studio.scillarium.ottnavigator.b.a.a().getCacheDir(), "epg");
                if (!file2.exists()) {
                    file2.mkdirs();
                }
                return file2;
            case 3:
                int i12 = AppStd.j;
                String strC = og.h.f29949l.c();
                String[] strArr = xa.a.f36799a;
                return new ag.a0(kotlin.jvm.internal.l.a(strC, a.f(7135107678188736700L, strArr)) ? ag.h0.r(2) : kotlin.jvm.internal.l.a(strC, a.f(7135107656713900220L, strArr)) ? ag.h0.r(1) : ag.h0.r(Integer.valueOf(uc.j.t(sc.d.f32657a, new uc.f(7, 21, 1)))));
            case 4:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                id.i iVar = og.e.f29923a;
                CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
                d1.a(new og.c());
                return cc.r.f5602a;
            case 5:
                return new gg.a(93);
            case 6:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks);
            case 7:
                kg.e3.a aVar = kg.e3.f26557f;
                return Boolean.TRUE;
            case 8:
                return a.f(153021094821888L, xa.k.f36809a);
            case 9:
                String[] strArr2 = xa.k.f36809a;
                return studio.scillarium.ottnavigator.a.f33453f ? a.f(158243775053824L, strArr2) : a.f(158265249890304L, strArr2);
            case 10:
                return a.f(159811438116864L, xa.k.f36809a);
            case 11:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.streams_just_started);
                a.f(112678467010560L, xa.k.f36809a);
                return string2;
            case 12:
                return studio.scillarium.ottnavigator.c.b.j.f33498a.invoke();
            case 13:
                ng.d[] dVarArrValues = ng.d.values();
                ArrayList arrayList2 = new ArrayList();
                int length2 = dVarArrValues.length;
                while (i10 < length2) {
                    ng.d dVar = dVarArrValues[i10];
                    if (!dVar.f29042e) {
                        arrayList2.add(dVar);
                    }
                    i10++;
                }
                return arrayList2;
            case 14:
                og.v.a aVar2 = og.v.f30088p;
                return dc.u.f21755a;
            case 15:
                boolean z13 = vh.m1.f35931a;
                return Integer.valueOf(vh.m1.m(24) * 2);
            case 16:
                if (kg.g3.f26743r4.l(true) && kg.g3.f26751t0.l(true)) {
                    z11 = true;
                }
                return Boolean.valueOf(z11);
            case 17:
                return a.f(45526653337600L, xa.k.f36809a);
            case 18:
                cc.n nVar = new cc.n(new cg.y(13));
                cc.n nVar2 = vh.p.f35950a;
                boolean zHasSystemFeature = vh.p.d().hasSystemFeature("android.hardware.touchscreen");
                boolean zHasSystemFeature2 = vh.p.d().hasSystemFeature("android.hardware.telephony");
                boolean zHasSystemFeature3 = Build.VERSION.SDK_INT >= 24 ? vh.p.d().hasSystemFeature("android.hardware.ethernet") : false;
                boolean z14 = (vh.p.b().getResources().getConfiguration().screenLayout & 15) >= 3;
                String str3 = Build.MANUFACTURER;
                Locale locale = Locale.ROOT;
                String lowerCase5 = str3.toLowerCase(locale);
                String lowerCase6 = Build.MODEL.toLowerCase(locale);
                String lowerCase7 = Build.PRODUCT.toLowerCase(locale);
                if (!zHasSystemFeature || !zHasSystemFeature2) {
                    if (vh.p.d().hasSystemFeature("android.hardware.hdmi.cec") || (zHasSystemFeature3 && !zHasSystemFeature)) {
                        z10 = true;
                    } else if (!xc.n.y(lowerCase6, "tablet", false) && !xc.n.y(lowerCase7, "tablet", false) && (!vh.p.d().hasSystemFeature("android.hardware.camera") || !vh.p.d().hasSystemFeature("android.hardware.camera.front"))) {
                        List<Integer> listB = dc.k.B(((InputManager) nVar.getValue()).getInputDeviceIds());
                        ArrayList arrayList3 = new ArrayList();
                        Iterator<T> it = listB.iterator();
                        while (it.hasNext()) {
                            InputDevice inputDevice = ((InputManager) nVar.getValue()).getInputDevice(((Number) it.next()).intValue());
                            if (inputDevice != null) {
                                arrayList3.add(inputDevice);
                            }
                        }
                        if (!arrayList3.isEmpty()) {
                            int size = arrayList3.size();
                            int i13 = 0;
                            while (true) {
                                if (i13 < size) {
                                    Object obj = arrayList3.get(i13);
                                    i13++;
                                    if ((((InputDevice) obj).getSources() & 513) == 513) {
                                        if (z14 && !zHasSystemFeature2) {
                                            z10 = true;
                                        }
                                    }
                                }
                                if (xc.n.y(lowerCase5, "amlogic", false)) {
                                    z10 = true;
                                } else {
                                    z10 = true;
                                }
                            }
                        } else if (xc.n.y(lowerCase5, "amlogic", false) || xc.n.y(lowerCase5, "rockchip", false) || xc.n.y(lowerCase5, "allwinner", false) || xc.n.y(lowerCase6, "tv box", false) || xc.n.y(lowerCase6, "tvbox", false) || xc.n.y(lowerCase7, "tv_box", false) || xc.n.y(lowerCase7, "tvbox", false) || (!vh.p.d().hasSystemFeature("android.hardware.camera.any") && !vh.p.d().hasSystemFeature("android.hardware.location.gps") && !zHasSystemFeature2 && z14)) {
                            z10 = true;
                        }
                    }
                }
                return Boolean.valueOf(z10);
            case 19:
                return a.f(17519171600384L, xa.k.f36809a);
            default:
                return a.f(16913581211648L, xa.k.f36809a);
        }
    }
}
