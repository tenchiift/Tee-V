package q9;

import com.huawei.hms.framework.common.NetworkUtil;
import java.util.ArrayList;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public final class z {
    @SafeVarargs
    public static <E> ArrayList<E> a(E... eArr) {
        int i10;
        int length = eArr.length;
        a4.b.g(length, "arraySize");
        long j = ((long) length) + 5 + ((long) (length / 10));
        if (j > 2147483647L) {
            i10 = NetworkUtil.UNAVAILABLE;
        } else {
            i10 = j < -2147483648L ? Integer.MIN_VALUE : (int) j;
        }
        ArrayList<E> arrayList = new ArrayList<>(i10);
        Collections.addAll(arrayList, eArr);
        return arrayList;
    }
}
