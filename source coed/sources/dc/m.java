package dc;

import java.util.Collection;

/* JADX INFO: loaded from: classes3.dex */
public class m extends l {
    public static int O(Iterable iterable) {
        if (iterable instanceof Collection) {
            return ((Collection) iterable).size();
        }
        return 10;
    }
}
