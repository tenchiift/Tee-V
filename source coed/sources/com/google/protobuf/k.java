package com.google.protobuf;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class k extends j {

    public static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f12522a;

        static {
            int[] iArr = new int[WireFormat.FieldType.values().length];
            f12522a = iArr;
            try {
                iArr[WireFormat.FieldType.DOUBLE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f12522a[WireFormat.FieldType.FLOAT.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f12522a[WireFormat.FieldType.INT64.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f12522a[WireFormat.FieldType.UINT64.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f12522a[WireFormat.FieldType.INT32.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f12522a[WireFormat.FieldType.FIXED64.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f12522a[WireFormat.FieldType.FIXED32.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f12522a[WireFormat.FieldType.BOOL.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                f12522a[WireFormat.FieldType.UINT32.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                f12522a[WireFormat.FieldType.SFIXED32.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                f12522a[WireFormat.FieldType.SFIXED64.ordinal()] = 11;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                f12522a[WireFormat.FieldType.SINT32.ordinal()] = 12;
            } catch (NoSuchFieldError unused12) {
            }
            try {
                f12522a[WireFormat.FieldType.SINT64.ordinal()] = 13;
            } catch (NoSuchFieldError unused13) {
            }
            try {
                f12522a[WireFormat.FieldType.ENUM.ordinal()] = 14;
            } catch (NoSuchFieldError unused14) {
            }
            try {
                f12522a[WireFormat.FieldType.BYTES.ordinal()] = 15;
            } catch (NoSuchFieldError unused15) {
            }
            try {
                f12522a[WireFormat.FieldType.STRING.ordinal()] = 16;
            } catch (NoSuchFieldError unused16) {
            }
            try {
                f12522a[WireFormat.FieldType.GROUP.ordinal()] = 17;
            } catch (NoSuchFieldError unused17) {
            }
            try {
                f12522a[WireFormat.FieldType.MESSAGE.ordinal()] = 18;
            } catch (NoSuchFieldError unused18) {
            }
        }
    }

    @Override // com.google.protobuf.j
    public final int a(Map.Entry<?, ?> entry) {
        return ((GeneratedMessageLite.b) entry.getKey()).f12419b;
    }

    @Override // com.google.protobuf.j
    public final GeneratedMessageLite.GeneratedExtension b(ExtensionRegistryLite extensionRegistryLite, MessageLite messageLite, int i10) {
        return extensionRegistryLite.findLiteExtensionByNumber(messageLite, i10);
    }

    @Override // com.google.protobuf.j
    public final FieldSet<GeneratedMessageLite.b> c(Object obj) {
        return ((GeneratedMessageLite.ExtendableMessage) obj).extensions;
    }

    @Override // com.google.protobuf.j
    public final FieldSet<GeneratedMessageLite.b> d(Object obj) {
        return ((GeneratedMessageLite.ExtendableMessage) obj).ensureExtensionsAreMutable();
    }

    @Override // com.google.protobuf.j
    public final boolean e(MessageLite messageLite) {
        return messageLite instanceof GeneratedMessageLite.ExtendableMessage;
    }

    @Override // com.google.protobuf.j
    public final void f(Object obj) {
        ((GeneratedMessageLite.ExtendableMessage) obj).extensions.m();
    }

    @Override // com.google.protobuf.j
    public final Object g(Object obj, f fVar, Object obj2, ExtensionRegistryLite extensionRegistryLite, FieldSet fieldSet, Object obj3, v0 v0Var) throws IOException {
        Object objValueOf;
        Object objF;
        ArrayList arrayList;
        GeneratedMessageLite.GeneratedExtension generatedExtension = (GeneratedMessageLite.GeneratedExtension) obj2;
        int number = generatedExtension.getNumber();
        GeneratedMessageLite.b bVar = generatedExtension.descriptor;
        if (bVar.f12421d && bVar.f12422e) {
            switch (a.f12522a[generatedExtension.getLiteType().ordinal()]) {
                case 1:
                    arrayList = new ArrayList();
                    fVar.g(arrayList);
                    break;
                case 2:
                    arrayList = new ArrayList();
                    fVar.l(arrayList);
                    break;
                case 3:
                    arrayList = new ArrayList();
                    fVar.n(arrayList);
                    break;
                case 4:
                    arrayList = new ArrayList();
                    fVar.v(arrayList);
                    break;
                case 5:
                    arrayList = new ArrayList();
                    fVar.m(arrayList);
                    break;
                case 6:
                    arrayList = new ArrayList();
                    fVar.k(arrayList);
                    break;
                case 7:
                    arrayList = new ArrayList();
                    fVar.j(arrayList);
                    break;
                case 8:
                    arrayList = new ArrayList();
                    fVar.d(arrayList);
                    break;
                case 9:
                    arrayList = new ArrayList();
                    fVar.u(arrayList);
                    break;
                case 10:
                    arrayList = new ArrayList();
                    fVar.p(arrayList);
                    break;
                case 11:
                    arrayList = new ArrayList();
                    fVar.q(arrayList);
                    break;
                case 12:
                    arrayList = new ArrayList();
                    fVar.r(arrayList);
                    break;
                case 13:
                    arrayList = new ArrayList();
                    fVar.s(arrayList);
                    break;
                case 14:
                    arrayList = new ArrayList();
                    fVar.h(arrayList);
                    obj3 = s0.j(obj, number, arrayList, generatedExtension.descriptor.f12418a, obj3, v0Var);
                    break;
                default:
                    throw new IllegalStateException("Type cannot be packed: " + generatedExtension.descriptor.f12420c);
            }
            fieldSet.p(generatedExtension.descriptor, arrayList);
            return obj3;
        }
        if (generatedExtension.getLiteType() != WireFormat.FieldType.ENUM) {
            switch (a.f12522a[generatedExtension.getLiteType().ordinal()]) {
                case 1:
                    fVar.x(1);
                    objValueOf = Double.valueOf(fVar.f12503a.readDouble());
                    break;
                case 2:
                    fVar.x(5);
                    objValueOf = Float.valueOf(fVar.f12503a.readFloat());
                    break;
                case 3:
                    fVar.x(0);
                    objValueOf = Long.valueOf(fVar.f12503a.readInt64());
                    break;
                case 4:
                    fVar.x(0);
                    objValueOf = Long.valueOf(fVar.f12503a.readUInt64());
                    break;
                case 5:
                    fVar.x(0);
                    objValueOf = Integer.valueOf(fVar.f12503a.readInt32());
                    break;
                case 6:
                    fVar.x(1);
                    objValueOf = Long.valueOf(fVar.f12503a.readFixed64());
                    break;
                case 7:
                    fVar.x(5);
                    objValueOf = Integer.valueOf(fVar.f12503a.readFixed32());
                    break;
                case 8:
                    fVar.x(0);
                    objValueOf = Boolean.valueOf(fVar.f12503a.readBool());
                    break;
                case 9:
                    fVar.x(0);
                    objValueOf = Integer.valueOf(fVar.f12503a.readUInt32());
                    break;
                case 10:
                    fVar.x(5);
                    objValueOf = Integer.valueOf(fVar.f12503a.readSFixed32());
                    break;
                case 11:
                    fVar.x(1);
                    objValueOf = Long.valueOf(fVar.f12503a.readSFixed64());
                    break;
                case 12:
                    fVar.x(0);
                    objValueOf = Integer.valueOf(fVar.f12503a.readSInt32());
                    break;
                case 13:
                    fVar.x(0);
                    objValueOf = Long.valueOf(fVar.f12503a.readSInt64());
                    break;
                case 14:
                    throw new IllegalStateException("Shouldn't reach here.");
                case 15:
                    objValueOf = fVar.e();
                    break;
                case 16:
                    fVar.x(2);
                    objValueOf = fVar.f12503a.readString();
                    break;
                case 17:
                    if (!generatedExtension.isRepeated()) {
                        Object objF2 = fieldSet.f(generatedExtension.descriptor);
                        if (objF2 instanceof GeneratedMessageLite) {
                            m0 m0Var = m0.f12528c;
                            m0Var.getClass();
                            r0 r0VarA = m0Var.a(objF2.getClass());
                            if (!((GeneratedMessageLite) objF2).isMutable()) {
                                Object objNewInstance = r0VarA.newInstance();
                                r0VarA.a(objNewInstance, objF2);
                                fieldSet.p(generatedExtension.descriptor, objNewInstance);
                                objF2 = objNewInstance;
                            }
                            fVar.x(3);
                            fVar.b(objF2, r0VarA, extensionRegistryLite);
                            return obj3;
                        }
                    }
                    Class<?> cls = generatedExtension.getMessageDefaultInstance().getClass();
                    fVar.x(3);
                    r0 r0VarA2 = m0.f12528c.a(cls);
                    Object objNewInstance2 = r0VarA2.newInstance();
                    fVar.b(objNewInstance2, r0VarA2, extensionRegistryLite);
                    r0VarA2.b(objNewInstance2);
                    objValueOf = objNewInstance2;
                    break;
                case 18:
                    if (!generatedExtension.isRepeated()) {
                        Object objF3 = fieldSet.f(generatedExtension.descriptor);
                        if (objF3 instanceof GeneratedMessageLite) {
                            m0 m0Var2 = m0.f12528c;
                            m0Var2.getClass();
                            r0 r0VarA3 = m0Var2.a(objF3.getClass());
                            if (!((GeneratedMessageLite) objF3).isMutable()) {
                                Object objNewInstance3 = r0VarA3.newInstance();
                                r0VarA3.a(objNewInstance3, objF3);
                                fieldSet.p(generatedExtension.descriptor, objNewInstance3);
                                objF3 = objNewInstance3;
                            }
                            fVar.x(2);
                            fVar.c(objF3, r0VarA3, extensionRegistryLite);
                            return obj3;
                        }
                    }
                    objValueOf = fVar.o(generatedExtension.getMessageDefaultInstance().getClass(), extensionRegistryLite);
                    break;
                default:
                    objValueOf = null;
                    break;
            }
        } else {
            fVar.x(0);
            int int32 = fVar.f12503a.readInt32();
            if (generatedExtension.descriptor.f12418a.findValueByNumber(int32) == null) {
                return s0.m(obj, number, int32, obj3, v0Var);
            }
            objValueOf = Integer.valueOf(int32);
        }
        if (generatedExtension.isRepeated()) {
            fieldSet.a(generatedExtension.descriptor, objValueOf);
            return obj3;
        }
        int i10 = a.f12522a[generatedExtension.getLiteType().ordinal()];
        if ((i10 == 17 || i10 == 18) && (objF = fieldSet.f(generatedExtension.descriptor)) != null) {
            objValueOf = Internal.mergeMessage(objF, objValueOf);
        }
        fieldSet.p(generatedExtension.descriptor, objValueOf);
        return obj3;
    }

    @Override // com.google.protobuf.j
    public final void h(p0 p0Var, Object obj, ExtensionRegistryLite extensionRegistryLite, FieldSet<GeneratedMessageLite.b> fieldSet) throws IOException {
        GeneratedMessageLite.GeneratedExtension generatedExtension = (GeneratedMessageLite.GeneratedExtension) obj;
        fieldSet.p(generatedExtension.descriptor, ((f) p0Var).o(generatedExtension.getMessageDefaultInstance().getClass(), extensionRegistryLite));
    }

    @Override // com.google.protobuf.j
    public final void i(ByteString byteString, Object obj, ExtensionRegistryLite extensionRegistryLite, FieldSet<GeneratedMessageLite.b> fieldSet) throws IOException {
        GeneratedMessageLite.GeneratedExtension generatedExtension = (GeneratedMessageLite.GeneratedExtension) obj;
        MessageLite.Builder builderNewBuilderForType = generatedExtension.getMessageDefaultInstance().newBuilderForType();
        CodedInputStream codedInputStreamNewCodedInput = byteString.newCodedInput();
        builderNewBuilderForType.mergeFrom(codedInputStreamNewCodedInput, extensionRegistryLite);
        fieldSet.p(generatedExtension.descriptor, builderNewBuilderForType.buildPartial());
        codedInputStreamNewCodedInput.checkLastTagWas(0);
    }

    @Override // com.google.protobuf.j
    public final void j(Writer writer, Map.Entry<?, ?> entry) throws IOException {
        GeneratedMessageLite.b bVar = (GeneratedMessageLite.b) entry.getKey();
        boolean z10 = bVar.f12421d;
        WireFormat.FieldType fieldType = bVar.f12420c;
        boolean z11 = bVar.f12422e;
        int i10 = bVar.f12419b;
        if (z10) {
            switch (a.f12522a[fieldType.ordinal()]) {
                case 1:
                    s0.p(i10, (List) entry.getValue(), writer, z11);
                    break;
                case 2:
                    s0.t(i10, (List) entry.getValue(), writer, z11);
                    break;
                case 3:
                    s0.w(i10, (List) entry.getValue(), writer, z11);
                    break;
                case 4:
                    s0.E(i10, (List) entry.getValue(), writer, z11);
                    break;
                case 5:
                    s0.v(i10, (List) entry.getValue(), writer, z11);
                    break;
                case 6:
                    s0.s(i10, (List) entry.getValue(), writer, z11);
                    break;
                case 7:
                    s0.r(i10, (List) entry.getValue(), writer, z11);
                    break;
                case 8:
                    s0.n(i10, (List) entry.getValue(), writer, z11);
                    break;
                case 9:
                    s0.D(i10, (List) entry.getValue(), writer, z11);
                    break;
                case 10:
                    s0.y(i10, (List) entry.getValue(), writer, z11);
                    break;
                case 11:
                    s0.z(i10, (List) entry.getValue(), writer, z11);
                    break;
                case 12:
                    s0.A(i10, (List) entry.getValue(), writer, z11);
                    break;
                case 13:
                    s0.B(i10, (List) entry.getValue(), writer, z11);
                    break;
                case 14:
                    s0.v(i10, (List) entry.getValue(), writer, z11);
                    break;
                case 15:
                    s0.o(i10, (List) entry.getValue(), writer);
                    break;
                case 16:
                    s0.C(i10, (List) entry.getValue(), writer);
                    break;
                case 17:
                    List list = (List) entry.getValue();
                    if (list != null && !list.isEmpty()) {
                        s0.u(i10, (List) entry.getValue(), writer, m0.f12528c.a(list.get(0).getClass()));
                        break;
                    }
                    break;
                case 18:
                    List list2 = (List) entry.getValue();
                    if (list2 != null && !list2.isEmpty()) {
                        s0.x(i10, (List) entry.getValue(), writer, m0.f12528c.a(list2.get(0).getClass()));
                        break;
                    }
                    break;
            }
        }
        switch (a.f12522a[fieldType.ordinal()]) {
            case 1:
                ((g) writer).f12512a.writeDouble(i10, ((Double) entry.getValue()).doubleValue());
                break;
            case 2:
                ((g) writer).f12512a.writeFloat(i10, ((Float) entry.getValue()).floatValue());
                break;
            case 3:
                ((g) writer).f(i10, ((Long) entry.getValue()).longValue());
                break;
            case 4:
                ((g) writer).f12512a.writeUInt64(i10, ((Long) entry.getValue()).longValue());
                break;
            case 5:
                ((g) writer).e(i10, ((Integer) entry.getValue()).intValue());
                break;
            case 6:
                ((g) writer).c(i10, ((Long) entry.getValue()).longValue());
                break;
            case 7:
                ((g) writer).b(i10, ((Integer) entry.getValue()).intValue());
                break;
            case 8:
                ((g) writer).f12512a.writeBool(i10, ((Boolean) entry.getValue()).booleanValue());
                break;
            case 9:
                ((g) writer).f12512a.writeUInt32(i10, ((Integer) entry.getValue()).intValue());
                break;
            case 10:
                ((g) writer).f12512a.writeSFixed32(i10, ((Integer) entry.getValue()).intValue());
                break;
            case 11:
                ((g) writer).f12512a.writeSFixed64(i10, ((Long) entry.getValue()).longValue());
                break;
            case 12:
                ((g) writer).f12512a.writeSInt32(i10, ((Integer) entry.getValue()).intValue());
                break;
            case 13:
                ((g) writer).f12512a.writeSInt64(i10, ((Long) entry.getValue()).longValue());
                break;
            case 14:
                ((g) writer).e(i10, ((Integer) entry.getValue()).intValue());
                break;
            case 15:
                ((g) writer).a(i10, (ByteString) entry.getValue());
                break;
            case 16:
                ((g) writer).f12512a.writeString(i10, (String) entry.getValue());
                break;
            case 17:
                ((g) writer).d(i10, entry.getValue(), m0.f12528c.a(entry.getValue().getClass()));
                break;
            case 18:
                ((g) writer).g(i10, entry.getValue(), m0.f12528c.a(entry.getValue().getClass()));
                break;
        }
    }
}
