package le;

import j$.util.DesugarCollections;
import java.io.DataOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class y extends h {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final byte[] f27896c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public transient String f27897d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public transient List<String> f27898e;

    public y(byte[] bArr) {
        this.f27896c = bArr;
    }

    @Override // le.h
    public final void a(DataOutputStream dataOutputStream) throws IOException {
        dataOutputStream.write(this.f27896c);
    }

    public final String c() {
        if (this.f27897d == null) {
            StringBuilder sb2 = new StringBuilder();
            if (this.f27898e == null) {
                ArrayList arrayList = new ArrayList();
                int i10 = 0;
                int i11 = 0;
                while (true) {
                    byte[] bArr = this.f27896c;
                    if (i11 >= bArr.length) {
                        break;
                    }
                    int i12 = bArr[i11] & 255;
                    int i13 = i11 + 1;
                    int i14 = i12 + i13;
                    arrayList.add(Arrays.copyOfRange(bArr, i13, i14));
                    i11 = i14;
                }
                ArrayList arrayList2 = new ArrayList(arrayList.size());
                int size = arrayList.size();
                while (i10 < size) {
                    Object obj = arrayList.get(i10);
                    i10++;
                    arrayList2.add(new String((byte[]) obj, StandardCharsets.UTF_8));
                }
                this.f27898e = DesugarCollections.unmodifiableList(arrayList2);
            }
            Iterator<String> it = this.f27898e.iterator();
            while (it.hasNext()) {
                sb2.append(it.next());
                if (it.hasNext()) {
                    sb2.append(" / ");
                }
            }
            this.f27897d = sb2.toString();
        }
        return this.f27897d;
    }

    public final String toString() {
        return a0.a.b("\"", c(), "\"");
    }
}
