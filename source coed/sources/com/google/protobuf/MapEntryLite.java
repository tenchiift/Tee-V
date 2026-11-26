package com.google.protobuf;

import java.io.IOException;
import java.util.AbstractMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class MapEntryLite<K, V> {
    private static final int KEY_FIELD_NUMBER = 1;
    private static final int VALUE_FIELD_NUMBER = 2;
    private final K key;
    private final b<K, V> metadata;
    private final V value;

    public static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f12438a;

        static {
            int[] iArr = new int[WireFormat.FieldType.values().length];
            f12438a = iArr;
            try {
                iArr[WireFormat.FieldType.MESSAGE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f12438a[WireFormat.FieldType.ENUM.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f12438a[WireFormat.FieldType.GROUP.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    public static class b<K, V> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final WireFormat.FieldType f12439a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final K f12440b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final WireFormat.FieldType f12441c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final V f12442d;

        public b(WireFormat.FieldType fieldType, K k10, WireFormat.FieldType fieldType2, V v3) {
            this.f12439a = fieldType;
            this.f12440b = k10;
            this.f12441c = fieldType2;
            this.f12442d = v3;
        }
    }

    private MapEntryLite(b<K, V> bVar, K k10, V v3) {
        this.metadata = bVar;
        this.key = k10;
        this.value = v3;
    }

    private MapEntryLite(WireFormat.FieldType fieldType, K k10, WireFormat.FieldType fieldType2, V v3) {
        this.metadata = new b<>(fieldType, k10, fieldType2, v3);
        this.key = k10;
        this.value = v3;
    }

    public static <K, V> int computeSerializedSize(b<K, V> bVar, K k10, V v3) {
        return FieldSet.c(bVar.f12441c, 2, v3) + FieldSet.c(bVar.f12439a, 1, k10);
    }

    public static <K, V> MapEntryLite<K, V> newDefaultInstance(WireFormat.FieldType fieldType, K k10, WireFormat.FieldType fieldType2, V v3) {
        return new MapEntryLite<>(fieldType, k10, fieldType2, v3);
    }

    public static <K, V> Map.Entry<K, V> parseEntry(CodedInputStream codedInputStream, b<K, V> bVar, ExtensionRegistryLite extensionRegistryLite) throws IOException {
        Object field = bVar.f12440b;
        WireFormat.FieldType fieldType = bVar.f12441c;
        WireFormat.FieldType fieldType2 = bVar.f12439a;
        Object field2 = bVar.f12442d;
        while (true) {
            int tag = codedInputStream.readTag();
            if (tag == 0) {
                break;
            }
            if (tag == WireFormat.makeTag(1, fieldType2.getWireType())) {
                field = parseField(codedInputStream, extensionRegistryLite, fieldType2, field);
            } else if (tag == WireFormat.makeTag(2, fieldType.getWireType())) {
                field2 = parseField(codedInputStream, extensionRegistryLite, fieldType, field2);
            } else if (!codedInputStream.skipField(tag)) {
                break;
            }
        }
        return new AbstractMap.SimpleImmutableEntry(field, field2);
    }

    public static <T> T parseField(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite, WireFormat.FieldType fieldType, T t10) throws IOException {
        int i10 = a.f12438a[fieldType.ordinal()];
        if (i10 == 1) {
            MessageLite.Builder builder = ((MessageLite) t10).toBuilder();
            codedInputStream.readMessage(builder, extensionRegistryLite);
            return (T) builder.buildPartial();
        }
        if (i10 == 2) {
            return (T) Integer.valueOf(codedInputStream.readEnum());
        }
        if (i10 == 3) {
            throw new RuntimeException("Groups are not allowed in maps.");
        }
        FieldSet fieldSet = FieldSet.f12401d;
        return (T) WireFormat.readPrimitiveField(codedInputStream, fieldType, WireFormat.b.f12466b);
    }

    public static <K, V> void writeTo(CodedOutputStream codedOutputStream, b<K, V> bVar, K k10, V v3) throws IOException {
        FieldSet.r(codedOutputStream, bVar.f12439a, 1, k10);
        FieldSet.r(codedOutputStream, bVar.f12441c, 2, v3);
    }

    public int computeMessageSize(int i10, K k10, V v3) {
        return CodedOutputStream.computeLengthDelimitedFieldSize(computeSerializedSize(this.metadata, k10, v3)) + CodedOutputStream.computeTagSize(i10);
    }

    public K getKey() {
        return this.key;
    }

    public b<K, V> getMetadata() {
        return this.metadata;
    }

    public V getValue() {
        return this.value;
    }

    public Map.Entry<K, V> parseEntry(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws IOException {
        return parseEntry(byteString.newCodedInput(), this.metadata, extensionRegistryLite);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void parseInto(MapFieldLite<K, V> mapFieldLite, CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
        int iPushLimit = codedInputStream.pushLimit(codedInputStream.readRawVarint32());
        b<K, V> bVar = this.metadata;
        Object field = bVar.f12440b;
        Object field2 = bVar.f12442d;
        while (true) {
            int tag = codedInputStream.readTag();
            if (tag == 0) {
                break;
            }
            if (tag == WireFormat.makeTag(1, this.metadata.f12439a.getWireType())) {
                field = parseField(codedInputStream, extensionRegistryLite, this.metadata.f12439a, field);
            } else if (tag == WireFormat.makeTag(2, this.metadata.f12441c.getWireType())) {
                field2 = parseField(codedInputStream, extensionRegistryLite, this.metadata.f12441c, field2);
            } else if (!codedInputStream.skipField(tag)) {
                break;
            }
        }
        codedInputStream.checkLastTagWas(0);
        codedInputStream.popLimit(iPushLimit);
        mapFieldLite.put(field, field2);
    }

    public void serializeTo(CodedOutputStream codedOutputStream, int i10, K k10, V v3) throws IOException {
        codedOutputStream.writeTag(i10, 2);
        codedOutputStream.writeUInt32NoTag(computeSerializedSize(this.metadata, k10, v3));
        writeTo(codedOutputStream, this.metadata, k10, v3);
    }
}
