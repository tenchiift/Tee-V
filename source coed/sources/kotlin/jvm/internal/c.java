package kotlin.jvm.internal;

import java.io.Serializable;
import java.lang.annotation.Annotation;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public abstract class c implements vc.b, Serializable {
    public static final Object NO_RECEIVER = a.f27022a;
    private final boolean isTopLevel;
    private final String name;
    private final Class owner;
    protected final Object receiver;
    private transient vc.b reflected;
    private final String signature;

    public static class a implements Serializable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f27022a = new a();
    }

    public c() {
        this(NO_RECEIVER);
    }

    public c(Object obj) {
        this(obj, null, null, null, false);
    }

    public c(Object obj, Class cls, String str, String str2, boolean z10) {
        this.receiver = obj;
        this.owner = cls;
        this.name = str;
        this.signature = str2;
        this.isTopLevel = z10;
    }

    @Override // vc.b
    public Object call(Object... objArr) {
        return getReflected().call(objArr);
    }

    @Override // vc.b
    public Object callBy(Map map) {
        return getReflected().callBy(map);
    }

    public vc.b compute() {
        vc.b bVar = this.reflected;
        if (bVar != null) {
            return bVar;
        }
        vc.b bVarComputeReflected = computeReflected();
        this.reflected = bVarComputeReflected;
        return bVarComputeReflected;
    }

    public abstract vc.b computeReflected();

    @Override // vc.a
    public List<Annotation> getAnnotations() {
        return getReflected().getAnnotations();
    }

    public Object getBoundReceiver() {
        return this.receiver;
    }

    public String getName() {
        return this.name;
    }

    public vc.d getOwner() {
        Class cls = this.owner;
        if (cls == null) {
            return null;
        }
        if (!this.isTopLevel) {
            return b0.a(cls);
        }
        b0.f27021a.getClass();
        return new q(cls);
    }

    @Override // vc.b
    public List<Object> getParameters() {
        return getReflected().getParameters();
    }

    public vc.b getReflected() {
        vc.b bVarCompute = compute();
        if (bVarCompute != this) {
            return bVarCompute;
        }
        throw new oc.a("Kotlin reflection implementation is not found at runtime. Make sure you have kotlin-reflect.jar in the classpath");
    }

    @Override // vc.b
    public vc.k getReturnType() {
        getReflected().getReturnType();
        return null;
    }

    public String getSignature() {
        return this.signature;
    }

    @Override // vc.b
    public List<Object> getTypeParameters() {
        return getReflected().getTypeParameters();
    }

    @Override // vc.b
    public vc.l getVisibility() {
        return getReflected().getVisibility();
    }

    @Override // vc.b
    public boolean isAbstract() {
        return getReflected().isAbstract();
    }

    @Override // vc.b
    public boolean isFinal() {
        return getReflected().isFinal();
    }

    @Override // vc.b
    public boolean isOpen() {
        return getReflected().isOpen();
    }

    @Override // vc.b
    public boolean isSuspend() {
        return getReflected().isSuspend();
    }
}
