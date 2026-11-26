package w6;

import android.text.TextUtils;
import cd.f;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f36147a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f36148b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f36149c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f36150d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f36151e;

    public b(int i10, int i11, int i12, int i13, int i14) {
        this.f36147a = i10;
        this.f36148b = i11;
        this.f36149c = i12;
        this.f36150d = i13;
        this.f36151e = i14;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:7:0x0032  */
    public static b a(String str) {
        d7.a.b(str.startsWith("Format:"));
        String[] strArrSplit = TextUtils.split(str.substring(7), ",");
        int i10 = -1;
        int i11 = -1;
        int i12 = -1;
        int i13 = -1;
        for (int i14 = 0; i14 < strArrSplit.length; i14++) {
            String strU = f.u(strArrSplit[i14].trim());
            strU.getClass();
            switch (strU) {
                case "end":
                    i11 = i14;
                    break;
                case "text":
                    i13 = i14;
                    break;
                case "start":
                    i10 = i14;
                    break;
                case "style":
                    i12 = i14;
                    break;
            }
        }
        if (i10 == -1 || i11 == -1 || i13 == -1) {
            return null;
        }
        return new b(i10, i11, i12, i13, strArrSplit.length);
    }
}
