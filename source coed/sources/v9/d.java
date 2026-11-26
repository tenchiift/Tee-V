package v9;

import j$.util.DesugarTimeZone;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Locale;
import u9.f;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final a f35354e = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashMap f35355a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashMap f35356b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final v9.a f35357c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f35358d;

    public static final class a implements f<Date> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final SimpleDateFormat f35359a;

        static {
            SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", Locale.US);
            f35359a = simpleDateFormat;
            simpleDateFormat.setTimeZone(DesugarTimeZone.getTimeZone("UTC"));
        }

        @Override // u9.a
        public final void a(Object obj, e eVar) throws IOException {
            eVar.a(f35359a.format((Date) obj));
        }
    }

    public d() {
        HashMap map = new HashMap();
        this.f35355a = map;
        HashMap map2 = new HashMap();
        this.f35356b = map2;
        this.f35357c = v9.a.f35351a;
        this.f35358d = false;
        map2.put(String.class, b.f35352a);
        map.remove(String.class);
        map2.put(Boolean.class, c.f35353a);
        map.remove(Boolean.class);
        map2.put(Date.class, f35354e);
        map.remove(Date.class);
    }

    public final d a(Class cls, u9.d dVar) {
        this.f35355a.put(cls, dVar);
        this.f35356b.remove(cls);
        return this;
    }
}
