package vh;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import oh.v3;
import okhttp3.Headers;
import sh.x1;

/* JADX INFO: loaded from: classes4.dex */
public final class a0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static volatile boolean f35777a;

    public static void a() {
        File fileD = d();
        if (fileD.exists()) {
            File[] fileArrListFiles = fileD.listFiles();
            if (fileArrListFiles != null) {
                for (File file : fileArrListFiles) {
                    file.delete();
                }
            }
            fileD.delete();
        }
    }

    public static void b(String str, pc.l lVar) {
        Map map;
        try {
            f35777a = true;
            cg.l lVar2 = cg.l.f5886x;
            lVar2.getClass();
            cg.w wVarB = cg.k.b(lVar2, null);
            if (wVarB == null || (map = wVarB.f5919c) == null) {
                map = dc.v.f21756a;
            }
            String str2 = (String) map.get("url");
            String str3 = (String) map.get("lm");
            if (str2 != null && !str2.equals(str)) {
                a();
            }
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            if (kotlin.jvm.internal.l.a(str2, str) && str3 != null && !xc.n.J(str3)) {
                linkedHashMap.put("If-Modified-Since", str3);
            }
            bg.f fVar = bg.f.f4679a;
            if (linkedHashMap.isEmpty()) {
                linkedHashMap = null;
            }
            bg.f.a aVarF = bg.f.f(str, linkedHashMap, new v3(5));
            Headers headers = aVarF.f4690b;
            String str4 = headers != null ? headers.get("Last-Modified") : null;
            if (aVarF.f4689a == 304 && !f()) {
                Headers headers2 = bg.f.f(str, null, new x1(1)).f4690b;
                str4 = headers2 != null ? headers2.get("Last-Modified") : null;
            }
            LinkedHashMap linkedHashMapH = dc.b0.h(new cc.j("url", str));
            if (str4 != null && !xc.n.J(str4)) {
                linkedHashMapH.put("lm", str4);
            }
            lVar2.a(new cg.w((fg.c) null, linkedHashMapH, (cg.r) null, 11));
            lVar.invoke(Boolean.valueOf(f()));
        } catch (Exception e10) {
            ag.g0.b(e10, null);
            lVar.invoke(Boolean.FALSE);
        }
    }

    public static void c(InputStream inputStream) {
        File fileD = d();
        fileD.mkdirs();
        a();
        fileD.mkdirs();
        byte[] bArr = new byte[8192];
        ZipInputStream zipInputStream = new ZipInputStream(inputStream);
        int i10 = 0;
        while (true) {
            try {
                ZipEntry nextEntry = zipInputStream.getNextEntry();
                if (nextEntry == null) {
                    break;
                }
                if (!nextEntry.isDirectory()) {
                    if (i10 >= 10000) {
                        break;
                    }
                    String name = new File(nextEntry.getName()).getName();
                    if (xc.n.J(name)) {
                        continue;
                    } else {
                        if (vg.z.f35771c.contains("." + xc.n.e0('.', name, "").toLowerCase(Locale.ROOT))) {
                            FileOutputStream fileOutputStream = new FileOutputStream(new File(fileD, name));
                            while (true) {
                                try {
                                    int i11 = zipInputStream.read(bArr);
                                    if (i11 == -1) {
                                        break;
                                    } else {
                                        fileOutputStream.write(bArr, 0, i11);
                                    }
                                } catch (Throwable th2) {
                                    try {
                                        throw th2;
                                    } catch (Throwable th3) {
                                        jd.a.c(fileOutputStream, th2);
                                        throw th3;
                                    }
                                }
                            }
                            cc.r rVar = cc.r.f5602a;
                            fileOutputStream.close();
                            i10++;
                        } else {
                            continue;
                        }
                    }
                }
            } catch (Throwable th4) {
                try {
                    throw th4;
                } catch (Throwable th5) {
                    jd.a.c(zipInputStream, th4);
                    throw th5;
                }
            }
        }
        cc.r rVar2 = cc.r.f5602a;
        zipInputStream.close();
    }

    public static File d() {
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        return new File(studio.scillarium.ottnavigator.b.a.a().getCacheDir(), "logopack");
    }

    public static Map e() {
        File fileD = d();
        boolean zExists = fileD.exists();
        dc.v vVar = dc.v.f21756a;
        if (zExists && fileD.isDirectory()) {
            try {
                File[] fileArrListFiles = fileD.listFiles();
                if (fileArrListFiles != null) {
                    ArrayList arrayList = new ArrayList();
                    int i10 = 0;
                    for (File file : fileArrListFiles) {
                        if (file.isFile()) {
                            if (vg.z.f35771c.contains("." + nc.d.x(file).toLowerCase(Locale.ROOT))) {
                                arrayList.add(file);
                            }
                        }
                    }
                    int iC = dc.a0.c(dc.m.O(arrayList));
                    if (iC < 16) {
                        iC = 16;
                    }
                    LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
                    int size = arrayList.size();
                    while (i10 < size) {
                        Object obj = arrayList.get(i10);
                        i10++;
                        File file2 = (File) obj;
                        linkedHashMap.put(xc.n.l0(xc.n.k0(file2.getName(), ".").toLowerCase(Locale.ROOT)).toString(), new y.a(file2.getName(), xc.n.k0(file2.getName(), "."), file2.getAbsolutePath()));
                    }
                    return linkedHashMap;
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
        return vVar;
    }

    public static boolean f() {
        File[] fileArrListFiles;
        File fileD = d();
        if (fileD.exists() && (fileArrListFiles = fileD.listFiles()) != null) {
            for (File file : fileArrListFiles) {
                if (file.isFile()) {
                    return true;
                }
            }
        }
        return false;
    }
}
