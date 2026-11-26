package ua;

import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import c4.a0;
import j$.util.DesugarCollections;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.Iterator;
import java.util.WeakHashMap;
import java.util.concurrent.TimeUnit;
import o7.t;
import oa.l;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import qa.e;
import t3.h;

/* JADX INFO: loaded from: classes3.dex */
public final class a {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final a f34723h = new a();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Handler f34724i = new Handler(Looper.getMainLooper());
    public static Handler j = null;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final c f34725k = new c();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final d f34726l = new d();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f34728b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final a0 f34730d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final ua.c f34732f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f34733g;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f34727a = new ArrayList();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList f34729c = new ArrayList();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ua.b f34731e = new ua.b();

    /* JADX INFO: renamed from: ua.a$a, reason: collision with other inner class name */
    public interface InterfaceC0372a extends b {
        void b();
    }

    public interface b {
        void a();
    }

    public class c implements Runnable {
        /* JADX WARN: Code duplicated, block: B:136:0x00df A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:137:0x00c5 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:30:0x00b3  */
        /* JADX WARN: Code duplicated, block: B:31:0x00b7  */
        /* JADX WARN: Code duplicated, block: B:33:0x00bf  */
        /* JADX WARN: Code duplicated, block: B:36:0x00ca  */
        /* JADX WARN: Code duplicated, block: B:38:0x00d7  */
        /* JADX WARN: Code duplicated, block: B:40:0x00dc  */
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.lang.Runnable
        public final void run() {
            a aVar;
            Iterator it;
            Iterator it2;
            a aVar2;
            Boolean bool;
            HashSet hashSet;
            View view;
            String str;
            String strA;
            Object parent;
            a aVar3 = a.f34723h;
            aVar3.f34728b = 0;
            aVar3.f34729c.clear();
            Iterator it3 = DesugarCollections.unmodifiableCollection(qa.c.f31611c.f31613b).iterator();
            while (it3.hasNext()) {
                ((l) it3.next()).getClass();
            }
            aVar3.f34733g = System.nanoTime();
            a0 a0Var = aVar3.f34730d;
            ua.c cVar = aVar3.f34732f;
            ua.b bVar = aVar3.f34731e;
            HashMap<String, String> map = bVar.f34740g;
            HashMap<View, String> map2 = bVar.f34734a;
            HashSet<View> hashSet2 = bVar.f34737d;
            HashMap<String, View> map3 = bVar.f34736c;
            HashSet<String> hashSet3 = bVar.f34738e;
            HashSet<String> hashSet4 = bVar.f34739f;
            qa.c cVar2 = qa.c.f31611c;
            if (cVar2 != null) {
                Iterator it4 = DesugarCollections.unmodifiableCollection(cVar2.f31613b).iterator();
                while (it4.hasNext()) {
                    l lVar = (l) it4.next();
                    View view2 = (View) lVar.f29790d.get();
                    if (!lVar.f29792f || lVar.f29793g) {
                        it2 = it4;
                        aVar2 = aVar3;
                        bVar = bVar;
                    } else {
                        String str2 = lVar.f29794h;
                        if (view2 != null) {
                            if (view2.isAttachedToWindow()) {
                                it2 = it4;
                                WeakHashMap weakHashMap = bVar.f34741h;
                                if (view2.hasWindowFocus()) {
                                    weakHashMap.remove(view2);
                                    bool = Boolean.FALSE;
                                } else {
                                    if (weakHashMap.containsKey(view2)) {
                                        bool = (Boolean) weakHashMap.get(view2);
                                    } else {
                                        Boolean bool2 = Boolean.FALSE;
                                        weakHashMap.put(view2, bool2);
                                        bool = bool2;
                                    }
                                    if (bool.booleanValue()) {
                                        aVar2 = aVar3;
                                        str = "noWindowFocus";
                                    } else {
                                        hashSet = new HashSet();
                                        view = view2;
                                        while (true) {
                                            if (view == null) {
                                                aVar2 = aVar3;
                                                hashSet2.addAll(hashSet);
                                                str = null;
                                                break;
                                            }
                                            strA = ta.d.a(view);
                                            if (strA != null) {
                                                str = strA;
                                                aVar2 = aVar3;
                                                break;
                                            }
                                            hashSet.add(view);
                                            parent = view.getParent();
                                            a aVar4 = aVar3;
                                            if (parent instanceof View) {
                                                view = (View) parent;
                                            } else {
                                                view = null;
                                            }
                                            aVar3 = aVar4;
                                        }
                                    }
                                }
                                if (bool.booleanValue()) {
                                    aVar2 = aVar3;
                                    str = "noWindowFocus";
                                } else {
                                    hashSet = new HashSet();
                                    view = view2;
                                    while (true) {
                                        if (view == null) {
                                            aVar2 = aVar3;
                                            hashSet2.addAll(hashSet);
                                            str = null;
                                            break;
                                        }
                                        strA = ta.d.a(view);
                                        if (strA != null) {
                                            str = strA;
                                            aVar2 = aVar3;
                                            break;
                                        }
                                        hashSet.add(view);
                                        parent = view.getParent();
                                        a aVar5 = aVar3;
                                        if (parent instanceof View) {
                                            view = (View) parent;
                                        } else {
                                            view = null;
                                        }
                                        aVar3 = aVar5;
                                    }
                                }
                            } else {
                                it2 = it4;
                                str = "notAttached";
                                aVar2 = aVar3;
                                bVar = bVar;
                            }
                            if (str == null) {
                                hashSet3.add(str2);
                                map2.put(view2, str2);
                                Iterator it5 = lVar.f29789c.iterator();
                                if (it5.hasNext()) {
                                    ((e) it5.next()).getClass();
                                    throw null;
                                }
                            } else if (str != "noWindowFocus") {
                                hashSet4.add(str2);
                                map3.put(str2, view2);
                                map.put(str2, str);
                            }
                        } else {
                            hashSet4.add(str2);
                            map.put(str2, "noAdView");
                            it4 = it4;
                        }
                    }
                    it4 = it2;
                    bVar = bVar;
                    aVar3 = aVar2;
                }
            }
            a aVar6 = aVar3;
            ua.b bVar2 = bVar;
            View view3 = null;
            long jNanoTime = System.nanoTime();
            t tVar = (t) a0Var.f4746b;
            if (hashSet4.size() > 0) {
                Iterator<String> it6 = hashSet4.iterator();
                while (it6.hasNext()) {
                    String next = it6.next();
                    Iterator<String> it7 = it6;
                    JSONObject jSONObjectA = tVar.a(view3);
                    View view4 = map3.get(next);
                    ra.a aVar7 = (ra.a) a0Var.f4745a;
                    a0 a0Var2 = a0Var;
                    String str3 = map.get(next);
                    if (str3 != null) {
                        JSONObject jSONObjectA2 = aVar7.a(view4);
                        try {
                            jSONObjectA2.put("adSessionId", next);
                        } catch (JSONException e10) {
                            Log.e("OMIDLIB", "Error with setting ad session id", e10);
                        }
                        try {
                            jSONObjectA2.put("notVisibleReason", str3);
                        } catch (JSONException e11) {
                            Log.e("OMIDLIB", "Error with setting not visible reason", e11);
                        }
                        ta.a.c(jSONObjectA, jSONObjectA2);
                    } else {
                        hashSet3 = hashSet3;
                    }
                    ta.a.d(jSONObjectA);
                    HashSet<String> hashSet5 = hashSet4;
                    HashSet hashSet6 = new HashSet();
                    hashSet6.add(next);
                    h hVar = cVar.f34744b;
                    va.d dVar = new va.d(cVar, hashSet6, jSONObjectA, jNanoTime);
                    dVar.f35369a = hVar;
                    ((ArrayDeque) hVar.f34107b).add(dVar);
                    if (((va.b) hVar.f34108c) == null) {
                        hVar.a();
                    }
                    hashSet4 = hashSet5;
                    view3 = null;
                    it6 = it7;
                    hashSet3 = hashSet3;
                    a0Var = a0Var2;
                }
            }
            HashSet<String> hashSet7 = hashSet3;
            HashSet<String> hashSet8 = hashSet4;
            View view5 = view3;
            if (hashSet7.size() > 0) {
                JSONObject jSONObjectA3 = tVar.a(view5);
                tVar.getClass();
                ArrayList arrayList = new ArrayList();
                qa.c cVar3 = qa.c.f31611c;
                if (cVar3 != null) {
                    Collection collectionUnmodifiableCollection = DesugarCollections.unmodifiableCollection(cVar3.f31613b);
                    IdentityHashMap identityHashMap = new IdentityHashMap((collectionUnmodifiableCollection.size() * 2) + 3);
                    Iterator it8 = collectionUnmodifiableCollection.iterator();
                    while (it8.hasNext()) {
                        View view6 = (View) ((l) it8.next()).f29790d.get();
                        if (view6 != null && view6.isAttachedToWindow() && view6.isShown()) {
                            View view7 = view6;
                            while (true) {
                                if (view7 == null) {
                                    View rootView = view6.getRootView();
                                    if (rootView != null && !identityHashMap.containsKey(rootView)) {
                                        identityHashMap.put(rootView, rootView);
                                        float z10 = rootView.getZ();
                                        int size = arrayList.size();
                                        while (true) {
                                            if (size <= 0) {
                                                it = it8;
                                                break;
                                            }
                                            it = it8;
                                            if (((View) arrayList.get(size - 1)).getZ() <= z10) {
                                                break;
                                            }
                                            size--;
                                            it8 = it;
                                        }
                                        arrayList.add(size, rootView);
                                        it8 = it;
                                        break;
                                    }
                                    break;
                                }
                                if (view7.getAlpha() == 0.0f) {
                                    break;
                                }
                                Object parent2 = view7.getParent();
                                view7 = parent2 instanceof View ? (View) parent2 : null;
                            }
                        }
                    }
                }
                int i10 = 0;
                for (int size2 = arrayList.size(); i10 < size2; size2 = size2) {
                    Object obj = arrayList.get(i10);
                    i10++;
                    aVar6.a((View) obj, (ra.a) tVar.f29727a, jSONObjectA3, false);
                }
                aVar = aVar6;
                ta.a.d(jSONObjectA3);
                h hVar2 = cVar.f34744b;
                va.e eVar = new va.e(cVar, hashSet7, jSONObjectA3, jNanoTime);
                eVar.f35369a = hVar2;
                ((ArrayDeque) hVar2.f34107b).add(eVar);
                if (((va.b) hVar2.f34108c) == null) {
                    hVar2.a();
                }
            } else {
                aVar = aVar6;
                h hVar3 = cVar.f34744b;
                va.c cVar4 = new va.c(cVar);
                cVar4.f35369a = hVar3;
                ((ArrayDeque) hVar3.f34107b).add(cVar4);
                if (((va.b) hVar3.f34108c) == null) {
                    hVar3.a();
                }
            }
            map2.clear();
            bVar2.f34735b.clear();
            map3.clear();
            hashSet2.clear();
            hashSet7.clear();
            hashSet8.clear();
            map.clear();
            int i11 = 0;
            bVar2.f34742i = false;
            long jNanoTime2 = System.nanoTime() - aVar.f34733g;
            ArrayList arrayList2 = aVar.f34727a;
            if (arrayList2.size() > 0) {
                int size3 = arrayList2.size();
                while (i11 < size3) {
                    Object obj2 = arrayList2.get(i11);
                    i11++;
                    b bVar3 = (b) obj2;
                    TimeUnit.NANOSECONDS.toMillis(jNanoTime2);
                    bVar3.a();
                    if (bVar3 instanceof InterfaceC0372a) {
                        ((InterfaceC0372a) bVar3).b();
                    }
                }
            }
        }
    }

