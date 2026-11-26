package cg;

import java.io.IOException;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class v extends r {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList f5910b;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f5911a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final byte f5912b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final long f5913c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f5914d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f5915e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final fg.c f5916f;

        public a(String str, byte b10, long j, int i10, int i11, fg.c cVar) {
            this.f5911a = str;
            this.f5912b = b10;
            this.f5913c = j;
            this.f5914d = i10;
            this.f5915e = i11;
            this.f5916f = cVar;
        }
    }

    public v(ArrayList arrayList) {
        super(r.a.f5901e);
        this.f5910b = arrayList;
    }

    @Override // cg.r
    public final void a(oe.a aVar) throws IOException {
        aVar.k((byte) 1);
        aVar.k((byte) 6);
        ArrayList arrayList = this.f5910b;
        aVar.h(arrayList.size());
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            a aVar2 = (a) obj;
            aVar.u(aVar2.f5911a);
            aVar.k(aVar2.f5912b);
            aVar.m((int) (aVar2.f5913c / 1000));
            aVar.s((short) Math.max(0, (int) ((short) aVar2.f5914d)));
            aVar.m(aVar2.f5915e);
            fg.d.b(aVar, aVar2.f5916f, new StringBuilder());
        }
    }
}
