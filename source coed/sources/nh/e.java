package nh;

import ag.g0;
import ag.h0;
import android.app.Activity;
import android.content.Intent;
import android.os.Build;
import android.view.Display;
import android.view.Window;
import android.view.WindowManager;
import com.ctc.wstx.cfg.XmlConsts;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import kg.f3;
import kg.g3;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static List<Integer> f29112a = dc.u.f21755a;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f29113a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f29114b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f29115c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final float f29116d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final long f29117e;

        public a(String str, int i10, int i11, float f10) {
            cc.n nVar = g0.f588c;
            long jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a;
            this.f29113a = str;
            this.f29114b = i10;
            this.f29115c = i11;
            this.f29116d = f10;
            this.f29117e = jCurrentTimeMillis;
        }
    }

    public static void a(Activity activity) {
        Object next;
        Window window;
        WindowManager.LayoutParams attributes;
        String strE = h0.E(g3.Q0.y(true));
        if (strE != null) {
            List listX = xc.n.X(strE, new String[]{"×"}, 0, 6);
            String str = (String) listX.get(0);
            String str2 = (String) listX.get(1);
            String str3 = (String) listX.get(2);
            Iterator it = b(activity).iterator();
            while (true) {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                Display.Mode mode = (Display.Mode) next;
                if (kotlin.jvm.internal.l.a(String.valueOf(mode.getPhysicalWidth()), str) && kotlin.jvm.internal.l.a(String.valueOf(mode.getPhysicalHeight()), str2) && kotlin.jvm.internal.l.a(String.valueOf(mode.getRefreshRate()), str3)) {
                    break;
                }
            }
            Display.Mode mode2 = (Display.Mode) next;
            if (mode2 == null || (window = activity.getWindow()) == null || (attributes = window.getAttributes()) == null) {
                return;
            }
            attributes.preferredDisplayModeId = mode2.getModeId();
            activity.getWindow().setAttributes(attributes);
        }
    }

    public static List b(Activity activity) {
        boolean z10 = m1.f35931a;
        Display.Mode[] supportedModes = m1.j(activity).getSupportedModes();
        if (supportedModes == null) {
            return dc.u.f21755a;
        }
        ArrayList arrayList = new ArrayList();
        for (Display.Mode mode : supportedModes) {
            if (mode.getRefreshRate() >= 23.0f) {
                arrayList.add(mode);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code restructure failed: missing block: B:20:0x003f, code lost:
    
        if (kotlin.jvm.internal.l.a(r9.f29113a, r14) == false) goto L22;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public static nh.e.a c(android.app.Activity r8, nh.e.a r9, int r10, int r11, double r12, java.lang.String r14) {
        /*
            r0 = 320(0x140, float:4.48E-43)
            r1 = 0
            if (r10 < r0) goto L59
            r0 = 200(0xc8, float:2.8E-43)
            if (r11 < r0) goto L59
            r2 = 4627167142146473984(0x4037000000000000, double:23.0)
            int r0 = (r12 > r2 ? 1 : (r12 == r2 ? 0 : -1))
            if (r0 >= 0) goto L10
            goto L59
        L10:
            if (r9 == 0) goto L42
            int r0 = r9.f29114b
            if (r0 != r10) goto L27
            int r0 = r9.f29115c
            if (r0 != r11) goto L27
            float r0 = r9.f29116d
            int r0 = a4.b.m(r0)
            int r2 = a4.b.l(r12)
            if (r0 != r2) goto L27
            goto L41
        L27:
            cc.n r0 = ag.g0.f588c
            long r2 = r9.f29117e
            r4 = 10000(0x2710, double:4.9407E-320)
            long r2 = r2 + r4
            long r4 = java.lang.System.currentTimeMillis()
            long r6 = ag.g0.f586a
            long r4 = r4 + r6
            int r0 = (r2 > r4 ? 1 : (r2 == r4 ? 0 : -1))
            if (r0 >= 0) goto L41
            java.lang.String r0 = r9.f29113a
            boolean r0 = kotlin.jvm.internal.l.a(r0, r14)
            if (r0 == 0) goto L42
        L41:
            return r9
        L42:
            nh.e$a r9 = new nh.e$a
            float r0 = (float) r12
            r9.<init>(r14, r10, r11, r0)
            int r14 = android.os.Build.VERSION.SDK_INT     // Catch: java.lang.Exception -> L52
            r0 = 23
            if (r14 < r0) goto L54
            e(r8, r10, r11, r12)     // Catch: java.lang.Exception -> L52
            return r9
        L52:
            r8 = move-exception
            goto L55
        L54:
            return r9
        L55:
            ag.g0.b(r8, r1)
            return r9
        L59:
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: nh.e.c(android.app.Activity, nh.e$a, int, int, double, java.lang.String):nh.e$a");
    }

    public static void d(BaseTopLevelActivity baseTopLevelActivity) {
        Object next;
        if (!studio.scillarium.ottnavigator.a.f33453f) {
            og.e0.f29925a.getClass();
            if (og.e0.f29927c && g3.f26777y.l(true)) {
                cc.n nVar = g0.f588c;
                studio.scillarium.ottnavigator.a.j = System.currentTimeMillis() + g0.f586a;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                studio.scillarium.ottnavigator.b bVarA = studio.scillarium.ottnavigator.b.a.a();
                Intent intent = new Intent();
                String[] strArr = xa.k.f36809a;
                intent.setPackage(ah.a.f(104410654965760L, strArr));
                intent.setAction(ah.a.f(104522324115456L, strArr));
                bVarA.sendBroadcast(intent);
            }
        }
        if (baseTopLevelActivity.isFinishing() || f29112a.isEmpty()) {
            return;
        }
        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
        if (studio.scillarium.ottnavigator.b.a.a().l() && kotlin.jvm.internal.l.a(g3.I.y(true), "res")) {
            String strY = g3.Q0.y(true);
            if (strY == null || xc.n.J(strY)) {
                try {
                    WindowManager.LayoutParams attributes = baseTopLevelActivity.getWindow().getAttributes();
                    if (attributes.preferredDisplayModeId == 0) {
                        return;
                    }
                    Iterator it = b(baseTopLevelActivity).iterator();
                    do {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                    } while (((Display.Mode) next).getModeId() != attributes.preferredDisplayModeId);
                    Display.Mode mode = (Display.Mode) next;
                    if (mode == null) {
                        return;
                    }
                    if ((mode.getPhysicalHeight() != 1080 || mode.getRefreshRate() < 50.0f) && h0.E(g3.J.y(true)) == null) {
                        attributes.preferredDisplayModeId = ((Number) dc.s.b0(f29112a)).intValue();
                        baseTopLevelActivity.getWindow().setAttributes(attributes);
                    }
                } catch (Exception e10) {
                    g0.b(e10, null);
                }
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0030  */
    /* JADX WARN: Code duplicated, block: B:121:0x031e  */
    /* JADX WARN: Code duplicated, block: B:131:0x033c  */
    /* JADX WARN: Code duplicated, block: B:145:0x0362  */
    /* JADX WARN: Code duplicated, block: B:158:0x03a2  */
    /* JADX WARN: Code duplicated, block: B:159:0x03a4  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v1, types: [java.util.List<java.lang.Integer>] */
    /* JADX WARN: Type inference failed for: r0v17, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r0v2, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r0v3, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r13v4 */
    /* JADX WARN: Type inference failed for: r7v29, types: [dc.u] */
    /* JADX WARN: Type inference failed for: r7v30 */
    /* JADX WARN: Type inference failed for: r7v34, types: [java.util.ArrayList] */
    public static void e(Activity activity, int i10, int i11, double d10) {
        boolean z10;
        ?? arrayList;
        ?? arrayList2;
        boolean z11;
        boolean z12;
        boolean z13;
        boolean z14;
        boolean z15;
        boolean z16;
        int i12 = 0;
        if (!studio.scillarium.ottnavigator.a.f33453f) {
            float f10 = (float) d10;
            og.e0.f29925a.getClass();
            String[] strArr = xa.k.f36809a;
            ah.a.f(104054172680192L, strArr);
            if (!og.e0.f29926b) {
                og.e0.f29926b = true;
                if (Build.VERSION.SDK_INT >= 28) {
                    cc.n nVar = vh.p.f35950a;
                    if (!vh.p.i() && b(activity).size() <= 1) {
                        z16 = true;
                    } else {
                        z16 = false;
                    }
                } else {
                    z16 = false;
                }
                og.e0.f29927c = z16;
            }
            if (og.e0.f29927c && g3.f26777y.l(true)) {
                cc.n nVar2 = g0.f588c;
                studio.scillarium.ottnavigator.a.j = System.currentTimeMillis() + g0.f586a;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                studio.scillarium.ottnavigator.b bVarA = studio.scillarium.ottnavigator.b.a.a();
                Intent intent = new Intent();
                intent.setPackage(ah.a.f(104071352549376L, strArr));
                intent.setAction(ah.a.f(104183021699072L, strArr));
                intent.putExtra(ah.a.f(104337640521728L, strArr), f10);
                intent.putExtra(ah.a.f(104354820390912L, strArr), i11);
                intent.putExtra(ah.a.f(104384885161984L, strArr), i10);
                bVarA.sendBroadcast(intent);
            }
        }
        if (activity.isFinishing()) {
            return;
        }
        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
        if (!studio.scillarium.ottnavigator.b.a.a().l() || kotlin.jvm.internal.l.a(g3.I.y(true), XmlConsts.XML_SA_NO)) {
            return;
        }
        String strY = g3.Q0.y(true);
        if (strY == null || xc.n.J(strY)) {
            List listB = b(activity);
            if (listB.size() < 2) {
                return;
            }
            if (f29112a.isEmpty()) {
                List listB2 = b(activity);
                boolean z17 = m1.f35931a;
                cc.j jVarV = m1.v(activity);
                int iIntValue = ((Number) jVarV.f5588a).intValue();
                int iIntValue2 = ((Number) jVarV.f5589b).intValue();
                ArrayList arrayList3 = new ArrayList();
                for (Object obj : listB2) {
                    Display.Mode mode = (Display.Mode) obj;
                    if (mode.getRefreshRate() >= 23.0f && mode.getPhysicalWidth() == iIntValue && mode.getPhysicalHeight() == iIntValue2) {
                        arrayList3.add(obj);
                    }
                }
                final c cVar = new c();
                List listR0 = dc.s.r0(arrayList3, new Comparator() { // from class: nh.d
                    @Override // java.util.Comparator
                    public final int compare(Object obj2, Object obj3) {
                        return ((Number) cVar.invoke(obj2, obj3)).intValue();
                    }
                });
                ArrayList arrayList4 = new ArrayList(dc.m.O(listR0));
                Iterator it = listR0.iterator();
                while (it.hasNext()) {
                    arrayList4.add(Integer.valueOf(((Display.Mode) it.next()).getModeId()));
                }
                List<Integer> listX0 = dc.s.x0(arrayList4);
                f29112a = listX0;
                z10 = !listX0.isEmpty();
            } else {
                z10 = true;
            }
            if (z10) {
                String strE = h0.E(g3.J.y(true));
                if (strE != null) {
                    List listX = xc.n.X(strE, new String[]{"×"}, 0, 6);
                    String str = (String) listX.get(0);
                    String str2 = (String) listX.get(1);
                    ArrayList arrayList5 = new ArrayList();
                    for (Object obj2 : listB) {
                        Display.Mode mode2 = (Display.Mode) obj2;
                        if (mode2.getPhysicalWidth() == Integer.parseInt(str) && mode2.getPhysicalHeight() == Integer.parseInt(str2)) {
                            arrayList5.add(obj2);
                        }
                    }
                    arrayList = new ArrayList(dc.m.O(arrayList5));
                    int size = arrayList5.size();
                    int i13 = 0;
                    while (i13 < size) {
                        Object obj3 = arrayList5.get(i13);
                        i13++;
                        arrayList.add(Integer.valueOf(((Display.Mode) obj3).getModeId()));
                    }
                } else if (kotlin.jvm.internal.l.a(g3.I.y(true), "res")) {
                    ArrayList arrayList6 = new ArrayList();
                    for (Object obj4 : listB) {
                        Display.Mode mode3 = (Display.Mode) obj4;
                        if (mode3.getPhysicalWidth() >= i10 && mode3.getPhysicalHeight() >= i11) {
                            arrayList6.add(obj4);
                        }
                    }
                    arrayList = new ArrayList(dc.m.O(arrayList6));
                    int size2 = arrayList6.size();
                    int i14 = 0;
                    while (i14 < size2) {
                        Object obj5 = arrayList6.get(i14);
                        i14++;
                        arrayList.add(Integer.valueOf(((Display.Mode) obj5).getModeId()));
                    }
                } else {
                    arrayList = f29112a;
                }
                String strE2 = h0.E(f3.f26613g0.c());
                if (strE2 != null) {
                    List listX2 = xc.n.X(strE2, new String[]{","}, 0, 6);
                    arrayList2 = new ArrayList(dc.m.O(listX2));
                    Iterator it2 = listX2.iterator();
                    while (it2.hasNext()) {
                        arrayList2.add(xc.n.W((String) it2.next(), new char[]{'x'}, 6));
                    }
                } else {
                    arrayList2 = dc.u.f21755a;
                }
                ArrayList arrayList7 = new ArrayList();
                for (Object obj6 : listB) {
                    if (arrayList.contains(Integer.valueOf(((Display.Mode) obj6).getModeId()))) {
                        arrayList7.add(obj6);
                    }
                }
                ArrayList arrayList8 = new ArrayList();
                int size3 = arrayList7.size();
                int i15 = 0;
                while (i15 < size3) {
                    Object obj7 = arrayList7.get(i15);
                    i15++;
                    Display.Mode mode4 = (Display.Mode) obj7;
                    Iterable iterable = (Iterable) arrayList2;
                    if ((iterable instanceof Collection) && ((Collection) iterable).isEmpty()) {
                        z14 = true;
                        break;
                    }
                    Iterator it3 = iterable.iterator();
                    while (true) {
                        if (!it3.hasNext()) {
                            z14 = true;
                            break;
                        }
                        List list = (List) it3.next();
                        String str3 = (String) dc.s.e0(i12, list);
                        if (str3 != null) {
                            Integer numN = xc.k.n(10, str3);
                            int physicalWidth = mode4.getPhysicalWidth();
                            if (numN != null && numN.intValue() == physicalWidth) {
                                z12 = true;
                            } else {
                                z12 = false;
                            }
                        } else {
                            z12 = false;
                        }
                        if (z12) {
                            String str4 = (String) dc.s.e0(1, list);
                            if (str4 != null) {
                                Integer numN2 = xc.k.n(10, str4);
                                int physicalHeight = mode4.getPhysicalHeight();
                                if (numN2 != null && numN2.intValue() == physicalHeight) {
                                    z15 = true;
                                } else {
                                    z15 = false;
                                }
                            } else {
                                z15 = false;
                            }
                            if (z15) {
                                String str5 = (String) dc.s.e0(2, list);
                                Float fM = str5 != null ? xc.k.m(str5) : null;
                                if (fM != null && fM.floatValue() == mode4.getRefreshRate()) {
                                    z13 = true;
                                } else {
                                    z13 = false;
                                }
                            } else {
                                z13 = false;
                            }
                        } else {
                            z13 = false;
                        }
                        if (z13) {
                            z14 = false;
                            break;
                        }
                        i12 = 0;
                    }
                    if (z14) {
                        arrayList8.add(obj7);
                    }
                    i12 = 0;
                }
                ArrayList arrayList9 = new ArrayList();
                int size4 = arrayList8.size();
                int i16 = 0;
                while (i16 < size4) {
                    Object obj8 = arrayList8.get(i16);
                    i16++;
                    Display.Mode mode5 = (Display.Mode) obj8;
                    String strY2 = g3.I.y(true);
                    if (kotlin.jvm.internal.l.a(strY2, "1x")) {
                        if (a4.b.m(mode5.getRefreshRate()) == a4.b.l(d10)) {
                            z11 = true;
                        } else {
                            z11 = false;
                        }
                    } else if (kotlin.jvm.internal.l.a(strY2, "2x")) {
                        Iterable fVar = new uc.f(1, 5, 1);
                        if (!(fVar instanceof Collection) || !((Collection) fVar).isEmpty()) {
                            Iterator it4 = fVar.iterator();
                            while (true) {
                                if (((uc.e) it4).f34761c) {
                                    if (a4.b.m(mode5.getRefreshRate() / ((float) ((uc.e) it4).nextInt())) == a4.b.l(d10)) {
                                        z11 = true;
                                    }
                                }
                            }
                        }
                        z11 = false;
                    } else if (a4.b.m(mode5.getRefreshRate()) >= a4.b.l(d10)) {
                        z11 = true;
                    } else {
                        z11 = false;
                    }
                    if (z11) {
                        arrayList9.add(obj8);
                    }
                }
                ArrayList arrayList10 = !arrayList9.isEmpty() ? arrayList9 : null;
                if (arrayList10 == null) {
                    return;
                }
                final nh.a aVar = new nh.a(d10);
                List listR1 = dc.s.r0(arrayList10, new Comparator() { // from class: nh.b
                    @Override // java.util.Comparator
                    public final int compare(Object obj9, Object obj10) {
                        return ((Number) aVar.invoke(obj9, obj10)).intValue();
                    }
                });
                WindowManager.LayoutParams attributes = activity.getWindow().getAttributes();
                attributes.preferredDisplayModeId = ((Display.Mode) dc.s.b0(listR1)).getModeId();
                activity.getWindow().setAttributes(attributes);
            }
        }
    }

    public static float f(Float f10, Double d10) {
        float fFloatValue = f10.floatValue();
        float fFloatValue2 = d10.floatValue();
        int iM = a4.b.m(fFloatValue);
        int iM2 = a4.b.m(fFloatValue2);
        if (iM != iM2) {
            float f11 = fFloatValue2 * 0.51f;
            if (fFloatValue > fFloatValue2 * 1.99f || f11 > fFloatValue) {
                float f12 = 0.51f * fFloatValue;
                if (fFloatValue2 > 1.99f * fFloatValue || f12 > fFloatValue2) {
                    if (iM <= iM2 / 2) {
                        return Math.abs(fFloatValue - (fFloatValue2 / 2.0f));
                    }
                    if (iM2 <= iM / 2) {
                        return Math.abs(fFloatValue2 - (fFloatValue / 2.0f));
                    }
                    if (iM <= iM2 / 3) {
                        return Math.abs(fFloatValue - (fFloatValue2 / 3.0f));
                    }
                    if (iM2 <= iM / 3) {
                        return Math.abs(fFloatValue2 - (fFloatValue / 3.0f));
                    }
                    if (iM <= iM2 / 4) {
                        return Math.abs(fFloatValue - (fFloatValue2 / 4.0f));
                    }
                    return iM2 <= iM / 4 ? Math.abs(fFloatValue2 - (fFloatValue / 4.0f)) : Math.abs(fFloatValue - fFloatValue2);
                }
            }
        }
        return Math.abs(fFloatValue - fFloatValue2);
    }
}
