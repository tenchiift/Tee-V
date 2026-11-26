package com.google.protobuf;

import java.io.IOException;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class f0 implements r0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final MessageLite f12508a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final v0<?, ?> f12509b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f12510c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final j<?> f12511d;

    public f0(v0<?, ?> v0Var, j<?> jVar, MessageLite messageLite) {
        this.f12509b = v0Var;
        this.f12510c = jVar.e(messageLite);
        this.f12511d = jVar;
        this.f12508a = messageLite;
    }

    @Override // com.google.protobuf.r0
    public final void a(T t10, T t11) {
        Class<?> cls = s0.f12560a;
        v0<?, ?> v0Var = this.f12509b;
        v0Var.o(t10, v0Var.k(v0Var.g(t10), v0Var.g(t11)));
        if (this.f12510c) {
            j<?> jVar = this.f12511d;
            FieldSet fieldSetC = jVar.c(t11);
            if (fieldSetC.f12402a.isEmpty()) {
                return;
            }
            jVar.d(t10).n(fieldSetC);
        }
    }

    @Override // com.google.protobuf.r0
    public final void b(T t10) {
        this.f12509b.j(t10);
        this.f12511d.f(t10);
    }

    @Override // com.google.protobuf.r0
    public final boolean c(T t10) {
        return this.f12511d.c(t10).j();
    }

    @Override // com.google.protobuf.r0
    public final void d(MessageLite messageLite, Writer writer) throws IOException {
        Iterator itL = this.f12511d.c(messageLite).l();
        while (itL.hasNext()) {
            Map.Entry entry = (Map.Entry) itL.next();
            FieldSet.FieldDescriptorLite fieldDescriptorLite = (FieldSet.FieldDescriptorLite) entry.getKey();
            if (fieldDescriptorLite.getLiteJavaType() != WireFormat.JavaType.MESSAGE || fieldDescriptorLite.isRepeated() || fieldDescriptorLite.isPacked()) {
                throw new IllegalStateException("Found invalid MessageSet item.");
            }
            if (entry instanceof LazyField.a) {
                ((g) writer).h(fieldDescriptorLite.getNumber(), ((LazyField.a) entry).f12433a.getValue().toByteString());
            } else {
                ((g) writer).h(fieldDescriptorLite.getNumber(), entry.getValue());
            }
        }
        v0<?, ?> v0Var = this.f12509b;
        v0Var.q(v0Var.g(messageLite), writer);
    }

    @Override // com.google.protobuf.r0
    public final int e(AbstractMessageLite abstractMessageLite) {
        v0<?, ?> v0Var = this.f12509b;
        int i10 = v0Var.i(v0Var.g(abstractMessageLite));
        return this.f12510c ? this.f12511d.c(abstractMessageLite).g() + i10 : i10;
    }

    @Override // com.google.protobuf.r0
    public final void f(Object obj, f fVar, ExtensionRegistryLite extensionRegistryLite) throws IOException {
        v0<?, ?> v0Var = this.f12509b;
        UnknownFieldSetLite unknownFieldSetLiteF = v0Var.f(obj);
        j<?> jVar = this.f12511d;
        FieldSet fieldSetD = jVar.d(obj);
        while (fVar.a() != Integer.MAX_VALUE) {
            try {
                f fVar2 = fVar;
                ExtensionRegistryLite extensionRegistryLite2 = extensionRegistryLite;
                if (!j(fVar2, extensionRegistryLite2, jVar, fieldSetD, v0Var, unknownFieldSetLiteF)) {
                    return;
                }
                fVar = fVar2;
                extensionRegistryLite = extensionRegistryLite2;
            } finally {
                v0Var.n(obj, unknownFieldSetLiteF);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:32:0x00c0  */
    /* JADX WARN: Code duplicated, block: B:35:0x00c5  */
    /* JADX WARN: Code duplicated, block: B:48:0x00ca A[EDGE_INSN: B:48:0x00ca->B:36:0x00ca BREAK  A[LOOP:1: B:18:0x0071->B:26:0x00a2], SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.google.protobuf.r0
    public final void g(T t10, byte[] bArr, int i10, int i11, c.b bVar) throws IOException {
        f0 f0Var = this;
        GeneratedMessageLite generatedMessageLite = (GeneratedMessageLite) t10;
        UnknownFieldSetLite unknownFieldSetLiteNewInstance = generatedMessageLite.unknownFields;
        if (unknownFieldSetLiteNewInstance == UnknownFieldSetLite.getDefaultInstance()) {
            unknownFieldSetLiteNewInstance = UnknownFieldSetLite.newInstance();
            generatedMessageLite.unknownFields = unknownFieldSetLiteNewInstance;
        }
        UnknownFieldSetLite unknownFieldSetLite = unknownFieldSetLiteNewInstance;
        FieldSet<GeneratedMessageLite.b> fieldSetEnsureExtensionsAreMutable = ((GeneratedMessageLite.ExtendableMessage) t10).ensureExtensionsAreMutable();
        int iW = i10;
        GeneratedMessageLite.GeneratedExtension generatedExtension = null;
        while (iW < i11) {
            GeneratedMessageLite.GeneratedExtension generatedExtensionB = generatedExtension;
            int iR = c.r(bArr, iW, bVar);
            int i12 = bVar.f12473a;
            ExtensionRegistryLite extensionRegistryLite = bVar.f12476d;
            int i13 = WireFormat.MESSAGE_SET_ITEM_TAG;
            MessageLite messageLite = f0Var.f12508a;
            j<?> jVar = f0Var.f12511d;
            int i14 = 2;
            if (i12 == i13) {
                int i15 = 0;
                ByteString byteString = null;
                while (iR < i11) {
                    iR = c.r(bArr, iR, bVar);
                    int i16 = bVar.f12473a;
                    int tagFieldNumber = WireFormat.getTagFieldNumber(i16);
                    int tagWireType = WireFormat.getTagWireType(i16);
                    if (tagFieldNumber != i14) {
                        if (tagFieldNumber == 3) {
                            if (generatedExtensionB != null) {
                                iR = c.e(m0.f12528c.a(generatedExtensionB.getMessageDefaultInstance().getClass()), bArr, iR, i11, bVar);
                                fieldSetEnsureExtensionsAreMutable.p(generatedExtensionB.descriptor, bVar.f12475c);
                            } else if (tagWireType == 2) {
                                iR = c.a(bArr, iR, bVar);
                                byteString = (ByteString) bVar.f12475c;
                            } else if (i16 == WireFormat.MESSAGE_SET_ITEM_END_TAG) {
                                break;
                            } else {
                                iR = c.w(i16, bArr, iR, i11, bVar);
                            }
                        } else {
                            if (i16 == WireFormat.MESSAGE_SET_ITEM_END_TAG) {
                                break;
                                break;
                            }
                            iR = c.w(i16, bArr, iR, i11, bVar);
                        }
                    } else if (tagWireType == 0) {
                        iR = c.r(bArr, iR, bVar);
                        i15 = bVar.f12473a;
                        generatedExtensionB = jVar.b(extensionRegistryLite, messageLite, i15);
                    } else {
                        if (i16 == WireFormat.MESSAGE_SET_ITEM_END_TAG) {
                            break;
                            break;
                        }
                        iR = c.w(i16, bArr, iR, i11, bVar);
                    }
                    i14 = 2;
                }
                if (byteString != null) {
                    unknownFieldSetLite.storeField(WireFormat.makeTag(i15, 2), byteString);
                }
                f0Var = this;
                iW = iR;
            } else if (WireFormat.getTagWireType(i12) == 2) {
                generatedExtensionB = jVar.b(extensionRegistryLite, messageLite, WireFormat.getTagFieldNumber(i12));
                if (generatedExtensionB != null) {
                    iW = c.e(m0.f12528c.a(generatedExtensionB.getMessageDefaultInstance().getClass()), bArr, iR, i11, bVar);
                    fieldSetEnsureExtensionsAreMutable.p(generatedExtensionB.descriptor, bVar.f12475c);
                } else {
                    iW = c.p(i12, bArr, iR, i11, unknownFieldSetLite, bVar);
                }
            } else {
                iW = c.w(i12, bArr, iR, i11, bVar);
            }
            generatedExtension = generatedExtensionB;
        }
        if (iW != i11) {
            throw InvalidProtocolBufferException.parseFailure();
        }
    }

    @Override // com.google.protobuf.r0
    public final int h(GeneratedMessageLite generatedMessageLite) {
        int iHashCode = this.f12509b.g(generatedMessageLite).hashCode();
        if (!this.f12510c) {
            return iHashCode;
        }
        return this.f12511d.c(generatedMessageLite).f12402a.hashCode() + (iHashCode * 53);
    }

    @Override // com.google.protobuf.r0
    public final boolean i(GeneratedMessageLite generatedMessageLite, GeneratedMessageLite generatedMessageLite2) {
        v0<?, ?> v0Var = this.f12509b;
        if (!v0Var.g(generatedMessageLite).equals(v0Var.g(generatedMessageLite2))) {
            return false;
        }
        if (!this.f12510c) {
            return true;
        }
        j<?> jVar = this.f12511d;
        return jVar.c(generatedMessageLite).equals(jVar.c(generatedMessageLite2));
    }

    public final boolean j(f fVar, ExtensionRegistryLite extensionRegistryLite, j jVar, FieldSet fieldSet, v0 v0Var, Object obj) throws IOException {
        int i10 = fVar.f12504b;
        int i11 = WireFormat.MESSAGE_SET_ITEM_TAG;
        MessageLite messageLite = this.f12508a;
        if (i10 != i11) {
            if (WireFormat.getTagWireType(i10) != 2) {
                return fVar.y();
            }
            GeneratedMessageLite.GeneratedExtension generatedExtensionB = jVar.b(extensionRegistryLite, messageLite, WireFormat.getTagFieldNumber(i10));
            if (generatedExtensionB == null) {
                return v0Var.l(obj, fVar, 0);
            }
            jVar.h(fVar, generatedExtensionB, extensionRegistryLite, fieldSet);
            return true;
        }
        GeneratedMessageLite.GeneratedExtension generatedExtensionB2 = null;
        ByteString byteStringE = null;
        int uInt32 = 0;
        while (fVar.a() != Integer.MAX_VALUE) {
            int i12 = fVar.f12504b;
            if (i12 == WireFormat.MESSAGE_SET_TYPE_ID_TAG) {
                fVar.x(0);
                uInt32 = fVar.f12503a.readUInt32();
                generatedExtensionB2 = jVar.b(extensionRegistryLite, messageLite, uInt32);
            } else if (i12 == WireFormat.MESSAGE_SET_MESSAGE_TAG) {
                if (generatedExtensionB2 != null) {
                    jVar.h(fVar, generatedExtensionB2, extensionRegistryLite, fieldSet);
                } else {
                    byteStringE = fVar.e();
                }
            } else if (!fVar.y()) {
                break;
            }
        }
        if (fVar.f12504b != WireFormat.MESSAGE_SET_ITEM_END_TAG) {
            throw InvalidProtocolBufferException.invalidEndTag();
        }
        if (byteStringE != null) {
            if (generatedExtensionB2 != null) {
                jVar.i(byteStringE, generatedExtensionB2, extensionRegistryLite, fieldSet);
                return true;
            }
            v0Var.d(obj, uInt32, byteStringE);
        }
        return true;
    }

    /* JADX WARN: Type inference failed for: r0v2, types: [T, com.google.protobuf.MessageLite] */
    /* JADX WARN: Type inference failed for: r0v4, types: [T, com.google.protobuf.GeneratedMessageLite] */
    @Override // com.google.protobuf.r0
    public final T newInstance() {
        MessageLite messageLite = this.f12508a;
        return messageLite instanceof GeneratedMessageLite ? ((GeneratedMessageLite) messageLite).newMutableInstance() : messageLite.newBuilderForType().buildPartial();
    }
}
