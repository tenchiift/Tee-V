package ah;

import android.util.JsonWriter;
import java.io.IOException;

/* JADX INFO: loaded from: classes4.dex */
public final class r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public String f987a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f988b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Boolean f989c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Integer f990d = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Integer f991e = null;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Integer f992f = null;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public String f993g = null;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Boolean f994h = null;

    public r(String str) {
        this.f987a = str;
    }

    public final boolean a() {
        return this.f988b == null && !kotlin.jvm.internal.l.a(this.f989c, Boolean.TRUE) && this.f990d == null && this.f991e == null && this.f992f == null && this.f993g == null && this.f994h == null;
    }

    public final String b(vh.i1 i1Var) throws IOException {
        StringBuilder sb2 = i1Var.f35891a;
        sb2.setLength(0);
        JsonWriter jsonWriter = new JsonWriter(i1Var);
        try {
            jsonWriter.beginObject();
            jsonWriter.name("id").value(this.f987a);
            String str = this.f988b;
            if (str != null) {
                jsonWriter.name("type").value(str);
            }
            if (kotlin.jvm.internal.l.a(this.f989c, Boolean.TRUE)) {
                jsonWriter.name("hide").value(true);
            }
            Integer num = this.f990d;
            if (num != null) {
                jsonWriter.name("cnt").value(Integer.valueOf(num.intValue()));
            }
            Integer num2 = this.f991e;
            if (num2 != null) {
                jsonWriter.name("order").value(Integer.valueOf(num2.intValue()));
            }
            Integer num3 = this.f992f;
            if (num3 != null) {
                jsonWriter.name("sort").value(Integer.valueOf(num3.intValue()));
            }
            String str2 = this.f993g;
            if (str2 != null) {
                jsonWriter.name("folder").value(str2);
            }
            Boolean bool = this.f994h;
            if (bool != null) {
                jsonWriter.name("restricted").value(bool.booleanValue());
            }
            jsonWriter.endObject();
            jsonWriter.close();
            return sb2.toString();
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(jsonWriter, th2);
                throw th3;
            }
        }
    }

    public final boolean equals(Object obj) {
        String str = this.f987a;
        r rVar = obj instanceof r ? (r) obj : null;
        return kotlin.jvm.internal.l.a(str, rVar != null ? rVar.f987a : null);
    }

    public final int hashCode() {
        return this.f987a.hashCode();
    }

    public final String toString() {
        return b(new vh.i1());
    }
}
