package vh;

import android.content.ContentResolver;
import android.content.Context;
import android.net.Uri;
import android.os.Build;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final class y {

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f36021a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f36022b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f36023c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final Uri f36024d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final ContentResolver f36025e;

        public /* synthetic */ a(String str, String str2, String str3) {
            this(str, str2, str3, null, null);
        }

        public a(String str, String str2, String str3, Uri uri, ContentResolver contentResolver) {
            this.f36021a = str;
            this.f36022b = str2;
            this.f36023c = str3;
            this.f36024d = uri;
            this.f36025e = contentResolver;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof a)) {
                return false;
            }
            a aVar = (a) obj;
            return kotlin.jvm.internal.l.a(this.f36021a, aVar.f36021a) && kotlin.jvm.internal.l.a(this.f36022b, aVar.f36022b) && kotlin.jvm.internal.l.a(this.f36023c, aVar.f36023c) && kotlin.jvm.internal.l.a(this.f36024d, aVar.f36024d) && kotlin.jvm.internal.l.a(this.f36025e, aVar.f36025e);
        }

        public final int hashCode() {
            int iA = a0.a.a(this.f36021a.hashCode() * 31, 31, this.f36022b);
            String str = this.f36023c;
            int iHashCode = (iA + (str == null ? 0 : str.hashCode())) * 31;
            Uri uri = this.f36024d;
            int iHashCode2 = (iHashCode + (uri == null ? 0 : uri.hashCode())) * 31;
            ContentResolver contentResolver = this.f36025e;
            return iHashCode2 + (contentResolver != null ? contentResolver.hashCode() : 0);
        }

        public final String toString() {
            StringBuilder sbF = a0.g.f("IconFile(name=", this.f36021a, ", nameWithoutExtension=", this.f36022b, ", path=");
            sbF.append(this.f36023c);
            sbF.append(", uri=");
            sbF.append(this.f36024d);
            sbF.append(", contentResolver=");
            sbF.append(this.f36025e);
            sbF.append(")");
            return sbF.toString();
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final b f36026a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final b f36027b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final b f36028c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final /* synthetic */ b[] f36029d;

        static {
            b bVar = new b("LEGACY_FILE", 0);
            f36026a = bVar;
            b bVar2 = new b("SAF_URI", 1);
            f36027b = bVar2;
            b bVar3 = new b("APP_SCOPED", 2);
            f36028c = bVar3;
            f36029d = new b[]{bVar, bVar2, bVar3};
        }

        public b() {
            throw null;
        }

        public static b valueOf(String str) {
            return (b) Enum.valueOf(b.class, str);
        }

        public static b[] values() {
            return (b[]) f36029d.clone();
        }
    }

    public static String a(Uri uri) {
        try {
            List<String> pathSegments = uri.getPathSegments();
            if (pathSegments.size() >= 2) {
                String str = (String) dc.s.j0(pathSegments);
                if (str == null) {
                    str = "";
                }
                if (xc.n.y(str, ":", false)) {
                    List listX = xc.n.X(str, new String[]{":"}, 0, 6);
                    if (listX.size() >= 2) {
                        return (String) listX.get(1);
                    }
                }
            }
            String lastPathSegment = uri.getLastPathSegment();
            return lastPathSegment == null ? uri.toString() : lastPathSegment;
        } catch (Exception unused) {
            return uri.toString();
        }
    }

    public static LinkedHashMap b(String str, studio.scillarium.ottnavigator.b bVar) {
        List listE = e(bVar, str);
        int iC = dc.a0.c(dc.m.O(listE));
        if (iC < 16) {
            iC = 16;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
        for (Object obj : listE) {
            linkedHashMap.put(xc.n.l0(((a) obj).f36022b.toLowerCase(Locale.ROOT)).toString(), obj);
        }
        return linkedHashMap;
    }

    public static b c(String str) {
        if (str != null && str.length() != 0 && !str.equals("app-scoped")) {
            if (xc.l.w(str, "content://", false)) {
                return b.f36027b;
            }
            if (xc.l.w(str, "/", false) && (Build.VERSION.SDK_INT < 29 || new File(str).exists())) {
                return b.f36026a;
            }
        }
        return b.f36028c;
    }

    public static File d(Context context, Uri uri, String str) {
        try {
            File file = new File(context.getExternalFilesDir(null), "ChannelIcons");
            if (!file.exists()) {
                file.mkdirs();
            }
            File file2 = new File(file, str);
            InputStream inputStreamOpenInputStream = context.getContentResolver().openInputStream(uri);
            if (inputStreamOpenInputStream == null) {
                return file2;
            }
            try {
                FileOutputStream fileOutputStream = new FileOutputStream(file2);
                try {
                    androidx.lifecycle.s.g(inputStreamOpenInputStream, fileOutputStream);
                    fileOutputStream.close();
                    inputStreamOpenInputStream.close();
                    return file2;
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        jd.a.c(fileOutputStream, th2);
                        throw th3;
                    }
                }
            } catch (Throwable th4) {
                try {
                    throw th4;
                } catch (Throwable th5) {
                    jd.a.c(inputStreamOpenInputStream, th4);
                    throw th5;
                }
            }
        } catch (Exception unused) {
            return null;
        }
    }

    public static List e(Context context, String str) {
        File[] fileArrListFiles;
        if (str == null || str.length() == 0) {
            return f(context);
        }
        int iOrdinal = c(str).ordinal();
        int i10 = 0;
        dc.u uVar = dc.u.f21755a;
        if (iOrdinal == 0) {
            try {
                File file = new File(str);
                if (!file.exists() || !file.isDirectory() || (fileArrListFiles = file.listFiles()) == null) {
                    return uVar;
                }
                ArrayList arrayList = new ArrayList();
                for (File file2 : fileArrListFiles) {
                    if (file2.isFile()) {
                        if (vg.z.f35771c.contains("." + nc.d.x(file2))) {
                            arrayList.add(file2);
                        }
                    }
                }
                ArrayList arrayList2 = new ArrayList(dc.m.O(arrayList));
                int size = arrayList.size();
                while (i10 < size) {
                    Object obj = arrayList.get(i10);
                    i10++;
                    File file3 = (File) obj;
                    arrayList2.add(new a(file3.getName(), xc.n.k0(file3.getName(), "."), file3.getAbsolutePath()));
                }
                return arrayList2;
            } catch (Exception e10) {
                ag.g0.b(e10, null);
                return uVar;
            }
        }
        if (iOrdinal != 1) {
            if (iOrdinal == 2) {
                return f(context);
            }
            throw new cc.h();
        }
        try {
            c1.c cVarA = c1.a.a(context, Uri.parse(str));
            if (cVarA.e() && "vnd.android.document/directory".equals(c1.b.b(cVarA.f4703a, cVarA.f4704b, "mime_type"))) {
                c1.a[] aVarArrF = cVarA.f();
                ArrayList arrayList3 = new ArrayList();
                for (c1.a aVar : aVarArrF) {
                    if (aVar.d()) {
                        String strB = aVar.b();
                        if (strB == null ? false : vg.z.f35771c.contains("." + xc.n.e0('.', strB, ""))) {
                            arrayList3.add(aVar);
                        }
                    }
                }
                ArrayList arrayList4 = new ArrayList();
                int size2 = arrayList3.size();
                while (i10 < size2) {
                    Object obj2 = arrayList3.get(i10);
                    i10++;
                    c1.a aVar2 = (c1.a) obj2;
                    String strB2 = aVar2.b();
                    a aVar3 = strB2 == null ? null : new a(strB2, xc.n.j0('.', strB2, strB2), null, aVar2.c(), context.getContentResolver());
                    if (aVar3 != null) {
                        arrayList4.add(aVar3);
                    }
                }
                return arrayList4;
            }
            return uVar;
        } catch (Exception e11) {
            ag.g0.b(e11, null);
            return uVar;
        }
    }

    public static List f(Context context) {
        dc.u uVar = dc.u.f21755a;
        try {
            File file = new File(context.getExternalFilesDir(null), "ChannelIcons");
            if (!file.exists()) {
                file.mkdirs();
            }
            File[] fileArrListFiles = file.listFiles();
            if (fileArrListFiles == null) {
                return uVar;
            }
            ArrayList arrayList = new ArrayList();
            int i10 = 0;
            for (File file2 : fileArrListFiles) {
                if (file2.isFile()) {
                    if (vg.z.f35771c.contains("." + nc.d.x(file2))) {
                        arrayList.add(file2);
                    }
                }
            }
            ArrayList arrayList2 = new ArrayList(dc.m.O(arrayList));
            int size = arrayList.size();
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                File file3 = (File) obj;
                arrayList2.add(new a(file3.getName(), xc.n.k0(file3.getName(), "."), file3.getAbsolutePath()));
            }
            return arrayList2;
        } catch (Exception e10) {
            ag.g0.b(e10, null);
            return uVar;
        }
    }
}
