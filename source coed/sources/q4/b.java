package q4;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.framework.common.NetworkUtil;
import e4.u;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f31157a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f31158b;

    public b(Context context, int i10) {
        this.f31157a = context;
        this.f31158b = i10;
    }

    public static boolean b(s sVar, String str) {
        String str2 = sVar.f31292b.f22110i;
        if (!TextUtils.isEmpty(str2)) {
            for (String str3 : str2.split("(\\s*,\\s*)|(\\s*$)")) {
                if (str3.startsWith(str)) {
                    return true;
                }
            }
        }
        return false;
    }

    public final void a(f fVar, q qVar) throws IOException {
        int i10 = 0;
        int i11 = this.f31158b;
        if (i11 == 1 || i11 == 2) {
            List<s> list = i11 == 1 ? fVar.f31204d : fVar.f31205e;
            if (list == null || list.isEmpty()) {
                return;
            }
            while (i10 < list.size()) {
                ((d) qVar).f31168i.add(new d.b(list.get(i10)));
                i10++;
            }
            return;
        }
        ArrayList arrayList = new ArrayList();
        List<s> list2 = fVar.f31203c;
        for (int i12 : u.a(this.f31157a, list2, false)) {
            arrayList.add(list2.get(i12));
        }
        ArrayList arrayList2 = new ArrayList();
        ArrayList arrayList3 = new ArrayList();
        for (int i13 = 0; i13 < arrayList.size(); i13++) {
            s sVar = (s) arrayList.get(i13);
            if (sVar.f31292b.f22106e > 0 || b(sVar, "avc")) {
                arrayList2.add(sVar);
            } else if (b(sVar, "mp4a")) {
                arrayList3.add(sVar);
            }
        }
        if (!arrayList2.isEmpty()) {
            arrayList = arrayList2;
        } else if (arrayList3.size() < arrayList.size()) {
            arrayList.removeAll(arrayList3);
        }
        if (arrayList.size() > 1) {
            int size = arrayList.size();
            s[] sVarArr = new s[size];
            arrayList.toArray(sVarArr);
            d dVar = (d) qVar;
            Arrays.sort(sVarArr, new c());
            int i14 = NetworkUtil.UNAVAILABLE;
            int i15 = 0;
            for (int i16 = 0; i16 < size; i16++) {
                int iIndexOf = list2.indexOf(sVarArr[i16]);
                if (iIndexOf < i14) {
                    i15 = i16;
                    i14 = iIndexOf;
                }
            }
            int iMax = -1;
            int iMax2 = -1;
            for (int i17 = 0; i17 < size; i17++) {
                e4.o oVar = sVarArr[i17].f31292b;
                iMax = Math.max(oVar.f22105d, iMax);
                iMax2 = Math.max(oVar.f22106e, iMax2);
            }
            if (iMax <= 0) {
                iMax = 1920;
            }
            if (iMax2 <= 0) {
                iMax2 = 1080;
            }
            dVar.f31168i.add(new d.b(sVarArr, i15, iMax, iMax2));
        }
        while (i10 < arrayList.size()) {
            ((d) qVar).f31168i.add(new d.b((s) arrayList.get(i10)));
            i10++;
        }
    }
}
