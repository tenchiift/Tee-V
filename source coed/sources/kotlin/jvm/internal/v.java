package kotlin.jvm.internal;

/* JADX INFO: loaded from: classes3.dex */
public abstract class v extends c implements vc.h {
    private final boolean syntheticJavaProperty;

    public v() {
        this.syntheticJavaProperty = false;
    }

    public v(Object obj) {
        super(obj);
        this.syntheticJavaProperty = false;
    }

    public v(Object obj, Class cls, String str, String str2, int i10) {
        super(obj, cls, str, str2, (i10 & 1) == 1);
        this.syntheticJavaProperty = (i10 & 2) == 2;
    }

    @Override // kotlin.jvm.internal.c
    public vc.b compute() {
        return this.syntheticJavaProperty ? this : super.compute();
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof v) {
            v vVar = (v) obj;
            return getOwner().equals(vVar.getOwner()) && getName().equals(vVar.getName()) && getSignature().equals(vVar.getSignature()) && l.a(getBoundReceiver(), vVar.getBoundReceiver());
        }
        if (obj instanceof vc.h) {
            return obj.equals(compute());
        }
        return false;
    }

    @Override // kotlin.jvm.internal.c
    public vc.h getReflected() {
        if (this.syntheticJavaProperty) {
            throw new UnsupportedOperationException("Kotlin reflection is not yet supported for synthetic Java properties. Please follow/upvote https://youtrack.jetbrains.com/issue/KT-55980");
        }
        return (vc.h) super.getReflected();
    }

    public int hashCode() {
        return getSignature().hashCode() + ((getName().hashCode() + (getOwner().hashCode() * 31)) * 31);
    }

    @Override // vc.h
    public boolean isConst() {
        return getReflected().isConst();
    }

    @Override // vc.h
    public boolean isLateinit() {
        return getReflected().isLateinit();
    }

    public String toString() {
        vc.b bVarCompute = compute();
        if (bVarCompute != this) {
            return bVarCompute.toString();
        }
        return "property " + getName() + " (Kotlin reflection is not available)";
    }
}