    public class d implements Runnable {
        @Override // java.lang.Runnable
        public final void run() {
            Handler handler = a.j;
            if (handler != null) {
                handler.post(a.f34725k);
                a.j.postDelayed(a.f34726l, 200L);
            }
        }
    }

    public a() {
        a0 a0Var = new a0();
        ra.a aVar = new ra.a();
        a0Var.f4745a = aVar;
        a0Var.f4746b = new t(aVar);
        this.f34730d = a0Var;
        this.f34732f = new ua.c(new h());
    }

    public static void b() {
        if (j == null) {
            Handler handler = new Handler(Looper.getMainLooper());
            j = handler;
            handler.post(f34725k);
            j.postDelayed(f34726l, 200L);
        }
    }

    public final void a(View view, ra.a aVar, JSONObject jSONObject, boolean z10) {
        String str;
        if (ta.d.a(view) == null) {
            ua.b bVar = this.f34731e;
            boolean zContains = bVar.f34737d.contains(view);
            ua.d dVar = ua.d.f34745a;
            ua.d dVar2 = ua.d.f34747c;
            ua.d dVar3 = zContains ? dVar : bVar.f34742i ? ua.d.f34746b : dVar2;
            if (dVar3 == dVar2) {
                return;
            }
            JSONObject jSONObjectA = aVar.a(view);
            ta.a.c(jSONObject, jSONObjectA);
            HashMap<View, String> map = bVar.f34734a;
            if (map.size() == 0) {
                str = null;
            } else {
                str = map.get(view);
                if (str != null) {
                    map.remove(view);
                }
            }
            boolean z11 = false;
            if (str != null) {
                try {
                    jSONObjectA.put("adSessionId", str);
                } catch (JSONException e10) {
                    Log.e("OMIDLIB", "Error with setting ad session id", e10);
                }
                WeakHashMap weakHashMap = bVar.f34741h;
                if (weakHashMap.containsKey(view)) {
                    weakHashMap.put(view, Boolean.TRUE);
                } else {
                    z11 = true;
                }
                try {
                    jSONObjectA.put("hasWindowFocus", Boolean.valueOf(z11));
                } catch (JSONException e11) {
                    Log.e("OMIDLIB", "Error with setting has window focus", e11);
                }
                bVar.f34742i = true;
            } else {
                HashMap<View, ua.b.a> map2 = bVar.f34735b;
                ua.b.a aVar2 = map2.get(view);
                if (aVar2 != null) {
                    map2.remove(view);
                }
                if (aVar2 != null) {
                    new JSONArray();
                    throw null;
                }
                z11 = dVar3 == dVar;
                aVar.getClass();
                if (view instanceof ViewGroup) {
                    ViewGroup viewGroup = (ViewGroup) view;
                    if (z11) {
                        HashMap map3 = new HashMap();
                        for (int i10 = 0; i10 < viewGroup.getChildCount(); i10++) {
                            View childAt = viewGroup.getChildAt(i10);
                            ArrayList arrayList = (ArrayList) map3.get(Float.valueOf(childAt.getZ()));
                            if (arrayList == null) {
                                arrayList = new ArrayList();
                                map3.put(Float.valueOf(childAt.getZ()), arrayList);
                            }
                            arrayList.add(childAt);
                        }
                        ArrayList arrayList2 = new ArrayList(map3.keySet());
                        Collections.sort(arrayList2);
                        int size = arrayList2.size();
                        int i11 = 0;
                        while (i11 < size) {
                            Object obj = arrayList2.get(i11);
                            i11++;
                            ArrayList arrayList3 = (ArrayList) map3.get((Float) obj);
                            int size2 = arrayList3.size();
                            int i12 = 0;
                            while (i12 < size2) {
                                Object obj2 = arrayList3.get(i12);
                                i12++;
                                a((View) obj2, aVar, jSONObjectA, z10);
                            }
                        }
                    } else {
                        for (int i13 = 0; i13 < viewGroup.getChildCount(); i13++) {
                            a(viewGroup.getChildAt(i13), aVar, jSONObjectA, z10);
                        }
                    }
                }
            }
            this.f34728b++;
        }
    }
}
