package com.unity3d.ads.core.data.model;

import com.google.protobuf.ByteString;
import gc.f;
import kotlin.jvm.internal.g;
import pc.p;

/* JADX INFO: loaded from: classes3.dex */
public final class CoroutineOpportunity implements f.b {
    public static final Key Key = new Key(null);
    private final ByteString value;

    public static final class Key implements f.c<CoroutineOpportunity> {
        private Key() {
        }

        public /* synthetic */ Key(g gVar) {
            this();
        }
    }

    public CoroutineOpportunity(ByteString byteString) {
        this.value = byteString;
    }

    @Override // gc.f
    public <R> R fold(R r10, p<? super R, ? super f.b, ? extends R> pVar) {
        return (R) pVar.invoke(r10, this);
    }

    @Override // gc.f
    public <E extends f.b> E get(f.c<E> cVar) {
        return (E) f.b.a.a(this, cVar);
    }

    @Override // gc.f.b
    public f.c<?> getKey() {
        return Key;
    }

    public final ByteString getValue() {
        return this.value;
    }

    @Override // gc.f
    public f minusKey(f.c<?> cVar) {
        return f.b.a.b(this, cVar);
    }

    @Override // gc.f
    public f plus(f fVar) {
        return f.a.a(this, fVar);
    }
}
