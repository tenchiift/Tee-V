package j$.util;

/* JADX INFO: loaded from: classes2.dex */
public interface Set extends Collection {

    /* JADX INFO: renamed from: j$.util.Set$-CC, reason: invalid class name */
    public final /* synthetic */ class CC {
        public static Spliterator $default$spliterator(java.util.Set set) {
            return new r1(1, (java.util.Collection) Objects.requireNonNull(set));
        }
    }

    @Override // j$.util.Collection, java.util.List, j$.util.List
    Spliterator<E> spliterator();
}
