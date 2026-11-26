package com.iab.omid.library.applovin.walking;

import android.view.View;
import com.iab.omid.library.applovin.internal.e;
import com.iab.omid.library.applovin.utils.h;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes3.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final HashMap<View, String> f21047a = new HashMap<>();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final HashMap<View, C0191a> f21048b = new HashMap<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final HashMap<String, View> f21049c = new HashMap<>();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final HashSet<View> f21050d = new HashSet<>();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final HashSet<String> f21051e = new HashSet<>();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final HashSet<String> f21052f = new HashSet<>();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final HashMap<String, String> f21053g = new HashMap<>();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final HashSet<String> f21054h = new HashSet<>();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final Map<View, Boolean> f21055i = new WeakHashMap();
    private boolean j;

    /* JADX INFO: renamed from: com.iab.omid.library.applovin.walking.a$a, reason: collision with other inner class name */
    public static class C0191a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final e f21056a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final ArrayList<String> f21057b = new ArrayList<>();

        public C0191a(e eVar, String str) {
            this.f21056a = eVar;
            a(str);
        }

        public e a() {
            return this.f21056a;
        }

        public void a(String str) {
            this.f21057b.add(str);
        }

        public ArrayList<String> b() {
            return this.f21057b;
        }
    }

    private Boolean a(View view) {
        if (view.hasWindowFocus()) {
            this.f21055i.remove(view);
            return Boolean.FALSE;
        }
        if (this.f21055i.containsKey(view)) {
            return this.f21055i.get(view);
        }
        Map<View, Boolean> map = this.f21055i;
        Boolean bool = Boolean.FALSE;
        map.put(view, bool);
        return bool;
    }

    private String a(View view, boolean z10) {
        if (!view.isAttachedToWindow()) {
            return "notAttached";
        }
        if (a(view).booleanValue() && !z10) {
            return "noWindowFocus";
        }
        HashSet hashSet = new HashSet();
        while (view != null) {
            String strA = h.a(view);
            if (strA != null) {
                return strA;
            }
            hashSet.add(view);
            Object parent = view.getParent();
            view = parent instanceof View ? (View) parent : null;
        }
        this.f21050d.addAll(hashSet);
        return null;
    }

    private void a(com.iab.omid.library.applovin.adsession.a aVar) {
        Iterator<e> it = aVar.f().iterator();
        while (it.hasNext()) {
            a(it.next(), aVar);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void a(e eVar, com.iab.omid.library.applovin.adsession.a aVar) {
        View view = (View) eVar.c().get();
        if (view == null) {
            return;
        }
        C0191a c0191a = this.f21048b.get(view);
        if (c0191a != null) {
            c0191a.a(aVar.c());
        } else {
            this.f21048b.put(view, new C0191a(eVar, aVar.c()));
        }
    }

    public View a(String str) {
        return this.f21049c.get(str);
    }

    public void a() {
        this.f21047a.clear();
        this.f21048b.clear();
        this.f21049c.clear();
        this.f21050d.clear();
        this.f21051e.clear();
        this.f21052f.clear();
        this.f21053g.clear();
        this.j = false;
        this.f21054h.clear();
    }

    public C0191a b(View view) {
        C0191a c0191a = this.f21048b.get(view);
        if (c0191a != null) {
            this.f21048b.remove(view);
        }
        return c0191a;
    }

    public String b(String str) {
        return this.f21053g.get(str);
    }

    public HashSet<String> b() {
        return this.f21052f;
    }

    public String c(View view) {
        if (this.f21047a.size() == 0) {
            return null;
        }
        String str = this.f21047a.get(view);
        if (str != null) {
            this.f21047a.remove(view);
        }
        return str;
    }

    public HashSet<String> c() {
        return this.f21051e;
    }

    public boolean c(String str) {
        return this.f21054h.contains(str);
    }

    public c d(View view) {
        if (this.f21050d.contains(view)) {
            return c.PARENT_VIEW;
        }
        return this.j ? c.OBSTRUCTION_VIEW : c.UNDERLYING_VIEW;
    }

    public void d() {
        this.j = true;
    }

    public void e() {
        com.iab.omid.library.applovin.internal.c cVarC = com.iab.omid.library.applovin.internal.c.c();
        if (cVarC != null) {
            for (com.iab.omid.library.applovin.adsession.a aVar : cVarC.a()) {
                View viewE = aVar.e();
                if (aVar.h()) {
                    String strC = aVar.c();
                    if (viewE != null) {
                        boolean zE = h.e(viewE);
                        if (zE) {
                            this.f21054h.add(strC);
                        }
                        String strA = a(viewE, zE);
                        if (strA == null) {
                            this.f21051e.add(strC);
                            this.f21047a.put(viewE, strC);
                            a(aVar);
                        } else if (strA != "noWindowFocus") {
                            this.f21052f.add(strC);
                            this.f21049c.put(strC, viewE);
                            this.f21053g.put(strC, strA);
                        }
                    } else {
                        this.f21052f.add(strC);
                        this.f21053g.put(strC, "noAdView");
                    }
                }
            }
        }
    }

    public boolean e(View view) {
        if (!this.f21055i.containsKey(view)) {
            return true;
        }
        this.f21055i.put(view, Boolean.TRUE);
        return false;
    }
}
