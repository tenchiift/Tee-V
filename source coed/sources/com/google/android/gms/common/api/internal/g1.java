package com.google.android.gms.common.api.internal;

import android.content.Intent;
import android.os.Bundle;
import android.os.Looper;
import androidx.fragment.app.FragmentActivity;
import j$.util.DesugarCollections;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import java.lang.ref.WeakReference;
import java.util.Iterator;
import java.util.Map;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class g1 extends androidx.fragment.app.c implements g {
    public static final WeakHashMap<FragmentActivity, WeakReference<g1>> Y = new WeakHashMap<>();
    public final Map<String, LifecycleCallback> V = DesugarCollections.synchronizedMap(new v.a());
    public int W = 0;
    public Bundle X;

    @Override // androidx.fragment.app.c
    public final void D() {
        this.E = true;
        this.W = 3;
        Iterator<LifecycleCallback> it = this.V.values().iterator();
        while (it.hasNext()) {
            it.next().onResume();
        }
    }

    @Override // androidx.fragment.app.c
    public final void E(Bundle bundle) {
        for (Map.Entry<String, LifecycleCallback> entry : this.V.entrySet()) {
            Bundle bundle2 = new Bundle();
            entry.getValue().onSaveInstanceState(bundle2);
            bundle.putBundle(entry.getKey(), bundle2);
        }
    }

    @Override // androidx.fragment.app.c
    public final void F() {
        this.E = true;
        this.W = 2;
        Iterator<LifecycleCallback> it = this.V.values().iterator();
        while (it.hasNext()) {
            it.next().onStart();
        }
    }

    @Override // androidx.fragment.app.c
    public final void G() {
        this.E = true;
        this.W = 4;
        Iterator<LifecycleCallback> it = this.V.values().iterator();
        while (it.hasNext()) {
            it.next().onStop();
        }
    }

    @Override // com.google.android.gms.common.api.internal.g
    public final void b(String str, LifecycleCallback lifecycleCallback) {
        Map<String, LifecycleCallback> map = this.V;
        if (map.containsKey(str)) {
            throw new IllegalArgumentException(androidx.appcompat.app.q.c(new StringBuilder(str.length() + 59), "LifecycleCallback with tag ", str, " already added to this fragment."));
        }
        map.put(str, lifecycleCallback);
        if (this.W > 0) {
            new g8.e(Looper.getMainLooper()).post(new androidx.appcompat.app.c(this, lifecycleCallback, str, 1));
        }
    }

    @Override // com.google.android.gms.common.api.internal.g
    public final LifecycleCallback c(Class cls, String str) {
        return (LifecycleCallback) cls.cast(this.V.get(str));
    }

    @Override // androidx.fragment.app.c
    public final void f(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        super.f(str, fileDescriptor, printWriter, strArr);
        Iterator<LifecycleCallback> it = this.V.values().iterator();
        while (it.hasNext()) {
            it.next().dump(str, fileDescriptor, printWriter, strArr);
        }
    }

    @Override // androidx.fragment.app.c
    public final void u(int i10, int i11, Intent intent) {
        super.u(i10, i11, intent);
        Iterator<LifecycleCallback> it = this.V.values().iterator();
        while (it.hasNext()) {
            it.next().onActivityResult(i10, i11, intent);
        }
    }

    @Override // androidx.fragment.app.c
    public final void w(Bundle bundle) {
        super.w(bundle);
        this.W = 1;
        this.X = bundle;
        for (Map.Entry<String, LifecycleCallback> entry : this.V.entrySet()) {
            entry.getValue().onCreate(bundle != null ? bundle.getBundle(entry.getKey()) : null);
        }
    }

    @Override // androidx.fragment.app.c
    public final void y() {
        this.E = true;
        this.W = 5;
        Iterator<LifecycleCallback> it = this.V.values().iterator();
        while (it.hasNext()) {
            it.next().onDestroy();
        }
    }
}
