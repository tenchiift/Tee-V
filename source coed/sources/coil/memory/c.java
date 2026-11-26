package coil.memory;

import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import androidx.appcompat.view.menu.r;
import com.huawei.hms.framework.common.NetworkUtil;
import d3.i;
import d3.k;
import dc.v;
import h3.l;
import h3.m;
import h3.o;
import h3.p;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import m3.j;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final y2.f f5976a;

    public c(y2.f fVar, o oVar) {
        this.f5976a = fVar;
    }

    public static p c(i.a aVar, h3.g gVar, MemoryCache.Key key, MemoryCache.b bVar) {
        BitmapDrawable bitmapDrawable = new BitmapDrawable(gVar.f23740a.getResources(), bVar.f5973a);
        Map<String, Object> map = bVar.f5974b;
        Object obj = map.get("coil#disk_cache_key");
        String str = obj instanceof String ? (String) obj : null;
        Object obj2 = map.get("coil#is_sampled");
        Boolean bool = obj2 instanceof Boolean ? (Boolean) obj2 : null;
        boolean zBooleanValue = bool != null ? bool.booleanValue() : false;
        Bitmap.Config[] configArr = j.f28036a;
        return new p(bitmapDrawable, gVar, z2.d.f37280a, key, str, zBooleanValue, (aVar instanceof k) && ((k) aVar).f21383g);
    }

    /* JADX WARN: Code duplicated, block: B:66:0x00f9 A[PHI: r17 r18
      0x00f9: PHI (r17v1 coil.memory.MemoryCache$b) = (r17v0 coil.memory.MemoryCache$b), (r17v0 coil.memory.MemoryCache$b), (r17v2 coil.memory.MemoryCache$b) binds: [B:64:0x00f6, B:59:0x00ea, B:52:0x00d7] A[DONT_GENERATE, DONT_INLINE]
      0x00f9: PHI (r18v1 coil.memory.MemoryCache$b) = (r18v0 coil.memory.MemoryCache$b), (r18v0 coil.memory.MemoryCache$b), (r18v2 coil.memory.MemoryCache$b) binds: [B:64:0x00f6, B:59:0x00ea, B:52:0x00d7] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:74:0x0107 A[PHI: r17 r18
      0x0107: PHI (r17v3 coil.memory.MemoryCache$b) = (r17v1 coil.memory.MemoryCache$b), (r17v1 coil.memory.MemoryCache$b), (r17v5 coil.memory.MemoryCache$b) binds: [B:73:0x0105, B:69:0x00fe, B:28:0x0062] A[DONT_GENERATE, DONT_INLINE]
      0x0107: PHI (r18v4 coil.memory.MemoryCache$b) = (r18v1 coil.memory.MemoryCache$b), (r18v1 coil.memory.MemoryCache$b), (r18v6 coil.memory.MemoryCache$b) binds: [B:73:0x0105, B:69:0x00fe, B:28:0x0062] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:77:0x010c A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:79:? A[RETURN, SYNTHETIC] */
    public final MemoryCache.b a(h3.g gVar, MemoryCache.Key key, i3.g gVar2, i3.f fVar) {
        MemoryCache.b bVar;
        boolean zEquals;
        if (r.b(gVar.A)) {
            MemoryCache memoryCacheD = this.f5976a.d();
            MemoryCache.b bVarB = memoryCacheD != null ? memoryCacheD.b(key) : null;
            if (bVarB != null) {
                Bitmap bitmap = bVarB.f5973a;
                Bitmap.Config config = bitmap.getConfig();
                if (config == null) {
                    config = Bitmap.Config.ARGB_8888;
                }
                if (o.b(gVar, config)) {
                    Object obj = bVarB.f5974b.get("coil#is_sampled");
                    Boolean bool = obj instanceof Boolean ? (Boolean) obj : null;
                    boolean zBooleanValue = bool != null ? bool.booleanValue() : false;
                    if (gVar2.equals(i3.g.f24197c)) {
                        bVarB = bVarB;
                        bVar = null;
                        if (zBooleanValue) {
                            zEquals = false;
                        } else {
                            zEquals = true;
                        }
                    } else {
                        String str = key.f5968b.get("coil#transformation_size");
                        if (str != null) {
                            zEquals = str.equals(gVar2.toString());
                        } else {
                            int width = bitmap.getWidth();
                            int height = bitmap.getHeight();
                            i3.a aVar = gVar2.f24198a;
                            int i10 = aVar instanceof i3.a.C0245a ? ((i3.a.C0245a) aVar).f24187a : NetworkUtil.UNAVAILABLE;
                            i3.a aVar2 = gVar2.f24199b;
                            int i11 = aVar2 instanceof i3.a.C0245a ? ((i3.a.C0245a) aVar2).f24187a : NetworkUtil.UNAVAILABLE;
                            double dG = a4.c.g(width, height, i10, i11, fVar);
                            boolean zA = m3.h.a(gVar);
                            if (zA) {
                                double d10 = dG > 1.0d ? 1.0d : dG;
                                bVarB = bVarB;
                                bVar = null;
                                if (Math.abs(((double) i10) - (((double) width) * d10)) > 1.0d && Math.abs(((double) i11) - (d10 * ((double) height))) > 1.0d) {
                                    if ((dG == 1.0d && !zA) || (dG > 1.0d && zBooleanValue)) {
                                        zEquals = false;
                                    }
                                }
                            } else {
                                bVarB = bVarB;
                                bVar = null;
                                if ((i10 != Integer.MIN_VALUE && i10 != Integer.MAX_VALUE && Math.abs(i10 - width) > 1) || (i11 != Integer.MIN_VALUE && i11 != Integer.MAX_VALUE && Math.abs(i11 - height) > 1)) {
                                    if (dG == 1.0d) {
                                        zEquals = false;
                                    } else {
                                        zEquals = false;
                                    }
                                }
                            }
                            zEquals = true;
                        }
                    }
                    if (zEquals) {
                        return bVarB;
                    }
                    return bVar;
                }
                zEquals = false;
                bVar = null;
                if (zEquals) {
                    return bVarB;
                }
                return bVar;
            }
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final MemoryCache.Key b(h3.g gVar, Object obj, l lVar, y2.c cVar) {
        String strA;
        Map linkedHashMap;
        List<k3.b> list = gVar.f23746g;
        List<cc.j<e3.b<? extends Object>, Class<? extends Object>>> list2 = this.f5976a.f37021i.f36997c;
        int size = list2.size();
        int i10 = 0;
        while (true) {
            if (i10 >= size) {
                strA = null;
                break;
            }
            cc.j<e3.b<? extends Object>, Class<? extends Object>> jVar = list2.get(i10);
            e3.b bVar = (e3.b) jVar.f5588a;
            if (((Class) jVar.f5589b).isAssignableFrom(obj.getClass()) && (strA = bVar.a(obj, lVar)) != null) {
                break;
            }
            i10++;
        }
        if (strA == null) {
            return null;
        }
        Map<String, m.b> map = gVar.f23759v.f23801a;
        boolean zIsEmpty = map.isEmpty();
        v vVar = v.f21756a;
        if (zIsEmpty) {
            linkedHashMap = vVar;
        } else {
            linkedHashMap = new LinkedHashMap();
            Iterator<Map.Entry<String, m.b>> it = map.entrySet().iterator();
            while (it.hasNext()) {
                it.next().getValue().getClass();
            }
        }
        if (list.isEmpty() && linkedHashMap.isEmpty()) {
            return new MemoryCache.Key(strA, vVar);
        }
        LinkedHashMap linkedHashMap2 = new LinkedHashMap(linkedHashMap);
        List<k3.b> list3 = list;
        if (!list3.isEmpty()) {
            int size2 = list3.size();
            for (int i11 = 0; i11 < size2; i11++) {
                linkedHashMap2.put(r.f(i11, "coil#transformation_"), list.get(i11).a());
            }
            linkedHashMap2.put("coil#transformation_size", lVar.f23789d.toString());
        }
        return new MemoryCache.Key(strA, linkedHashMap2);
    }
}
