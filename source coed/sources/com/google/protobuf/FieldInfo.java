package com.google.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class FieldInfo implements Comparable<FieldInfo> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final java.lang.reflect.Field f12390a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final FieldType f12391b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f12392c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final java.lang.reflect.Field f12393d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f12394e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f12395f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f12396g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final java.lang.reflect.Field f12397h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Object f12398i;
    public final Internal.EnumVerifier j;

    public static final class Builder {
        private java.lang.reflect.Field cachedSizeField;
        private boolean enforceUtf8;
        private Internal.EnumVerifier enumVerifier;
        private java.lang.reflect.Field field;
        private int fieldNumber;
        private Object mapDefaultEntry;
        private k0 oneof;
        private Class<?> oneofStoredType;
        private java.lang.reflect.Field presenceField;
        private int presenceMask;
        private boolean required;
        private FieldType type;

        private Builder() {
        }

        public /* synthetic */ Builder(a aVar) {
            this();
        }

        public FieldInfo build() {
            Object obj = this.mapDefaultEntry;
            if (obj != null) {
                java.lang.reflect.Field field = this.field;
                int i10 = this.fieldNumber;
                Internal.EnumVerifier enumVerifier = this.enumVerifier;
                Internal.checkNotNull(obj, "mapDefaultEntry");
                FieldInfo.a(i10);
                Internal.checkNotNull(field, "field");
                return new FieldInfo(field, i10, FieldType.MAP, null, 0, false, true, obj, enumVerifier, null);
            }
            java.lang.reflect.Field field2 = this.presenceField;
            if (field2 != null) {
                if (this.required) {
                    java.lang.reflect.Field field3 = this.field;
                    int i11 = this.fieldNumber;
                    FieldType fieldType = this.type;
                    int i12 = this.presenceMask;
                    boolean z10 = this.enforceUtf8;
                    Internal.EnumVerifier enumVerifier2 = this.enumVerifier;
                    FieldInfo.a(i11);
                    Internal.checkNotNull(field3, "field");
                    Internal.checkNotNull(fieldType, "fieldType");
                    Internal.checkNotNull(field2, "presenceField");
                    if (i12 == 0 || ((i12 - 1) & i12) != 0) {
                        throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i12, "presenceMask must have exactly one bit set: "));
                    }
                    return new FieldInfo(field3, i11, fieldType, field2, i12, true, z10, null, enumVerifier2, null);
                }
                java.lang.reflect.Field field4 = this.field;
                int i13 = this.fieldNumber;
                FieldType fieldType2 = this.type;
                int i14 = this.presenceMask;
                boolean z11 = this.enforceUtf8;
                Internal.EnumVerifier enumVerifier3 = this.enumVerifier;
                FieldInfo.a(i13);
                Internal.checkNotNull(field4, "field");
                Internal.checkNotNull(fieldType2, "fieldType");
                Internal.checkNotNull(field2, "presenceField");
                if (i14 == 0 || ((i14 - 1) & i14) != 0) {
                    throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i14, "presenceMask must have exactly one bit set: "));
                }
                return new FieldInfo(field4, i13, fieldType2, field2, i14, false, z11, null, enumVerifier3, null);
            }
            Internal.EnumVerifier enumVerifier4 = this.enumVerifier;
            if (enumVerifier4 != null) {
                java.lang.reflect.Field field5 = this.cachedSizeField;
                if (field5 == null) {
                    java.lang.reflect.Field field6 = this.field;
                    int i15 = this.fieldNumber;
                    FieldType fieldType3 = this.type;
                    FieldInfo.a(i15);
                    Internal.checkNotNull(field6, "field");
                    return new FieldInfo(field6, i15, fieldType3, null, 0, false, false, null, enumVerifier4, null);
                }
                java.lang.reflect.Field field7 = this.field;
                int i16 = this.fieldNumber;
                FieldType fieldType4 = this.type;
                FieldInfo.a(i16);
                Internal.checkNotNull(field7, "field");
                return new FieldInfo(field7, i16, fieldType4, null, 0, false, false, null, enumVerifier4, field5);
            }
            java.lang.reflect.Field field8 = this.cachedSizeField;
            if (field8 != null) {
                java.lang.reflect.Field field9 = this.field;
                int i17 = this.fieldNumber;
                FieldType fieldType5 = this.type;
                FieldInfo.a(i17);
                Internal.checkNotNull(field9, "field");
                Internal.checkNotNull(fieldType5, "fieldType");
                if (fieldType5 == FieldType.MESSAGE_LIST || fieldType5 == FieldType.GROUP_LIST) {
                    throw new IllegalStateException("Shouldn't be called for repeated message fields.");
                }
                return new FieldInfo(field9, i17, fieldType5, null, 0, false, false, null, null, field8);
            }
            java.lang.reflect.Field field10 = this.field;
            int i18 = this.fieldNumber;
            FieldType fieldType6 = this.type;
            boolean z12 = this.enforceUtf8;
            FieldInfo.a(i18);
            Internal.checkNotNull(field10, "field");
            Internal.checkNotNull(fieldType6, "fieldType");
            if (fieldType6 == FieldType.MESSAGE_LIST || fieldType6 == FieldType.GROUP_LIST) {
                throw new IllegalStateException("Shouldn't be called for repeated message fields.");
            }
            return new FieldInfo(field10, i18, fieldType6, null, 0, false, z12, null, null, null);
        }

        public Builder withCachedSizeField(java.lang.reflect.Field field) {
            this.cachedSizeField = field;
            return this;
        }

        public Builder withEnforceUtf8(boolean z10) {
            this.enforceUtf8 = z10;
            return this;
        }

        public Builder withEnumVerifier(Internal.EnumVerifier enumVerifier) {
            this.enumVerifier = enumVerifier;
            return this;
        }

        public Builder withField(java.lang.reflect.Field field) {
            this.field = field;
            return this;
        }

        public Builder withFieldNumber(int i10) {
            this.fieldNumber = i10;
            return this;
        }

        public Builder withMapDefaultEntry(Object obj) {
            this.mapDefaultEntry = obj;
            return this;
        }

        public Builder withOneof(k0 k0Var, Class<?> cls) {
            if (this.field != null || this.presenceField != null) {
                throw new IllegalStateException("Cannot set oneof when field or presenceField have been provided");
            }
            this.oneofStoredType = cls;
            return this;
        }

        public Builder withPresence(java.lang.reflect.Field field, int i10) {
            this.presenceField = (java.lang.reflect.Field) Internal.checkNotNull(field, "presenceField");
            this.presenceMask = i10;
            return this;
        }

        public Builder withRequired(boolean z10) {
            this.required = z10;
            return this;
        }

        public Builder withType(FieldType fieldType) {
            this.type = fieldType;
            return this;
        }
    }

    public static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f12399a;

        static {
            int[] iArr = new int[FieldType.values().length];
            f12399a = iArr;
            try {
                iArr[FieldType.MESSAGE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f12399a[FieldType.GROUP.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f12399a[FieldType.MESSAGE_LIST.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f12399a[FieldType.GROUP_LIST.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    public FieldInfo(java.lang.reflect.Field field, int i10, FieldType fieldType, java.lang.reflect.Field field2, int i11, boolean z10, boolean z11, Object obj, Internal.EnumVerifier enumVerifier, java.lang.reflect.Field field3) {
        this.f12390a = field;
        this.f12391b = fieldType;
        this.f12392c = i10;
        this.f12393d = field2;
        this.f12394e = i11;
        this.f12395f = z10;
        this.f12396g = z11;
        this.f12398i = obj;
        this.j = enumVerifier;
        this.f12397h = field3;
    }

    public static void a(int i10) {
        if (i10 <= 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i10, "fieldNumber must be positive: "));
        }
    }

    @Override // java.lang.Comparable
    public final int compareTo(FieldInfo fieldInfo) {
        return this.f12392c - fieldInfo.f12392c;
    }
}
