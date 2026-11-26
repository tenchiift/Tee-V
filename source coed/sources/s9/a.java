package s9;

import java.io.Serializable;
import java.util.AbstractList;
import java.util.Arrays;
import java.util.Collection;
import java.util.RandomAccess;
import p9.k;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: s9.a$a, reason: collision with other inner class name */
    public static class C0341a extends AbstractList<Integer> implements RandomAccess, Serializable {
    }

    public static int a(long j) {
        int i10 = (int) j;
        if (((long) i10) == j) {
            return i10;
        }
        throw new IllegalArgumentException(k.a("Out of range: %s", Long.valueOf(j)));
    }

    public static int[] b(Collection<? extends Number> collection) {
        if (collection instanceof C0341a) {
            return Arrays.copyOfRange((int[]) null, 0, 0);
        }
        Object[] array = collection.toArray();
        int length = array.length;
        int[] iArr = new int[length];
        for (int i10 = 0; i10 < length; i10++) {
            Object obj = array[i10];
            obj.getClass();
            iArr[i10] = ((Number) obj).intValue();
        }
        return iArr;
    }
}
