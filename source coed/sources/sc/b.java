package sc;

import java.util.Random;

/* JADX INFO: loaded from: classes3.dex */
public final class b extends sc.a {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a f32654c = new a();

    public static final class a extends ThreadLocal<Random> {
        @Override // java.lang.ThreadLocal
        public final Random initialValue() {
            return new Random();
        }
    }

    @Override // sc.a
    public final Random x() {
        return this.f32654c.get();
    }
}
