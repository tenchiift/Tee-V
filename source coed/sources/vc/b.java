package vc;

import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public interface b extends a {
    R call(Object... objArr);

    R callBy(Map<Object, ? extends Object> map);

    List<Object> getParameters();

    k getReturnType();

    List<Object> getTypeParameters();

    l getVisibility();

    boolean isAbstract();

    boolean isFinal();

    boolean isOpen();

    boolean isSuspend();
}
