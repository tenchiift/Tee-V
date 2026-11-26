package com.google.android.gms.common.api.internal;

import ah.e2;
import ah.v1;
import android.app.Activity;
import com.huawei.hms.framework.common.NetworkUtil;
import java.util.LinkedHashMap;
import org.videolan.libvlc.interfaces.IMediaList;
import org.w3c.dom.Element;
import org.w3c.dom.Node;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.StackedIconView;
import vh.m1;

/* JADX INFO: loaded from: classes.dex */
public class n {
    public static zc.p a() {
        zc.p pVar = new zc.p(true);
        pVar.U(null);
        return pVar;
    }

    public static int b(Comparable comparable, Comparable comparable2) {
        if (comparable == comparable2) {
            return 0;
        }
        if (comparable == null) {
            return -1;
        }
        if (comparable2 == null) {
            return 1;
        }
        return comparable.compareTo(comparable2);
    }

    public static final Element c(String str, Element element) {
        Node firstChild = element.getFirstChild();
        Object obj = null;
        if (firstChild == null) {
            return null;
        }
        sd.a aVar = new sd.a();
        aVar.f32665a = firstChild;
        while (aVar.hasNext()) {
            Object next = aVar.next();
            if (kotlin.jvm.internal.l.a(((Element) next).getLocalName(), str)) {
                obj = next;
                break;
            }
        }
        return (Element) obj;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public static final Class d(vc.c cVar) {
        Class<?> clsA = ((kotlin.jvm.internal.d) cVar).a();
        if (clsA.isPrimitive()) {
            String name = clsA.getName();
            switch (name.hashCode()) {
                case -1325958191:
                    if (name.equals("double")) {
                        return Double.class;
                    }
                    break;
                case 104431:
                    if (name.equals("int")) {
                        return Integer.class;
                    }
                    break;
                case 3039496:
                    if (name.equals("byte")) {
                        return Byte.class;
                    }
                    break;
                case 3052374:
                    if (name.equals("char")) {
                        return Character.class;
                    }
                    break;
                case 3327612:
                    if (name.equals("long")) {
                        return Long.class;
                    }
                    break;
                case 3625364:
                    if (name.equals("void")) {
                        return Void.class;
                    }
                    break;
                case 64711720:
                    if (name.equals("boolean")) {
                        return Boolean.class;
                    }
                    break;
                case 97526364:
                    if (name.equals("float")) {
                        return Float.class;
                    }
                    break;
                case 109413500:
                    if (name.equals("short")) {
                        return Short.class;
                    }
                    break;
            }
        }
        return clsA;
    }

    public static void e(StackedIconView stackedIconView) {
        if (stackedIconView == null) {
            return;
        }
        boolean z10 = m1.f35931a;
        stackedIconView.setItemSizePx(m1.m(14));
        stackedIconView.setItemPaddingPx(m1.m(1));
        int iC = m1.c(R.attr.fg_highlight, stackedIconView.getContext());
        StackedIconView.a(stackedIconView, "bad", IMediaList.Event.EndReached, null, null, 24);
        StackedIconView.a(stackedIconView, "dup", 1896, null, null, 24);
        StackedIconView.a(stackedIconView, "arch", 729, null, null, 24);
        StackedIconView.a(stackedIconView, "fav", 1229, null, null, 24);
        StackedIconView.a(stackedIconView, "act", 1035, Integer.valueOf(iC), null, 16);
    }

    public static void f(kh.b bVar, LinkedHashMap linkedHashMap) throws XmlPullParserException {
        XmlPullParser xmlPullParser = bVar.f27017a;
        String strE = null;
        String strE2 = null;
        while (xmlPullParser.getEventType() != 1) {
            int eventType = xmlPullParser.getEventType();
            if (eventType == 2) {
                String name = xmlPullParser.getName();
                if (name.equals("key")) {
                    strE = ag.h0.E(xmlPullParser.getText());
                } else if (name.equals("value")) {
                    strE2 = ag.h0.E(xmlPullParser.getText());
                }
            } else if (eventType == 3 && xmlPullParser.getName().equals("item")) {
                if (strE != null && strE2 != null) {
                    linkedHashMap.put(strE, strE2);
                }
                strE = null;
                strE2 = null;
            }
            bVar.next();
        }
    }

    public static void g(StackedIconView stackedIconView, ng.e eVar, Activity activity) {
        if (stackedIconView == null) {
            return;
        }
        int i10 = 8;
        stackedIconView.c(eVar.f29052k ? 0 : 8, "arch");
        ah.r0.b bVar = ah.r0.f995a;
        stackedIconView.c((ah.r0.f995a.f998a.isEmpty() || ah.r0.f995a.f998a.get(eVar) == null) ? 8 : 0, "dup");
        e2.f761a.getClass();
        e2.f769i.getClass();
        stackedIconView.c(v1.h(eVar) ? 0 : 8, "fav");
        stackedIconView.c(e2.f765e.f828f.a(eVar) ? 0 : 8, "bad");
        if (activity instanceof PlayerActivity) {
            nh.u uVar = ((PlayerActivity) activity).f33401o;
            if (uVar == null) {
                uVar = null;
            }
            if (uVar.f29190b.equals(eVar)) {
                i10 = 0;
            }
        }
        stackedIconView.c(i10, "act");
    }

    public static final long h(String str, long j, long j10, long j11) {
        String property;
        int i10 = ed.a0.f22522a;
        try {
            property = System.getProperty(str);
        } catch (SecurityException unused) {
            property = null;
        }
        if (property == null) {
            return j;
        }
        Long lO = xc.k.o(property);
        if (lO == null) {
            throw new IllegalStateException(("System property '" + str + "' has unrecognized value '" + property + '\'').toString());
        }
        long jLongValue = lO.longValue();
        if (j10 <= jLongValue && jLongValue <= j11) {
            return jLongValue;
        }
        throw new IllegalStateException(("System property '" + str + "' should be in range " + j10 + ".." + j11 + ", but is '" + jLongValue + '\'').toString());
    }

    public static int i(int i10, int i11, String str) {
        return (int) h(str, i10, 1, (i11 & 8) != 0 ? NetworkUtil.UNAVAILABLE : 2097150);
    }
}
