package yg;

import cc.n;
import java.util.HashMap;
import java.util.Iterator;
import kg.f3;
import kg.v0;
import org.videolan.libvlc.MediaDiscoverer;
import vh.p;

/* JADX WARN: Enum visitor error
jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r4v5 yg.c[], still in use, count: 1, list:
  (r4v5 yg.c[]) from 0x004f: CONSTRUCTOR (r4v5 yg.c[]) A[MD:(java.lang.Enum[]):void (m), WRAPPED] call: jc.a.<init>(java.lang.Enum[]):void type: CONSTRUCTOR
	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:164)
	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:129)
	at jadx.core.utils.InsnRemover.lambda$unbindInsns$1(InsnRemover.java:101)
	at java.base/java.util.ArrayList.forEach(ArrayList.java:1596)
	at jadx.core.utils.InsnRemover.unbindInsns(InsnRemover.java:100)
	at jadx.core.utils.InsnRemover.removeAllAndUnbind(InsnRemover.java:257)
	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:187)
	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
 */
/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX INFO: loaded from: classes4.dex */
public final class c {
    Phone(0, 283, true),
    Tablet(1, 1269, true),
    Tv(2, MediaDiscoverer.Event.Ended, false),
    Chromebook(3, 801, false);


    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final a f37210d = new a();
    public static final /* synthetic */ jc.a j;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f37216a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f37217b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f37218c;

    public static final class a {
        public static c a() {
            Object next;
            String strC = f3.f26618j0.c();
            if (strC != null && strC.length() != 0) {
                Iterator<E> it = c.j.iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!((c) next).f37216a.equals(strC));
                c cVar = (c) next;
                if (cVar != null) {
                    return cVar;
                }
            }
            HashMap<String, String> map = studio.scillarium.ottnavigator.a.f33449b;
            if (!v0.a.f26952p) {
                return c.Phone;
            }
            if (!v0.a.f26951o) {
                return c.Tv;
            }
            n nVar = p.f35950a;
            if (p.i()) {
                return c.Phone;
            }
            if (((Boolean) p.j.getValue()).booleanValue()) {
                return c.Chromebook;
            }
            if (!p.k() && p.j()) {
                return c.Tablet;
            }
            return c.Tv;
        }
    }

    static {
        j = new jc.a(new c[]{r0, r1, r2, r3});
    }

    public c(int i10, int i11, boolean z10) {
        super(str, i10);
        this.f37216a = str;
        this.f37217b = z10;
        this.f37218c = i11;
    }

    public static c valueOf(String str) {
        return (c) Enum.valueOf(c.class, str);
    }

    public static c[] values() {
        return (c[]) f37215i.clone();
    }
}
