package t4;

import android.content.Context;
import b5.r;
import com.google.android.exoplayer.MediaFormat;
import e4.o;
import e4.u;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f34116a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Context f34117b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f34118c;

    public a(Context context, boolean z10, int i10) {
        this.f34117b = context;
        this.f34116a = i10;
        this.f34118c = z10;
    }

    public final void a(c cVar, b bVar) throws IOException {
        int[] iArrA;
        ArrayList<b.a> arrayList = bVar.j;
        boolean z10 = false;
        int i10 = 0;
        while (true) {
            c.b[] bVarArr = cVar.f34144c;
            c.b[] bVarArr2 = cVar.f34144c;
            if (i10 >= bVarArr.length) {
                return;
            }
            c.b bVar2 = bVarArr[i10];
            c.C0359c[] c0359cArr = bVar2.f34150c;
            int i11 = bVar2.f34148a;
            int i12 = this.f34116a;
            if (i11 == i12) {
                if (i12 == 1) {
                    if (this.f34118c) {
                        iArrA = u.a(this.f34117b, Arrays.asList(c0359cArr), z10);
                    } else {
                        int length = c0359cArr.length;
                        int i13 = r.f4539a;
                        int[] iArr = new int[length];
                        for (int i14 = 0; i14 < length; i14++) {
                            iArr[i14] = i14;
                        }
                        iArrA = iArr;
                    }
                    if (iArrA.length > 1 && bVar.f34126h != null) {
                        c.b bVar3 = bVarArr2[i10];
                        int length2 = iArrA.length;
                        o[] oVarArr = new o[length2];
                        MediaFormat mediaFormat = null;
                        int iMax = -1;
                        int iMax2 = -1;
                        for (int i15 = 0; i15 < length2; i15++) {
                            int i16 = iArrA[i15];
                            oVarArr[i15] = bVar3.f34150c[i16].f34157a;
                            MediaFormat mediaFormatG = bVar.g(cVar, i10, i16);
                            int i17 = mediaFormatG.f9393i;
                            if (mediaFormat == null || i17 > iMax2) {
                                mediaFormat = mediaFormatG;
                            }
                            iMax = Math.max(iMax, mediaFormatG.f9392h);
                            iMax2 = Math.max(iMax2, i17);
                        }
                        Arrays.sort(oVarArr, new o.a());
                        arrayList.add(new b.a(mediaFormat.a(), i10, oVarArr, iMax, iMax2));
                    }
                    for (int i18 : iArrA) {
                        arrayList.add(new b.a(bVar.g(cVar, i10, i18), i10, bVarArr2[i10].f34150c[i18].f34157a));
                    }
                } else {
                    for (int i19 = 0; i19 < c0359cArr.length; i19++) {
                        arrayList.add(new b.a(bVar.g(cVar, i10, i19), i10, bVarArr2[i10].f34150c[i19].f34157a));
                    }
                }
            }
            i10++;
            z10 = false;
        }
    }
}
