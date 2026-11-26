package com.google.protobuf;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public interface r0 {
    void a(T t10, T t11);

    void b(T t10);

    boolean c(T t10);

    void d(MessageLite messageLite, Writer writer) throws IOException;

    int e(AbstractMessageLite abstractMessageLite);

    void f(Object obj, f fVar, ExtensionRegistryLite extensionRegistryLite) throws IOException;

    void g(T t10, byte[] bArr, int i10, int i11, c.b bVar) throws IOException;

    int h(GeneratedMessageLite generatedMessageLite);

    boolean i(GeneratedMessageLite generatedMessageLite, GeneratedMessageLite generatedMessageLite2);

    T newInstance();
}
