package ld;

import java.io.PrintWriter;
import java.io.StringWriter;
import java.io.Writer;
import java.util.Collections;
import java.util.IdentityHashMap;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public final class q extends kotlin.jvm.internal.m implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Exception f27720a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(Exception exc) {
        super(0);
        this.f27720a = exc;
    }

    @Override // pc.a
    public final Object invoke() {
        Set setSingleton = Collections.singleton("net.mm2d.upnp.");
        Set setNewSetFromMap = Collections.newSetFromMap(new IdentityHashMap());
        Exception exc = this.f27720a;
        setNewSetFromMap.add(exc);
        StringWriter stringWriter = new StringWriter();
        PrintWriter printWriter = new PrintWriter((Writer) stringWriter, false);
        printWriter.println(exc);
        jd.a.f(printWriter, setSingleton, exc.getStackTrace());
        jd.a.e(printWriter, setSingleton, exc.getCause(), setNewSetFromMap);
        return "loadDevice: ".concat(stringWriter.toString());
    }
}
