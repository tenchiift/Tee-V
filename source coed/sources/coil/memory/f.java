package coil.memory;

import android.graphics.Bitmap;
import dc.s;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class f implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final LinkedHashMap<MemoryCache.Key, ArrayList<a>> f5985a = new LinkedHashMap<>();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f5986b;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f5987a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final WeakReference<Bitmap> f5988b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Map<String, Object> f5989c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f5990d;

        public a(int i10, WeakReference<Bitmap> weakReference, Map<String, ? extends Object> map, int i11) {
            this.f5987a = i10;
            this.f5988b = weakReference;
            this.f5989c = map;
            this.f5990d = i11;
        }
    }

    @Override // coil.memory.h
    public final synchronized void a(int i10) {
        if (i10 >= 10 && i10 != 20) {
            e();
        }
    }

    @Override // coil.memory.h
    public final synchronized MemoryCache.b b(MemoryCache.Key key) {
        try {
            ArrayList<a> arrayList = this.f5985a.get(key);
            MemoryCache.b bVar = null;
            if (arrayList == null) {
                return null;
            }
            int size = arrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                a aVar = arrayList.get(i10);
                Bitmap bitmap = aVar.f5988b.get();
                MemoryCache.b bVar2 = bitmap != null ? new MemoryCache.b(bitmap, aVar.f5989c) : null;
                if (bVar2 != null) {
                    bVar = bVar2;
                    break;
                }
            }
            int i11 = this.f5986b;
            this.f5986b = i11 + 1;
            if (i11 >= 10) {
                e();
            }
            return bVar;
        } catch (Throwable th2) {
            throw th2;
        }
    }

    @Override // coil.memory.h
    public final synchronized void c() {
        this.f5986b = 0;
        this.f5985a.clear();
    }

    @Override // coil.memory.h
    public final synchronized void d(MemoryCache.Key key, Bitmap bitmap, Map<String, ? extends Object> map, int i10) {
        try {
            LinkedHashMap<MemoryCache.Key, ArrayList<a>> linkedHashMap = this.f5985a;
            ArrayList<a> arrayList = linkedHashMap.get(key);
            if (arrayList == null) {
                arrayList = new ArrayList<>();
                linkedHashMap.put(key, arrayList);
            }
            ArrayList<a> arrayList2 = arrayList;
            int iIdentityHashCode = System.identityHashCode(bitmap);
            a aVar = new a(iIdentityHashCode, new WeakReference(bitmap), map, i10);
            int size = arrayList2.size();
            int i11 = 0;
            while (true) {
                if (i11 >= size) {
                    arrayList2.add(aVar);
                    break;
                }
                a aVar2 = arrayList2.get(i11);
                if (i10 >= aVar2.f5990d) {
                    if (aVar2.f5987a != iIdentityHashCode || aVar2.f5988b.get() != bitmap) {
                        arrayList2.add(i11, aVar);
                        break;
                    } else {
                        arrayList2.set(i11, aVar);
                        break;
                    }
                }
                i11++;
            }
            int i12 = this.f5986b;
            this.f5986b = i12 + 1;
            if (i12 >= 10) {
                e();
            }
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public final void e() {
        WeakReference<Bitmap> weakReference;
        this.f5986b = 0;
        Iterator<ArrayList<a>> it = this.f5985a.values().iterator();
        while (it.hasNext()) {
            ArrayList<a> next = it.next();
            if (next.size() <= 1) {
                a aVar = (a) s.c0(next);
                if (((aVar == null || (weakReference = aVar.f5988b) == null) ? null : weakReference.get()) == null) {
                    it.remove();
                }
            } else {
                int size = next.size();
                int i10 = 0;
                for (int i11 = 0; i11 < size; i11++) {
                    int i12 = i11 - i10;
                    if (next.get(i12).f5988b.get() == null) {
                        next.remove(i12);
                        i10++;
                    }
                }
                if (next.isEmpty()) {
                    it.remove();
                }
            }
        }
    }
}
