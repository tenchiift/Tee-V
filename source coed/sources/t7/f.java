package t7;

import com.huawei.hms.framework.common.ContainerUtils;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ArrayList f34340a = new ArrayList();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Object f34341b;

        public final void a(Object obj, String str) {
            String strValueOf = String.valueOf(obj);
            StringBuilder sb2 = new StringBuilder(str.length() + 1 + strValueOf.length());
            sb2.append(str);
            sb2.append(ContainerUtils.KEY_VALUE_DELIMITER);
            sb2.append(strValueOf);
            this.f34340a.add(sb2.toString());
        }

        public final String toString() {
            StringBuilder sb2 = new StringBuilder(100);
            sb2.append(this.f34341b.getClass().getSimpleName());
            sb2.append('{');
            ArrayList arrayList = this.f34340a;
            int size = arrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                sb2.append((String) arrayList.get(i10));
                if (i10 < size - 1) {
                    sb2.append(", ");
                }
            }
            sb2.append('}');
            return sb2.toString();
        }
    }

    public static boolean a(Object obj, Object obj2) {
        if (obj != obj2) {
            return obj != null && obj.equals(obj2);
        }
        return true;
    }
}
