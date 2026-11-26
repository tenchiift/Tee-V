package jh;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedList;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class b0 {
    public static void a(j jVar, j jVar2) {
        LinkedHashMap linkedHashMap;
        j jVar3 = new j(jVar, jVar2.f25966b);
        jVar3.f25977n = true;
        jVar3.f25967c = jVar2.f25967c;
        jVar3.f25969e = jVar2.f25969e;
        jVar3.f25970f = jVar2.f25970f;
        jVar3.j = jVar2.j;
        jVar3.f25974k = jVar2.f25974k;
        jVar3.f25975l = jVar2.f25975l;
        jVar3.f25976m = jVar2.f25976m;
        jVar3.f25980q = jVar2.f25980q;
        HashMap map = jVar2.f25979p;
        if (map != null) {
            ArrayList arrayList = new ArrayList(map.size());
            for (Map.Entry entry : map.entrySet()) {
                arrayList.add(new cc.j(entry.getKey(), entry.getValue()));
            }
            linkedHashMap = new LinkedHashMap(dc.b0.n(arrayList));
        } else {
            linkedHashMap = null;
        }
        jVar3.f25979p = linkedHashMap;
        jVar.f25968d.add(jVar3);
        Iterator it = jVar2.f25968d.iterator();
        while (true) {
            ag.y.a aVar = (ag.y.a) it;
            if (!aVar.hasNext()) {
                return;
            } else {
                a(jVar3, (j) aVar.next());
            }
        }
    }

    public static void b(List list) {
        ag.y.a aVar;
        LinkedList linkedList = new LinkedList(list);
        while (!linkedList.isEmpty()) {
            j jVar = (j) linkedList.remove();
            ag.y<j> yVar = jVar.f25968d;
            if (!yVar.isEmpty()) {
                if (!kotlin.jvm.internal.l.a(jVar.f25978o, Boolean.TRUE)) {
                    if (yVar != null && yVar.isEmpty()) {
                        jVar.f25978o = Boolean.TRUE;
                        break;
                    }
                    Iterator it = yVar.iterator();
                    do {
                        aVar = (ag.y.a) it;
                        if (!aVar.hasNext()) {
                            jVar.f25978o = Boolean.TRUE;
                            break;
                        }
                    } while (kotlin.jvm.internal.l.a(((j) aVar.next()).f25978o, Boolean.TRUE));
                }
                linkedList.addAll(yVar);
            }
        }
    }

    public static String c() {
        String str = studio.scillarium.ottnavigator.b.f33463h.get("vod-series");
        if (str != null) {
            return str;
        }
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.vod_folder_series);
        if (string.length() <= 0) {
            return string;
        }
        StringBuilder sb2 = new StringBuilder();
        char cCharAt = string.charAt(0);
        return a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string, 1);
    }

    public static String d() {
        String str = studio.scillarium.ottnavigator.b.f33463h.get("vod-video");
        if (str != null) {
            return str;
        }
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.vod_folder_movies);
        if (string.length() <= 0) {
            return string;
        }
        StringBuilder sb2 = new StringBuilder();
        char cCharAt = string.charAt(0);
        return a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string, 1);
    }

    public static void e(List list) {
        LinkedList linkedList = new LinkedList(list);
        int i10 = 0;
        while (!linkedList.isEmpty()) {
            j jVar = (j) linkedList.remove();
            jVar.f25981r = i10;
            linkedList.addAll(jVar.f25968d);
            i10++;
        }
    }
}
