###### Class com.google.protobuf.e0 (com.google.protobuf.e0)
.class public final Lcom/google/protobuf/e0;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/protobuf/r0;


# static fields
.field public static final q:[I

.field public static final r:Lsun/misc/Unsafe;


# instance fields
.field public final a:[I

.field public final b:[Ljava/lang/Object;

.field public final c:I

.field public final d:I

.field public final e:Lcom/google/protobuf/MessageLite;

.field public final f:Z

.field public final g:Z

.field public final h:Z

.field public final i:[I

.field public final j:I

.field public final k:I

.field public final l:Lcom/google/protobuf/g0;

.field public final m:Lcom/google/protobuf/v;

.field public final n:Lcom/google/protobuf/v0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/v0<",
            "**>;"
        }
    .end annotation
.end field

.field public final o:Lcom/google/protobuf/j;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/j<",
            "*>;"
        }
    .end annotation
.end field

.field public final p:Lcom/google/protobuf/y;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [I

    sput-object v0, Lcom/google/protobuf/e0;->q:[I

    invoke-static {}, Lcom/google/protobuf/x0;->l()Lsun/misc/Unsafe;

    move-result-object v0

    sput-object v0, Lcom/google/protobuf/e0;->r:Lsun/misc/Unsafe;

    return-void
.end method

.method public constructor <init>([I[Ljava/lang/Object;IILcom/google/protobuf/MessageLite;Z[IIILcom/google/protobuf/g0;Lcom/google/protobuf/v;Lcom/google/protobuf/v0;Lcom/google/protobuf/j;Lcom/google/protobuf/y;)V
    .registers 15

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/protobuf/e0;->a:[I

    iput-object p2, p0, Lcom/google/protobuf/e0;->b:[Ljava/lang/Object;

    iput p3, p0, Lcom/google/protobuf/e0;->c:I

    iput p4, p0, Lcom/google/protobuf/e0;->d:I

    instance-of p1, p5, Lcom/google/protobuf/GeneratedMessageLite;

    iput-boolean p1, p0, Lcom/google/protobuf/e0;->g:Z

    if-eqz p13, :cond_19

    invoke-virtual {p13, p5}, Lcom/google/protobuf/j;->e(Lcom/google/protobuf/MessageLite;)Z

    move-result p1

    if-eqz p1, :cond_19

    const/4 p1, 0x1

    goto :goto_1a

    :cond_19
    const/4 p1, 0x0

    :goto_1a
    iput-boolean p1, p0, Lcom/google/protobuf/e0;->f:Z

    iput-boolean p6, p0, Lcom/google/protobuf/e0;->h:Z

    iput-object p7, p0, Lcom/google/protobuf/e0;->i:[I

    iput p8, p0, Lcom/google/protobuf/e0;->j:I

    iput p9, p0, Lcom/google/protobuf/e0;->k:I

    iput-object p10, p0, Lcom/google/protobuf/e0;->l:Lcom/google/protobuf/g0;

    iput-object p11, p0, Lcom/google/protobuf/e0;->m:Lcom/google/protobuf/v;

    iput-object p12, p0, Lcom/google/protobuf/e0;->n:Lcom/google/protobuf/v0;

    iput-object p13, p0, Lcom/google/protobuf/e0;->o:Lcom/google/protobuf/j;

    iput-object p5, p0, Lcom/google/protobuf/e0;->e:Lcom/google/protobuf/MessageLite;

    iput-object p14, p0, Lcom/google/protobuf/e0;->p:Lcom/google/protobuf/y;

    return-void
.end method

.method public static A(Lcom/google/protobuf/b0;Lcom/google/protobuf/g0;Lcom/google/protobuf/v;Lcom/google/protobuf/v0;Lcom/google/protobuf/j;Lcom/google/protobuf/y;)Lcom/google/protobuf/e0;
    .registers 36

    move-object/from16 v0, p0

    instance-of v1, v0, Lcom/google/protobuf/o0;

    if-eqz v1, :cond_18

    move-object v2, v0

    check-cast v2, Lcom/google/protobuf/o0;

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    invoke-static/range {v2 .. v7}, Lcom/google/protobuf/e0;->B(Lcom/google/protobuf/o0;Lcom/google/protobuf/g0;Lcom/google/protobuf/v;Lcom/google/protobuf/v0;Lcom/google/protobuf/j;Lcom/google/protobuf/y;)Lcom/google/protobuf/e0;

    move-result-object v0

    return-object v0

    :cond_18
    check-cast v0, Lcom/google/protobuf/StructuralMessageInfo;

    iget-object v1, v0, Lcom/google/protobuf/StructuralMessageInfo;->d:[Lcom/google/protobuf/FieldInfo;

    array-length v2, v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_24

    const/4 v2, 0x0

    const/4 v5, 0x0

    goto :goto_2e

    :cond_24
    aget-object v2, v1, v4

    iget v2, v2, Lcom/google/protobuf/FieldInfo;->c:I

    array-length v5, v1

    sub-int/2addr v5, v3

    aget-object v5, v1, v5

    iget v5, v5, Lcom/google/protobuf/FieldInfo;->c:I

    :goto_2e
    array-length v6, v1

    mul-int/lit8 v7, v6, 0x3

    new-array v7, v7, [I

    const/4 v8, 0x2

    mul-int/lit8 v6, v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    array-length v9, v1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_3c
    const/16 v13, 0x31

    const/16 v14, 0x12

    if-ge v10, v9, :cond_62

    aget-object v15, v1, v10

    iget-object v4, v15, Lcom/google/protobuf/FieldInfo;->b:Lcom/google/protobuf/FieldType;

    sget-object v8, Lcom/google/protobuf/FieldType;->MAP:Lcom/google/protobuf/FieldType;

    if-ne v4, v8, :cond_4d

    add-int/lit8 v11, v11, 0x1

    goto :goto_5d

    :cond_4d
    invoke-virtual {v4}, Lcom/google/protobuf/FieldType;->id()I

    move-result v4

    if-lt v4, v14, :cond_5d

    iget-object v4, v15, Lcom/google/protobuf/FieldInfo;->b:Lcom/google/protobuf/FieldType;

    invoke-virtual {v4}, Lcom/google/protobuf/FieldType;->id()I

    move-result v4

    if-gt v4, v13, :cond_5d

    add-int/lit8 v12, v12, 0x1

    :cond_5d
    :goto_5d
    add-int/lit8 v10, v10, 0x1

    const/4 v4, 0x0

    const/4 v8, 0x2

    goto :goto_3c

    :cond_62
    if-lez v11, :cond_67

    new-array v8, v11, [I

    goto :goto_68

    :cond_67
    const/4 v8, 0x0

    :goto_68
    if-lez v12, :cond_6d

    new-array v9, v12, [I

    goto :goto_6e

    :cond_6d
    const/4 v9, 0x0

    :goto_6e
    iget-object v10, v0, Lcom/google/protobuf/StructuralMessageInfo;->c:[I

    sget-object v11, Lcom/google/protobuf/e0;->q:[I

    if-nez v10, :cond_75

    move-object v10, v11

    :cond_75
    const/4 v4, 0x0

    const/4 v12, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    :goto_7c
    array-length v13, v1

    if-ge v12, v13, :cond_1a6

    aget-object v13, v1, v12

    iget v14, v13, Lcom/google/protobuf/FieldInfo;->c:I

    iget-object v3, v13, Lcom/google/protobuf/FieldInfo;->a:Ljava/lang/reflect/Field;

    move-object/from16 v20, v1

    iget-object v1, v13, Lcom/google/protobuf/FieldInfo;->b:Lcom/google/protobuf/FieldType;

    move/from16 v21, v2

    iget-object v2, v13, Lcom/google/protobuf/FieldInfo;->j:Lcom/google/protobuf/Internal$EnumVerifier;

    move-object/from16 v22, v2

    sget-object v2, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    move/from16 v23, v5

    move-object/from16 v24, v6

    invoke-virtual {v2, v3}, Lcom/google/protobuf/x0$e;->n(Ljava/lang/reflect/Field;)J

    move-result-wide v5

    long-to-int v6, v5

    invoke-virtual {v1}, Lcom/google/protobuf/FieldType;->id()I

    move-result v5

    invoke-virtual {v1}, Lcom/google/protobuf/FieldType;->isList()Z

    move-result v25

    if-nez v25, :cond_c6

    invoke-virtual {v1}, Lcom/google/protobuf/FieldType;->isMap()Z

    move-result v25

    if-nez v25, :cond_c6

    move/from16 v25, v5

    iget-object v5, v13, Lcom/google/protobuf/FieldInfo;->d:Ljava/lang/reflect/Field;

    if-nez v5, :cond_b6

    const v5, 0xfffff

    move/from16 v26, v6

    goto :goto_bd

    :cond_b6
    move/from16 v26, v6

    invoke-virtual {v2, v5}, Lcom/google/protobuf/x0$e;->n(Ljava/lang/reflect/Field;)J

    move-result-wide v5

    long-to-int v5, v5

    :goto_bd
    iget v6, v13, Lcom/google/protobuf/FieldInfo;->e:I

    invoke-static {v6}, Ljava/lang/Integer;->numberOfTrailingZeros(I)I

    move-result v6

    move/from16 v27, v5

    goto :goto_da

    :cond_c6
    move/from16 v25, v5

    move/from16 v26, v6

    iget-object v5, v13, Lcom/google/protobuf/FieldInfo;->h:Ljava/lang/reflect/Field;

    if-nez v5, :cond_d2

    const/4 v6, 0x0

    const/16 v27, 0x0

    goto :goto_da

    :cond_d2
    invoke-virtual {v2, v5}, Lcom/google/protobuf/x0$e;->n(Ljava/lang/reflect/Field;)J

    move-result-wide v5

    long-to-int v5, v5

    move/from16 v27, v5

    const/4 v6, 0x0

    :goto_da
    iget v5, v13, Lcom/google/protobuf/FieldInfo;->c:I

    aput v5, v7, v15

    add-int/lit8 v5, v15, 0x1

    move/from16 v28, v5

    iget-boolean v5, v13, Lcom/google/protobuf/FieldInfo;->g:Z

    if-eqz v5, :cond_eb

    const/high16 v5, 0x20000000

    const/high16 v29, 0x20000000

    goto :goto_ed

    :cond_eb
    const/16 v29, 0x0

    :goto_ed
    iget-boolean v5, v13, Lcom/google/protobuf/FieldInfo;->f:Z

    if-eqz v5, :cond_f4

    const/high16 v5, 0x10000000

    goto :goto_f5

    :cond_f4
    const/4 v5, 0x0

    :goto_f5
    or-int v5, v29, v5

    shl-int/lit8 v25, v25, 0x14

    or-int v5, v5, v25

    or-int v5, v5, v26

    aput v5, v7, v28

    add-int/lit8 v5, v15, 0x2

    shl-int/lit8 v6, v6, 0x14

    or-int v6, v6, v27

    aput v6, v7, v5

    sget-object v5, Lcom/google/protobuf/FieldInfo$a;->a:[I

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v6

    aget v5, v5, v6

    const/4 v6, 0x1

    if-eq v5, v6, :cond_11b

    const/4 v6, 0x2

    if-eq v5, v6, :cond_11b

    const/4 v6, 0x3

    if-eq v5, v6, :cond_119

    const/4 v6, 0x4

    :cond_119
    const/4 v5, 0x0

    goto :goto_121

    :cond_11b
    if-eqz v3, :cond_119

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v5

    :goto_121
    iget-object v6, v13, Lcom/google/protobuf/FieldInfo;->i:Ljava/lang/Object;

    if-eqz v6, :cond_13f

    div-int/lit8 v13, v15, 0x3

    const/16 v16, 0x2

    mul-int/lit8 v13, v13, 0x2

    aput-object v6, v24, v13

    if-eqz v5, :cond_138

    add-int/lit8 v13, v13, 0x1

    aput-object v5, v24, v13

    :cond_133
    :goto_133
    const/16 v16, 0x2

    const/16 v19, 0x1

    goto :goto_15c

    :cond_138
    if-eqz v22, :cond_133

    add-int/lit8 v13, v13, 0x1

    aput-object v22, v24, v13

    goto :goto_133

    :cond_13f
    if-eqz v5, :cond_14e

    div-int/lit8 v6, v15, 0x3

    const/16 v16, 0x2

    mul-int/lit8 v6, v6, 0x2

    const/16 v19, 0x1

    add-int/lit8 v6, v6, 0x1

    aput-object v5, v24, v6

    goto :goto_15c

    :cond_14e
    const/16 v16, 0x2

    const/16 v19, 0x1

    if-eqz v22, :cond_15c

    div-int/lit8 v5, v15, 0x3

    mul-int/lit8 v5, v5, 0x2

    add-int/lit8 v5, v5, 0x1

    aput-object v22, v24, v5

    :cond_15c
    :goto_15c
    array-length v5, v10

    if-ge v4, v5, :cond_168

    aget v5, v10, v4

    if-ne v5, v14, :cond_168

    add-int/lit8 v5, v4, 0x1

    aput v15, v10, v4

    move v4, v5

    :cond_168
    sget-object v5, Lcom/google/protobuf/FieldType;->MAP:Lcom/google/protobuf/FieldType;

    if-ne v1, v5, :cond_177

    add-int/lit8 v1, v17, 0x1

    aput v15, v8, v17

    move/from16 v17, v1

    const/16 v5, 0x31

    const/16 v6, 0x12

    goto :goto_195

    :cond_177
    invoke-virtual {v1}, Lcom/google/protobuf/FieldType;->id()I

    move-result v5

    const/16 v6, 0x12

    if-lt v5, v6, :cond_193

    invoke-virtual {v1}, Lcom/google/protobuf/FieldType;->id()I

    move-result v1

    const/16 v5, 0x31

    if-gt v1, v5, :cond_195

    add-int/lit8 v1, v18, 0x1

    invoke-virtual {v2, v3}, Lcom/google/protobuf/x0$e;->n(Ljava/lang/reflect/Field;)J

    move-result-wide v2

    long-to-int v3, v2

    aput v3, v9, v18

    move/from16 v18, v1

    goto :goto_195

    :cond_193
    const/16 v5, 0x31

    :cond_195
    :goto_195
    add-int/lit8 v12, v12, 0x1

    add-int/lit8 v15, v15, 0x3

    move-object/from16 v1, v20

    move/from16 v2, v21

    move/from16 v5, v23

    move-object/from16 v6, v24

    const/4 v3, 0x1

    const/16 v14, 0x12

    goto/16 :goto_7c

    :cond_1a6
    move/from16 v21, v2

    move/from16 v23, v5

    move-object/from16 v24, v6

    if-nez v8, :cond_1af

    move-object v8, v11

    :cond_1af
    if-nez v9, :cond_1b2

    move-object v9, v11

    :cond_1b2
    array-length v1, v10

    array-length v2, v8

    add-int/2addr v1, v2

    array-length v2, v9

    add-int/2addr v1, v2

    new-array v1, v1, [I

    array-length v2, v10

    const/4 v3, 0x0

    invoke-static {v10, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v2, v10

    array-length v4, v8

    invoke-static {v8, v3, v1, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v2, v10

    array-length v4, v8

    add-int/2addr v2, v4

    array-length v4, v9

    invoke-static {v9, v3, v1, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v2, v1

    new-instance v1, Lcom/google/protobuf/e0;

    iget-object v6, v0, Lcom/google/protobuf/StructuralMessageInfo;->e:Lcom/google/protobuf/MessageLite;

    array-length v9, v10

    array-length v0, v10

    array-length v3, v8

    add-int v10, v0, v3

    move-object v8, v2

    move-object v2, v7

    const/4 v7, 0x1

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    move-object/from16 v13, p3

    move-object/from16 v14, p4

    move-object/from16 v15, p5

    move/from16 v4, v21

    move/from16 v5, v23

    move-object/from16 v3, v24

    invoke-direct/range {v1 .. v15}, Lcom/google/protobuf/e0;-><init>([I[Ljava/lang/Object;IILcom/google/protobuf/MessageLite;Z[IIILcom/google/protobuf/g0;Lcom/google/protobuf/v;Lcom/google/protobuf/v0;Lcom/google/protobuf/j;Lcom/google/protobuf/y;)V

    return-object v1
.end method

.method public static B(Lcom/google/protobuf/o0;Lcom/google/protobuf/g0;Lcom/google/protobuf/v;Lcom/google/protobuf/v0;Lcom/google/protobuf/j;Lcom/google/protobuf/y;)Lcom/google/protobuf/e0;
    .registers 38
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/google/protobuf/o0;",
            "Lcom/google/protobuf/g0;",
            "Lcom/google/protobuf/v;",
            "Lcom/google/protobuf/v0<",
            "**>;",
            "Lcom/google/protobuf/j<",
            "*>;",
            "Lcom/google/protobuf/y;",
            ")",
            "Lcom/google/protobuf/e0<",
            "TT;>;"
        }
    .end annotation

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/google/protobuf/o0;->b:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const v6, 0xd800

    if-lt v4, v6, :cond_1d

    const/4 v4, 0x1

    :goto_13
    add-int/lit8 v7, v4, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-lt v4, v6, :cond_1e

    move v4, v7

    goto :goto_13

    :cond_1d
    const/4 v7, 0x1

    :cond_1e
    add-int/lit8 v4, v7, 0x1

    invoke-virtual {v1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-lt v7, v6, :cond_3d

    and-int/lit16 v7, v7, 0x1fff

    const/16 v9, 0xd

    :goto_2a
    add-int/lit8 v10, v4, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-lt v4, v6, :cond_3a

    and-int/lit16 v4, v4, 0x1fff

    shl-int/2addr v4, v9

    or-int/2addr v7, v4

    add-int/lit8 v9, v9, 0xd

    move v4, v10

    goto :goto_2a

    :cond_3a
    shl-int/2addr v4, v9

    or-int/2addr v7, v4

    move v4, v10

    :cond_3d
    if-nez v7, :cond_4d

    sget-object v7, Lcom/google/protobuf/e0;->q:[I

    move-object/from16 v16, v7

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v17, 0x0

    goto/16 :goto_162

    :cond_4d
    add-int/lit8 v7, v4, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-lt v4, v6, :cond_6c

    and-int/lit16 v4, v4, 0x1fff

    const/16 v9, 0xd

    :goto_59
    add-int/lit8 v10, v7, 0x1

    invoke-virtual {v1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-lt v7, v6, :cond_69

    and-int/lit16 v7, v7, 0x1fff

    shl-int/2addr v7, v9

    or-int/2addr v4, v7

    add-int/lit8 v9, v9, 0xd

    move v7, v10

    goto :goto_59

    :cond_69
    shl-int/2addr v7, v9

    or-int/2addr v4, v7

    move v7, v10

    :cond_6c
    add-int/lit8 v9, v7, 0x1

    invoke-virtual {v1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-lt v7, v6, :cond_8b

    and-int/lit16 v7, v7, 0x1fff

    const/16 v10, 0xd

    :goto_78
    add-int/lit8 v11, v9, 0x1

    invoke-virtual {v1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-lt v9, v6, :cond_88

    and-int/lit16 v9, v9, 0x1fff

    shl-int/2addr v9, v10

    or-int/2addr v7, v9

    add-int/lit8 v10, v10, 0xd

    move v9, v11

    goto :goto_78

    :cond_88
    shl-int/2addr v9, v10

    or-int/2addr v7, v9

    move v9, v11

    :cond_8b
    add-int/lit8 v10, v9, 0x1

    invoke-virtual {v1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-lt v9, v6, :cond_aa

    and-int/lit16 v9, v9, 0x1fff

    const/16 v11, 0xd

    :goto_97
    add-int/lit8 v12, v10, 0x1

    invoke-virtual {v1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-lt v10, v6, :cond_a7

    and-int/lit16 v10, v10, 0x1fff

    shl-int/2addr v10, v11

    or-int/2addr v9, v10

    add-int/lit8 v11, v11, 0xd

    move v10, v12

    goto :goto_97

    :cond_a7
    shl-int/2addr v10, v11

    or-int/2addr v9, v10

    move v10, v12

    :cond_aa
    add-int/lit8 v11, v10, 0x1

    invoke-virtual {v1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-lt v10, v6, :cond_c9

    and-int/lit16 v10, v10, 0x1fff

    const/16 v12, 0xd

    :goto_b6
    add-int/lit8 v13, v11, 0x1

    invoke-virtual {v1, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-lt v11, v6, :cond_c6

    and-int/lit16 v11, v11, 0x1fff

    shl-int/2addr v11, v12

    or-int/2addr v10, v11

    add-int/lit8 v12, v12, 0xd

    move v11, v13

    goto :goto_b6

    :cond_c6
    shl-int/2addr v11, v12

    or-int/2addr v10, v11

    move v11, v13

    :cond_c9
    add-int/lit8 v12, v11, 0x1

    invoke-virtual {v1, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-lt v11, v6, :cond_e8

    and-int/lit16 v11, v11, 0x1fff

    const/16 v13, 0xd

    :goto_d5
    add-int/lit8 v14, v12, 0x1

    invoke-virtual {v1, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-lt v12, v6, :cond_e5

    and-int/lit16 v12, v12, 0x1fff

    shl-int/2addr v12, v13

    or-int/2addr v11, v12

    add-int/lit8 v13, v13, 0xd

    move v12, v14

    goto :goto_d5

    :cond_e5
    shl-int/2addr v12, v13

    or-int/2addr v11, v12

    move v12, v14

    :cond_e8
    add-int/lit8 v13, v12, 0x1

    invoke-virtual {v1, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-lt v12, v6, :cond_107

    and-int/lit16 v12, v12, 0x1fff

    const/16 v14, 0xd

    :goto_f4
    add-int/lit8 v15, v13, 0x1

    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-lt v13, v6, :cond_104

    and-int/lit16 v13, v13, 0x1fff

    shl-int/2addr v13, v14

    or-int/2addr v12, v13

    add-int/lit8 v14, v14, 0xd

    move v13, v15

    goto :goto_f4

    :cond_104
    shl-int/2addr v13, v14

    or-int/2addr v12, v13

    move v13, v15

    :cond_107
    add-int/lit8 v14, v13, 0x1

    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-lt v13, v6, :cond_128

    and-int/lit16 v13, v13, 0x1fff

    const/16 v15, 0xd

    :goto_113
    add-int/lit8 v16, v14, 0x1

    invoke-virtual {v1, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-lt v14, v6, :cond_124

    and-int/lit16 v14, v14, 0x1fff

    shl-int/2addr v14, v15

    or-int/2addr v13, v14

    add-int/lit8 v15, v15, 0xd

    move/from16 v14, v16

    goto :goto_113

    :cond_124
    shl-int/2addr v14, v15

    or-int/2addr v13, v14

    move/from16 v14, v16

    :cond_128
    add-int/lit8 v15, v14, 0x1

    invoke-virtual {v1, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-lt v14, v6, :cond_14b

    and-int/lit16 v14, v14, 0x1fff

    const/16 v16, 0xd

    :goto_134
    add-int/lit8 v17, v15, 0x1

    invoke-virtual {v1, v15}, Ljava/lang/String;->charAt(I)C

    move-result v15

    if-lt v15, v6, :cond_146

    and-int/lit16 v15, v15, 0x1fff

    shl-int v15, v15, v16

    or-int/2addr v14, v15

    add-int/lit8 v16, v16, 0xd

    move/from16 v15, v17

    goto :goto_134

    :cond_146
    shl-int v15, v15, v16

    or-int/2addr v14, v15

    move/from16 v15, v17

    :cond_14b
    add-int v16, v14, v12

    add-int v13, v16, v13

    new-array v13, v13, [I

    mul-int/lit8 v16, v4, 0x2

    add-int v16, v16, v7

    move v7, v12

    move v12, v9

    move v9, v7

    move-object v7, v13

    move v13, v10

    move/from16 v10, v16

    move-object/from16 v16, v7

    move v7, v4

    move/from16 v17, v14

    move v4, v15

    :goto_162
    sget-object v14, Lcom/google/protobuf/e0;->r:Lsun/misc/Unsafe;

    iget-object v15, v0, Lcom/google/protobuf/o0;->c:[Ljava/lang/Object;

    iget-object v3, v0, Lcom/google/protobuf/o0;->a:Lcom/google/protobuf/MessageLite;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const/16 v19, 0x1

    mul-int/lit8 v5, v11, 0x3

    new-array v5, v5, [I

    mul-int/lit8 v11, v11, 0x2

    new-array v11, v11, [Ljava/lang/Object;

    add-int v9, v17, v9

    move/from16 v23, v9

    move/from16 v22, v17

    const/16 v20, 0x0

    const/16 v21, 0x0

    :goto_180
    if-ge v4, v2, :cond_3e3

    add-int/lit8 v24, v4, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-lt v4, v6, :cond_1a8

    and-int/lit16 v4, v4, 0x1fff

    move/from16 v8, v24

    const/16 v24, 0xd

    :goto_190
    add-int/lit8 v25, v8, 0x1

    invoke-virtual {v1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v6, :cond_1a2

    and-int/lit16 v8, v8, 0x1fff

    shl-int v8, v8, v24

    or-int/2addr v4, v8

    add-int/lit8 v24, v24, 0xd

    move/from16 v8, v25

    goto :goto_190

    :cond_1a2
    shl-int v8, v8, v24

    or-int/2addr v4, v8

    move/from16 v8, v25

    goto :goto_1aa

    :cond_1a8
    move/from16 v8, v24

    :goto_1aa
    add-int/lit8 v24, v8, 0x1

    invoke-virtual {v1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v6, :cond_1d7

    and-int/lit16 v8, v8, 0x1fff

    move/from16 v6, v24

    const/16 v24, 0xd

    :goto_1b8
    add-int/lit8 v26, v6, 0x1

    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    move/from16 v27, v2

    const v2, 0xd800

    if-lt v6, v2, :cond_1d1

    and-int/lit16 v2, v6, 0x1fff

    shl-int v2, v2, v24

    or-int/2addr v8, v2

    add-int/lit8 v24, v24, 0xd

    move/from16 v6, v26

    move/from16 v2, v27

    goto :goto_1b8

    :cond_1d1
    shl-int v2, v6, v24

    or-int/2addr v8, v2

    move/from16 v2, v26

    goto :goto_1db

    :cond_1d7
    move/from16 v27, v2

    move/from16 v2, v24

    :goto_1db
    and-int/lit16 v6, v8, 0xff

    move/from16 v24, v4

    and-int/lit16 v4, v8, 0x400

    if-eqz v4, :cond_1e9

    add-int/lit8 v4, v20, 0x1

    aput v21, v16, v20

    move/from16 v20, v4

    :cond_1e9
    const/16 v4, 0x33

    move-object/from16 v29, v5

    if-lt v6, v4, :cond_29a

    add-int/lit8 v4, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const v5, 0xd800

    if-lt v2, v5, :cond_218

    and-int/lit16 v2, v2, 0x1fff

    const/16 v30, 0xd

    :goto_1fe
    add-int/lit8 v31, v4, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-lt v4, v5, :cond_213

    and-int/lit16 v4, v4, 0x1fff

    shl-int v4, v4, v30

    or-int/2addr v2, v4

    add-int/lit8 v30, v30, 0xd

    move/from16 v4, v31

    const v5, 0xd800

    goto :goto_1fe

    :cond_213
    shl-int v4, v4, v30

    or-int/2addr v2, v4

    move/from16 v4, v31

    :cond_218
    add-int/lit8 v5, v6, -0x33

    move/from16 v30, v2

    const/16 v2, 0x9

    if-eq v5, v2, :cond_247

    const/16 v2, 0x11

    if-ne v5, v2, :cond_225

    goto :goto_247

    :cond_225
    const/16 v2, 0xc

    if-ne v5, v2, :cond_254

    invoke-virtual {v0}, Lcom/google/protobuf/o0;->getSyntax()Lcom/google/protobuf/ProtoSyntax;

    move-result-object v2

    sget-object v5, Lcom/google/protobuf/ProtoSyntax;->PROTO2:Lcom/google/protobuf/ProtoSyntax;

    invoke-virtual {v2, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_239

    and-int/lit16 v2, v8, 0x800

    if-eqz v2, :cond_254

    :cond_239
    div-int/lit8 v2, v21, 0x3

    mul-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v5, v10, 0x1

    aget-object v10, v15, v10

    aput-object v10, v11, v2

    :goto_245
    move v10, v5

    goto :goto_254

    :cond_247
    :goto_247
    div-int/lit8 v2, v21, 0x3

    mul-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v5, v10, 0x1

    aget-object v10, v15, v10

    aput-object v10, v11, v2

    goto :goto_245

    :cond_254
    :goto_254
    mul-int/lit8 v2, v30, 0x2

    aget-object v5, v15, v2

    move/from16 v26, v2

    instance-of v2, v5, Ljava/lang/reflect/Field;

    if-eqz v2, :cond_262

    check-cast v5, Ljava/lang/reflect/Field;

    :goto_260
    move v2, v4

    goto :goto_26b

    :cond_262
    check-cast v5, Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/google/protobuf/e0;->N(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    aput-object v5, v15, v26

    goto :goto_260

    :goto_26b
    invoke-virtual {v14, v5}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v4

    long-to-int v5, v4

    add-int/lit8 v4, v26, 0x1

    move/from16 v26, v2

    aget-object v2, v15, v4

    move/from16 v28, v4

    instance-of v4, v2, Ljava/lang/reflect/Field;

    if-eqz v4, :cond_281

    check-cast v2, Ljava/lang/reflect/Field;

    :goto_27e
    move/from16 v28, v5

    goto :goto_28a

    :cond_281
    check-cast v2, Ljava/lang/String;

    invoke-static {v3, v2}, Lcom/google/protobuf/e0;->N(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    aput-object v2, v15, v28

    goto :goto_27e

    :goto_28a
    invoke-virtual {v14, v2}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v4

    long-to-int v2, v4

    move/from16 v4, v26

    move/from16 v5, v28

    move/from16 v26, v7

    move v7, v10

    move-object v10, v1

    const/4 v1, 0x0

    goto/16 :goto_3a4

    :cond_29a
    add-int/lit8 v4, v10, 0x1

    aget-object v5, v15, v10

    check-cast v5, Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/google/protobuf/e0;->N(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    move/from16 v30, v4

    const/16 v4, 0x9

    if-eq v6, v4, :cond_2ae

    const/16 v4, 0x11

    if-ne v6, v4, :cond_2b2

    :cond_2ae
    move/from16 v26, v7

    goto/16 :goto_325

    :cond_2b2
    const/16 v4, 0x1b

    if-eq v6, v4, :cond_2ba

    const/16 v4, 0x31

    if-ne v6, v4, :cond_2bd

    :cond_2ba
    move/from16 v26, v7

    goto :goto_318

    :cond_2bd
    const/16 v4, 0xc

    if-eq v6, v4, :cond_2fc

    const/16 v4, 0x1e

    if-eq v6, v4, :cond_2fc

    const/16 v4, 0x2c

    if-ne v6, v4, :cond_2ca

    goto :goto_2fc

    :cond_2ca
    const/16 v4, 0x32

    if-ne v6, v4, :cond_2f9

    add-int/lit8 v4, v22, 0x1

    aput v21, v16, v22

    div-int/lit8 v22, v21, 0x3

    mul-int/lit8 v22, v22, 0x2

    add-int/lit8 v26, v10, 0x2

    aget-object v28, v15, v30

    aput-object v28, v11, v22

    move/from16 v28, v4

    and-int/lit16 v4, v8, 0x800

    if-eqz v4, :cond_2f0

    add-int/lit8 v22, v22, 0x1

    add-int/lit8 v4, v10, 0x3

    aget-object v10, v15, v26

    aput-object v10, v11, v22

    move/from16 v26, v7

    move/from16 v22, v28

    move v7, v4

    goto :goto_333

    :cond_2f0
    move/from16 v22, v26

    move/from16 v26, v7

    move/from16 v7, v22

    move/from16 v22, v28

    goto :goto_333

    :cond_2f9
    move/from16 v26, v7

    goto :goto_331

    :cond_2fc
    :goto_2fc
    invoke-virtual {v0}, Lcom/google/protobuf/o0;->getSyntax()Lcom/google/protobuf/ProtoSyntax;

    move-result-object v4

    move/from16 v26, v7

    sget-object v7, Lcom/google/protobuf/ProtoSyntax;->PROTO2:Lcom/google/protobuf/ProtoSyntax;

    if-eq v4, v7, :cond_30a

    and-int/lit16 v4, v8, 0x800

    if-eqz v4, :cond_331

    :cond_30a
    div-int/lit8 v4, v21, 0x3

    mul-int/lit8 v4, v4, 0x2

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v10, v10, 0x2

    aget-object v7, v15, v30

    aput-object v7, v11, v4

    :goto_316
    move v7, v10

    goto :goto_333

    :goto_318
    div-int/lit8 v4, v21, 0x3

    mul-int/lit8 v4, v4, 0x2

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v10, v10, 0x2

    aget-object v7, v15, v30

    aput-object v7, v11, v4

    goto :goto_316

    :goto_325
    div-int/lit8 v4, v21, 0x3

    mul-int/lit8 v4, v4, 0x2

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v7

    aput-object v7, v11, v4

    :cond_331
    :goto_331
    move/from16 v7, v30

    :goto_333
    invoke-virtual {v14, v5}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v4

    long-to-int v5, v4

    and-int/lit16 v4, v8, 0x1000

    if-eqz v4, :cond_38a

    const/16 v4, 0x11

    if-gt v6, v4, :cond_38a

    add-int/lit8 v4, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const v10, 0xd800

    if-lt v2, v10, :cond_365

    and-int/lit16 v2, v2, 0x1fff

    const/16 v25, 0xd

    :goto_34f
    add-int/lit8 v28, v4, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-lt v4, v10, :cond_361

    and-int/lit16 v4, v4, 0x1fff

    shl-int v4, v4, v25

    or-int/2addr v2, v4

    add-int/lit8 v25, v25, 0xd

    move/from16 v4, v28

    goto :goto_34f

    :cond_361
    shl-int v4, v4, v25

    or-int/2addr v2, v4

    goto :goto_367

    :cond_365
    move/from16 v28, v4

    :goto_367
    mul-int/lit8 v4, v26, 0x2

    div-int/lit8 v25, v2, 0x20

    add-int v25, v25, v4

    aget-object v4, v15, v25

    instance-of v10, v4, Ljava/lang/reflect/Field;

    if-eqz v10, :cond_379

    check-cast v4, Ljava/lang/reflect/Field;

    :goto_375
    move-object v10, v1

    move/from16 v25, v2

    goto :goto_382

    :cond_379
    check-cast v4, Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/google/protobuf/e0;->N(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    aput-object v4, v15, v25

    goto :goto_375

    :goto_382
    invoke-virtual {v14, v4}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v1

    long-to-int v2, v1

    rem-int/lit8 v1, v25, 0x20

    goto :goto_394

    :cond_38a
    move-object v10, v1

    const v1, 0xfffff

    move/from16 v28, v2

    const/4 v1, 0x0

    const v2, 0xfffff

    :goto_394
    const/16 v4, 0x12

    if-lt v6, v4, :cond_3a2

    const/16 v4, 0x31

    if-gt v6, v4, :cond_3a2

    add-int/lit8 v4, v23, 0x1

    aput v5, v16, v23

    move/from16 v23, v4

    :cond_3a2
    move/from16 v4, v28

    :goto_3a4
    add-int/lit8 v25, v21, 0x1

    aput v24, v29, v21

    add-int/lit8 v24, v21, 0x2

    move/from16 v28, v1

    and-int/lit16 v1, v8, 0x200

    if-eqz v1, :cond_3b3

    const/high16 v1, 0x20000000

    goto :goto_3b4

    :cond_3b3
    const/4 v1, 0x0

    :goto_3b4
    move/from16 v30, v1

    and-int/lit16 v1, v8, 0x100

    if-eqz v1, :cond_3bd

    const/high16 v1, 0x10000000

    goto :goto_3be

    :cond_3bd
    const/4 v1, 0x0

    :goto_3be
    or-int v1, v30, v1

    and-int/lit16 v8, v8, 0x800

    if-eqz v8, :cond_3c7

    const/high16 v8, -0x80000000

    goto :goto_3c8

    :cond_3c7
    const/4 v8, 0x0

    :goto_3c8
    or-int/2addr v1, v8

    shl-int/lit8 v6, v6, 0x14

    or-int/2addr v1, v6

    or-int/2addr v1, v5

    aput v1, v29, v25

    add-int/lit8 v21, v21, 0x3

    shl-int/lit8 v1, v28, 0x14

    or-int/2addr v1, v2

    aput v1, v29, v24

    move-object v1, v10

    move/from16 v2, v27

    move-object/from16 v5, v29

    const v6, 0xd800

    move v10, v7

    move/from16 v7, v26

    goto/16 :goto_180

    :cond_3e3
    move-object/from16 v29, v5

    new-instance v1, Lcom/google/protobuf/e0;

    iget-object v14, v0, Lcom/google/protobuf/o0;->a:Lcom/google/protobuf/MessageLite;

    invoke-virtual {v0}, Lcom/google/protobuf/o0;->getSyntax()Lcom/google/protobuf/ProtoSyntax;

    const/4 v15, 0x0

    move-object/from16 v19, p1

    move-object/from16 v20, p2

    move-object/from16 v21, p3

    move-object/from16 v22, p4

    move-object/from16 v23, p5

    move/from16 v18, v9

    move-object/from16 v10, v29

    move-object v9, v1

    invoke-direct/range {v9 .. v23}, Lcom/google/protobuf/e0;-><init>([I[Ljava/lang/Object;IILcom/google/protobuf/MessageLite;Z[IIILcom/google/protobuf/g0;Lcom/google/protobuf/v;Lcom/google/protobuf/v0;Lcom/google/protobuf/j;Lcom/google/protobuf/y;)V

    return-object v9
.end method

.method public static C(I)J
    .registers 3

    const v0, 0xfffff

    and-int/2addr p0, v0

    int-to-long v0, p0

    return-wide v0
.end method

.method public static D(Ljava/lang/Object;J)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)I"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v0, p0, p1, p2}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public static E(Ljava/lang/Object;J)J
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)J"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v0, p0, p1, p2}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    return-wide p0
.end method

.method public static N(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_b
    if-ge v2, v1, :cond_1d

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1a

    return-object v3

    :cond_1a
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_1d
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Field "

    const-string v3, " for "

    invoke-static {v2, p1, v3}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " not found. Known fields are "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static T(I)I
    .registers 2

    const/high16 v0, 0xff00000

    and-int/2addr p0, v0

    ushr-int/lit8 p0, p0, 0x14

    return p0
.end method

.method public static X(ILjava/lang/Object;Lcom/google/protobuf/Writer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_e

    check-cast p1, Ljava/lang/String;

    check-cast p2, Lcom/google/protobuf/g;

    iget-object p2, p2, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, p0, p1}, Lcom/google/protobuf/CodedOutputStream;->writeString(ILjava/lang/String;)V

    return-void

    :cond_e
    check-cast p1, Lcom/google/protobuf/ByteString;

    check-cast p2, Lcom/google/protobuf/g;

    invoke-virtual {p2, p0, p1}, Lcom/google/protobuf/g;->a(ILcom/google/protobuf/ByteString;)V

    return-void
.end method

.method public static k(Ljava/lang/Object;)V
    .registers 4

    invoke-static {p0}, Lcom/google/protobuf/e0;->t(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Mutating immutable message: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static l([BIILcom/google/protobuf/WireFormat$FieldType;Ljava/lang/Class;Lcom/google/protobuf/c$b;)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/e0$a;->a:[I

    invoke-virtual {p3}, Ljava/lang/Enum;->ordinal()I

    move-result p3

    aget p3, v0, p3

    packed-switch p3, :pswitch_data_d0

    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "unsupported field type."

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_13
    invoke-static {p0, p1, p5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result p1

    iget p2, p5, Lcom/google/protobuf/c$b;->a:I

    if-ltz p2, :cond_2c

    if-nez p2, :cond_22

    const-string p0, ""

    iput-object p0, p5, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    return p1

    :cond_22
    sget-object p3, Lcom/google/protobuf/y0;->a:Lcom/google/protobuf/y0$b;

    invoke-virtual {p3, p1, p0, p2}, Lcom/google/protobuf/y0$b;->a(I[BI)Ljava/lang/String;

    move-result-object p0

    iput-object p0, p5, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    add-int/2addr p1, p2

    return p1

    :cond_2c
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    :pswitch_31
    invoke-static {p0, p1, p5}, Lcom/google/protobuf/c;->t([BILcom/google/protobuf/c$b;)I

    move-result p0

    iget-wide p1, p5, Lcom/google/protobuf/c$b;->b:J

    invoke-static {p1, p2}, Lcom/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p5, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    return p0

    :pswitch_42
    invoke-static {p0, p1, p5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result p0

    iget p1, p5, Lcom/google/protobuf/c$b;->a:I

    invoke-static {p1}, Lcom/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p5, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    return p0

    :pswitch_53
    sget-object p3, Lcom/google/protobuf/m0;->c:Lcom/google/protobuf/m0;

    invoke-virtual {p3, p4}, Lcom/google/protobuf/m0;->a(Ljava/lang/Class;)Lcom/google/protobuf/r0;

    move-result-object p3

    invoke-static {p3, p0, p1, p2, p5}, Lcom/google/protobuf/c;->e(Lcom/google/protobuf/r0;[BIILcom/google/protobuf/c$b;)I

    move-result p0

    return p0

    :pswitch_5e
    invoke-static {p0, p1, p5}, Lcom/google/protobuf/c;->t([BILcom/google/protobuf/c$b;)I

    move-result p0

    iget-wide p1, p5, Lcom/google/protobuf/c$b;->b:J

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p5, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    return p0

    :pswitch_6b
    invoke-static {p0, p1, p5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result p0

    iget p1, p5, Lcom/google/protobuf/c$b;->a:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p5, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    return p0

    :pswitch_78
    invoke-static {p1, p0}, Lcom/google/protobuf/c;->b(I[B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    iput-object p0, p5, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x4

    return p1

    :pswitch_89
    invoke-static {p1, p0}, Lcom/google/protobuf/c;->c(I[B)J

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    iput-object p0, p5, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x8

    return p1

    :pswitch_96
    invoke-static {p1, p0}, Lcom/google/protobuf/c;->b(I[B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    iput-object p0, p5, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x4

    return p1

    :pswitch_a3
    invoke-static {p1, p0}, Lcom/google/protobuf/c;->c(I[B)J

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    iput-object p0, p5, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x8

    return p1

    :pswitch_b4
    invoke-static {p0, p1, p5}, Lcom/google/protobuf/c;->a([BILcom/google/protobuf/c$b;)I

    move-result p0

    return p0

    :pswitch_b9
    invoke-static {p0, p1, p5}, Lcom/google/protobuf/c;->t([BILcom/google/protobuf/c$b;)I

    move-result p0

    iget-wide p1, p5, Lcom/google/protobuf/c$b;->b:J

    const-wide/16 p3, 0x0

    cmp-long v0, p1, p3

    if-eqz v0, :cond_c7

    const/4 p1, 0x1

    goto :goto_c8

    :cond_c7
    const/4 p1, 0x0

    :goto_c8
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p5, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    return p0

    nop

    :pswitch_data_d0
    .packed-switch 0x1
        :pswitch_b9
        :pswitch_b4
        :pswitch_a3
        :pswitch_96
        :pswitch_96
        :pswitch_89
        :pswitch_89
        :pswitch_78
        :pswitch_6b
        :pswitch_6b
        :pswitch_6b
        :pswitch_5e
        :pswitch_5e
        :pswitch_53
        :pswitch_42
        :pswitch_31
        :pswitch_13
    .end packed-switch
.end method

.method public static q(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;
    .registers 3

    check-cast p0, Lcom/google/protobuf/GeneratedMessageLite;

    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite;->unknownFields:Lcom/google/protobuf/UnknownFieldSetLite;

    invoke-static {}, Lcom/google/protobuf/UnknownFieldSetLite;->getDefaultInstance()Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v1

    if-ne v0, v1, :cond_10

    invoke-static {}, Lcom/google/protobuf/UnknownFieldSetLite;->newInstance()Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    iput-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite;->unknownFields:Lcom/google/protobuf/UnknownFieldSetLite;

    :cond_10
    return-object v0
.end method

.method public static t(Ljava/lang/Object;)Z
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    instance-of v0, p0, Lcom/google/protobuf/GeneratedMessageLite;

    if-eqz v0, :cond_f

    check-cast p0, Lcom/google/protobuf/GeneratedMessageLite;

    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result p0

    return p0

    :cond_f
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public final F(Ljava/lang/Object;[BIIIJLcom/google/protobuf/c$b;)I
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(TT;[BIIIJ",
            "Lcom/google/protobuf/c$b;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-wide/from16 v0, p6

    move-object/from16 v5, p8

    sget-object v2, Lcom/google/protobuf/e0;->r:Lsun/misc/Unsafe;

    move/from16 v3, p5

    invoke-virtual {p0, v3}, Lcom/google/protobuf/e0;->o(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, p1, v0, v1}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    iget-object v6, p0, Lcom/google/protobuf/e0;->p:Lcom/google/protobuf/y;

    invoke-interface {v6, v4}, Lcom/google/protobuf/y;->h(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_23

    invoke-interface {v6}, Lcom/google/protobuf/y;->f()Lcom/google/protobuf/MapFieldLite;

    move-result-object v7

    invoke-interface {v6, v7, v4}, Lcom/google/protobuf/y;->a(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/protobuf/MapFieldLite;

    invoke-virtual {v2, p1, v0, v1, v7}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object v4, v7

    :cond_23
    invoke-interface {v6, v3}, Lcom/google/protobuf/y;->b(Ljava/lang/Object;)Lcom/google/protobuf/MapEntryLite$b;

    move-result-object p1

    invoke-interface {v6, v4}, Lcom/google/protobuf/y;->c(Ljava/lang/Object;)Lcom/google/protobuf/MapFieldLite;

    move-result-object v6

    invoke-static {p2, p3, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v0

    iget v1, v5, Lcom/google/protobuf/c$b;->a:I

    if-ltz v1, :cond_94

    sub-int v2, p4, v0

    if-gt v1, v2, :cond_94

    add-int v7, v0, v1

    iget-object v1, p1, Lcom/google/protobuf/MapEntryLite$b;->b:Ljava/lang/Object;

    iget-object v8, p1, Lcom/google/protobuf/MapEntryLite$b;->d:Ljava/lang/Object;

    move-object v9, v1

    move-object v10, v8

    :goto_3f
    if-ge v0, v7, :cond_89

    add-int/lit8 v1, v0, 0x1

    aget-byte v0, p2, v0

    if-gez v0, :cond_4d

    invoke-static {v0, p2, v1, v5}, Lcom/google/protobuf/c;->q(I[BILcom/google/protobuf/c$b;)I

    move-result v1

    iget v0, v5, Lcom/google/protobuf/c$b;->a:I

    :cond_4d
    ushr-int/lit8 v2, v0, 0x3

    and-int/lit8 v3, v0, 0x7

    const/4 v4, 0x1

    if-eq v2, v4, :cond_70

    const/4 v4, 0x2

    if-eq v2, v4, :cond_58

    goto :goto_84

    :cond_58
    iget-object v2, p1, Lcom/google/protobuf/MapEntryLite$b;->c:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v2}, Lcom/google/protobuf/WireFormat$FieldType;->getWireType()I

    move-result v2

    if-ne v3, v2, :cond_84

    iget-object v3, p1, Lcom/google/protobuf/MapEntryLite$b;->c:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    move-object v0, p2

    move v2, p4

    invoke-static/range {v0 .. v5}, Lcom/google/protobuf/e0;->l([BIILcom/google/protobuf/WireFormat$FieldType;Ljava/lang/Class;Lcom/google/protobuf/c$b;)I

    move-result v1

    iget-object v10, v5, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    :goto_6e
    move v0, v1

    goto :goto_3f

    :cond_70
    iget-object v2, p1, Lcom/google/protobuf/MapEntryLite$b;->a:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v2}, Lcom/google/protobuf/WireFormat$FieldType;->getWireType()I

    move-result v2

    if-ne v3, v2, :cond_84

    iget-object v3, p1, Lcom/google/protobuf/MapEntryLite$b;->a:Lcom/google/protobuf/WireFormat$FieldType;

    const/4 v4, 0x0

    move-object v0, p2

    move v2, p4

    invoke-static/range {v0 .. v5}, Lcom/google/protobuf/e0;->l([BIILcom/google/protobuf/WireFormat$FieldType;Ljava/lang/Class;Lcom/google/protobuf/c$b;)I

    move-result v1

    iget-object v9, v5, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    goto :goto_6e

    :cond_84
    :goto_84
    invoke-static {v0, p2, v1, p4, v5}, Lcom/google/protobuf/c;->w(I[BIILcom/google/protobuf/c$b;)I

    move-result v0

    goto :goto_3f

    :cond_89
    if-ne v0, v7, :cond_8f

    invoke-interface {v6, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v7

    :cond_8f
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1

    :cond_94
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1
.end method

.method public final G(Ljava/lang/Object;[BIIILcom/google/protobuf/c$b;)I
    .registers 37
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;[BIII",
            "Lcom/google/protobuf/c$b;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move/from16 v15, p5

    move-object/from16 v5, p6

    iget-object v9, v5, Lcom/google/protobuf/c$b;->d:Lcom/google/protobuf/ExtensionRegistryLite;

    invoke-static {v1}, Lcom/google/protobuf/e0;->k(Ljava/lang/Object;)V

    sget-object v10, Lcom/google/protobuf/e0;->r:Lsun/misc/Unsafe;

    move/from16 v3, p3

    const/4 v6, -0x1

    const/4 v7, 0x0

    const v8, 0xfffff

    const/4 v14, 0x0

    const/16 v16, 0x0

    :goto_1d
    if-ge v3, v4, :cond_85d

    const v17, 0xfffff

    add-int/lit8 v11, v3, 0x1

    aget-byte v3, v2, v3

    if-gez v3, :cond_2e

    invoke-static {v3, v2, v11, v5}, Lcom/google/protobuf/c;->q(I[BILcom/google/protobuf/c$b;)I

    move-result v11

    iget v3, v5, Lcom/google/protobuf/c$b;->a:I

    :cond_2e
    move/from16 v28, v11

    move v11, v3

    move/from16 v3, v28

    ushr-int/lit8 v13, v11, 0x3

    move/from16 v16, v7

    and-int/lit8 v7, v11, 0x7

    iget v12, v0, Lcom/google/protobuf/e0;->d:I

    iget v2, v0, Lcom/google/protobuf/e0;->c:I

    move/from16 p3, v3

    const/4 v3, 0x3

    if-le v13, v6, :cond_51

    div-int/lit8 v6, v16, 0x3

    if-lt v13, v2, :cond_4d

    if-gt v13, v12, :cond_4d

    invoke-virtual {v0, v13, v6}, Lcom/google/protobuf/e0;->Q(II)I

    move-result v2

    goto :goto_4e

    :cond_4d
    const/4 v2, -0x1

    :goto_4e
    const/4 v12, 0x0

    :goto_4f
    const/4 v6, -0x1

    goto :goto_5e

    :cond_51
    if-lt v13, v2, :cond_5b

    if-gt v13, v12, :cond_5b

    const/4 v12, 0x0

    invoke-virtual {v0, v13, v12}, Lcom/google/protobuf/e0;->Q(II)I

    move-result v2

    goto :goto_4f

    :cond_5b
    const/4 v12, 0x0

    const/4 v2, -0x1

    goto :goto_4f

    :goto_5e
    if-ne v2, v6, :cond_73

    move/from16 v2, p3

    move/from16 v17, v8

    move-object/from16 v26, v9

    move-object/from16 v27, v10

    move v9, v13

    const/4 v7, 0x0

    const/16 v18, -0x1

    const/16 v19, 0x0

    move-object v8, v0

    move-object v10, v1

    move v0, v11

    goto/16 :goto_53c

    :cond_73
    add-int/lit8 v16, v2, 0x1

    iget-object v6, v0, Lcom/google/protobuf/e0;->a:[I

    aget v12, v6, v16

    invoke-static {v12}, Lcom/google/protobuf/e0;->T(I)I

    move-result v3

    and-int v4, v12, v17

    int-to-long v4, v4

    move-wide/from16 v20, v4

    const/16 v4, 0x11

    if-gt v3, v4, :cond_418

    add-int/lit8 v4, v2, 0x2

    aget v4, v6, v4

    ushr-int/lit8 v6, v4, 0x14

    const/4 v5, 0x1

    shl-int v23, v5, v6

    and-int v4, v4, v17

    if-eq v4, v8, :cond_ae

    const v6, 0xfffff

    if-eq v8, v6, :cond_9f

    int-to-long v5, v8

    invoke-virtual {v10, v1, v5, v6, v14}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    const v6, 0xfffff

    :cond_9f
    if-ne v4, v6, :cond_a4

    move v5, v7

    const/4 v6, 0x0

    goto :goto_aa

    :cond_a4
    move v5, v7

    int-to-long v6, v4

    invoke-virtual {v10, v1, v6, v7}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v6

    :goto_aa
    move v14, v4

    move/from16 v25, v6

    goto :goto_b2

    :cond_ae
    move v5, v7

    move/from16 v25, v14

    move v14, v8

    :goto_b2
    const/4 v4, 0x5

    packed-switch v3, :pswitch_data_8ae

    move/from16 v12, p3

    move-object/from16 v8, p6

    move-object v7, v10

    move/from16 v16, v11

    const/16 v18, -0x1

    const v24, 0xfffff

    :goto_c2
    move-object/from16 v10, p2

    move v11, v2

    goto/16 :goto_405

    :pswitch_c7
    move v7, v5

    const/4 v3, 0x3

    if-ne v7, v3, :cond_102

    invoke-virtual {v0, v2, v1}, Lcom/google/protobuf/e0;->y(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    shl-int/lit8 v4, v13, 0x3

    or-int/lit8 v7, v4, 0x4

    move-object v4, v3

    invoke-virtual {v0, v2}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v3

    move/from16 v5, p3

    move/from16 v6, p4

    move-object/from16 v8, p6

    move v12, v2

    move-object v2, v4

    const/16 v18, -0x1

    const v24, 0xfffff

    move-object/from16 v4, p2

    invoke-static/range {v2 .. v8}, Lcom/google/protobuf/c;->u(Ljava/lang/Object;Lcom/google/protobuf/r0;[BIIILcom/google/protobuf/c$b;)I

    move-result v3

    move-object/from16 v28, v4

    move-object v4, v2

    move-object v2, v8

    move-object/from16 v8, v28

    invoke-virtual {v0, v12, v1, v4}, Lcom/google/protobuf/e0;->R(ILjava/lang/Object;Ljava/lang/Object;)V

    or-int v4, v25, v23

    move-object v5, v2

    move-object v2, v8

    move/from16 v16, v11

    move v7, v12

    :goto_fb
    move v6, v13

    :goto_fc
    move v8, v14

    move v14, v4

    :goto_fe
    move/from16 v4, p4

    goto/16 :goto_1d

    :cond_102
    const/16 v18, -0x1

    const v24, 0xfffff

    move/from16 v12, p3

    move-object/from16 v8, p6

    move-object v7, v10

    move/from16 v16, v11

    goto :goto_c2

    :pswitch_10f
    move-object/from16 v8, p2

    move/from16 v3, p3

    move v12, v2

    move v7, v5

    const/16 v18, -0x1

    const v24, 0xfffff

    move-object/from16 v2, p6

    if-nez v7, :cond_146

    invoke-static {v8, v3, v2}, Lcom/google/protobuf/c;->t([BILcom/google/protobuf/c$b;)I

    move-result v7

    iget-wide v3, v2, Lcom/google/protobuf/c$b;->b:J

    invoke-static {v3, v4}, Lcom/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v5

    move-object v3, v2

    move-object v2, v1

    move-object v1, v10

    move-object v10, v3

    move-wide/from16 v3, v20

    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    move-object/from16 v28, v2

    move-object v2, v1

    move-object/from16 v1, v28

    or-int v3, v25, v23

    move/from16 v4, p4

    move-object v5, v10

    move/from16 v16, v11

    move v6, v13

    move-object v10, v2

    move-object v2, v8

    move v8, v14

    move v14, v3

    move v3, v7

    move v7, v12

    goto/16 :goto_1d

    :cond_146
    move-object/from16 v28, v10

    move-object v10, v2

    move-object/from16 v2, v28

    :cond_14b
    move-object v7, v10

    move-object v10, v8

    move-object v8, v7

    move-object v7, v2

    move/from16 v16, v11

    move v11, v12

    move v12, v3

    goto/16 :goto_405

    :pswitch_155
    move-object/from16 v8, p2

    move/from16 v3, p3

    move v12, v2

    move v7, v5

    move-object v2, v10

    move-wide/from16 v5, v20

    const/16 v18, -0x1

    const v24, 0xfffff

    move-object/from16 v10, p6

    if-nez v7, :cond_14b

    invoke-static {v8, v3, v10}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v3

    iget v4, v10, Lcom/google/protobuf/c$b;->a:I

    invoke-static {v4}, Lcom/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v4

    invoke-virtual {v2, v1, v5, v6, v4}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    or-int v4, v25, v23

    move-object v5, v10

    move/from16 v16, v11

    move v7, v12

    move v6, v13

    move-object v10, v2

    move-object v2, v8

    goto/16 :goto_fc

    :pswitch_17f
    move-object/from16 v8, p2

    move/from16 v3, p3

    move v4, v2

    move v7, v5

    move-object v2, v10

    move-wide/from16 v5, v20

    const/16 v18, -0x1

    const v24, 0xfffff

    move-object/from16 v10, p6

    if-nez v7, :cond_1dc

    invoke-static {v8, v3, v10}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v3

    iget v7, v10, Lcom/google/protobuf/c$b;->a:I

    move/from16 p3, v3

    invoke-virtual {v0, v4}, Lcom/google/protobuf/e0;->n(I)Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v3

    const/high16 v16, -0x80000000

    and-int v12, v12, v16

    if-eqz v12, :cond_1c8

    if-eqz v3, :cond_1c8

    invoke-interface {v3, v7}, Lcom/google/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v3

    if-eqz v3, :cond_1ac

    goto :goto_1c8

    :cond_1ac
    invoke-static {v1}, Lcom/google/protobuf/e0;->q(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v3

    int-to-long v5, v7

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v3, v11, v5}, Lcom/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    move/from16 v3, p3

    move v7, v4

    move-object v5, v10

    move/from16 v16, v11

    move v6, v13

    move/from16 v4, p4

    move-object v10, v2

    move-object v2, v8

    move v8, v14

    move/from16 v14, v25

    goto/16 :goto_1d

    :cond_1c8
    :goto_1c8
    invoke-virtual {v2, v1, v5, v6, v7}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    or-int v3, v25, v23

    move v7, v4

    move-object v5, v10

    move/from16 v16, v11

    move v6, v13

    move/from16 v4, p4

    move-object v10, v2

    move-object v2, v8

    move v8, v14

    move v14, v3

    move/from16 v3, p3

    goto/16 :goto_1d

    :cond_1dc
    move-object v7, v10

    move-object v10, v8

    move-object v8, v7

    move-object v7, v2

    move v12, v3

    move/from16 v16, v11

    move v11, v4

    goto/16 :goto_405

    :pswitch_1e6
    move-object/from16 v8, p2

    move/from16 v3, p3

    move v4, v2

    move v7, v5

    move-object v2, v10

    move-wide/from16 v5, v20

    const/4 v12, 0x2

    const/16 v18, -0x1

    const v24, 0xfffff

    move-object/from16 v10, p6

    if-ne v7, v12, :cond_1dc

    invoke-static {v8, v3, v10}, Lcom/google/protobuf/c;->a([BILcom/google/protobuf/c$b;)I

    move-result v3

    iget-object v7, v10, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    invoke-virtual {v2, v1, v5, v6, v7}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    or-int v5, v25, v23

    move-object v6, v10

    move-object v10, v2

    move-object v2, v8

    move v8, v14

    move v14, v5

    move-object v5, v6

    move v7, v4

    move/from16 v16, v11

    move v6, v13

    goto/16 :goto_fe

    :pswitch_210
    move-object/from16 v8, p2

    move/from16 v3, p3

    move v4, v2

    move v7, v5

    move-object v2, v10

    const/4 v12, 0x2

    const/16 v18, -0x1

    const v24, 0xfffff

    move-object/from16 v10, p6

    if-ne v7, v12, :cond_249

    move-object v5, v1

    invoke-virtual {v0, v4, v5}, Lcom/google/protobuf/e0;->y(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v6, v2

    invoke-virtual {v0, v4}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v2

    move-object v7, v10

    move-object v10, v6

    move-object v6, v7

    move v7, v4

    move v4, v3

    move-object v3, v8

    move-object v8, v5

    move/from16 v5, p4

    invoke-static/range {v1 .. v6}, Lcom/google/protobuf/c;->v(Ljava/lang/Object;Lcom/google/protobuf/r0;[BIILcom/google/protobuf/c$b;)I

    move-result v2

    move-object v4, v1

    move-object v1, v3

    move-object v3, v6

    invoke-virtual {v0, v7, v8, v4}, Lcom/google/protobuf/e0;->R(ILjava/lang/Object;Ljava/lang/Object;)V

    or-int v4, v25, v23

    :goto_240
    move-object v5, v3

    move/from16 v16, v11

    :goto_243
    move v6, v13

    move v3, v2

    move-object v2, v1

    move-object v1, v8

    goto/16 :goto_fc

    :cond_249
    move-object/from16 v28, v8

    move-object v8, v1

    move-object/from16 v1, v28

    move-object/from16 v28, v10

    move-object v10, v2

    move v2, v3

    move-object/from16 v3, v28

    move v12, v2

    move-object v7, v10

    move/from16 v16, v11

    move-object v10, v1

    move v11, v4

    :goto_25a
    move-object v1, v8

    move-object v8, v3

    goto/16 :goto_405

    :pswitch_25e
    move v3, v2

    move/from16 v2, p3

    move/from16 p3, v3

    move-object/from16 v3, p6

    move-object v8, v1

    move v7, v5

    move-wide/from16 v5, v20

    const/4 v4, 0x2

    const/16 v18, -0x1

    const v24, 0xfffff

    move-object/from16 v1, p2

    if-ne v7, v4, :cond_2a4

    const/high16 v4, 0x20000000

    and-int/2addr v4, v12

    if-eqz v4, :cond_296

    invoke-static {v1, v2, v3}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v2

    iget v4, v3, Lcom/google/protobuf/c$b;->a:I

    if-ltz v4, :cond_291

    if-nez v4, :cond_287

    const-string v4, ""

    iput-object v4, v3, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    goto :goto_29a

    :cond_287
    sget-object v7, Lcom/google/protobuf/y0;->a:Lcom/google/protobuf/y0$b;

    invoke-virtual {v7, v2, v1, v4}, Lcom/google/protobuf/y0$b;->a(I[BI)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v3, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    add-int/2addr v2, v4

    goto :goto_29a

    :cond_291
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1

    :cond_296
    invoke-static {v1, v2, v3}, Lcom/google/protobuf/c;->o([BILcom/google/protobuf/c$b;)I

    move-result v2

    :goto_29a
    iget-object v4, v3, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    invoke-virtual {v10, v8, v5, v6, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    or-int v4, v25, v23

    move/from16 v7, p3

    goto :goto_240

    :cond_2a4
    move v12, v2

    move-object v7, v10

    move/from16 v16, v11

    move/from16 v11, p3

    :goto_2aa
    move-object v10, v1

    goto :goto_25a

    :pswitch_2ac
    move v3, v2

    move/from16 v2, p3

    move/from16 p3, v3

    move-object/from16 v3, p6

    move-object v8, v1

    move v7, v5

    move-wide/from16 v5, v20

    const/16 v18, -0x1

    const v24, 0xfffff

    move-object/from16 v1, p2

    if-nez v7, :cond_2dd

    invoke-static {v1, v2, v3}, Lcom/google/protobuf/c;->t([BILcom/google/protobuf/c$b;)I

    move-result v2

    move/from16 v16, v11

    iget-wide v11, v3, Lcom/google/protobuf/c$b;->b:J

    const-wide/16 v20, 0x0

    cmp-long v4, v11, v20

    if-eqz v4, :cond_2d0

    const/4 v4, 0x1

    goto :goto_2d1

    :cond_2d0
    const/4 v4, 0x0

    :goto_2d1
    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, v8, v5, v6, v4}, Lcom/google/protobuf/x0$e;->o(Ljava/lang/Object;JZ)V

    or-int v4, v25, v23

    move/from16 v7, p3

    move-object v5, v3

    goto/16 :goto_243

    :cond_2dd
    move/from16 v16, v11

    move/from16 v11, p3

    :cond_2e1
    move v12, v2

    move-object v7, v10

    goto :goto_2aa

    :pswitch_2e4
    move-object/from16 v3, p6

    move-object v8, v1

    move v7, v5

    move/from16 v16, v11

    move-wide/from16 v5, v20

    const/16 v18, -0x1

    const v24, 0xfffff

    move-object/from16 v1, p2

    move v11, v2

    move/from16 v2, p3

    if-ne v7, v4, :cond_2e1

    invoke-static {v2, v1}, Lcom/google/protobuf/c;->b(I[B)I

    move-result v4

    invoke-virtual {v10, v8, v5, v6, v4}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    add-int/lit8 v2, v2, 0x4

    or-int v4, v25, v23

    move-object v5, v3

    move v7, v11

    goto/16 :goto_243

    :pswitch_307
    move-object/from16 v3, p6

    move-object v8, v1

    move v7, v5

    move/from16 v16, v11

    move-wide/from16 v5, v20

    const/4 v4, 0x1

    const/16 v18, -0x1

    const v24, 0xfffff

    move-object/from16 v1, p2

    move v11, v2

    move/from16 v2, p3

    if-ne v7, v4, :cond_33d

    move-wide/from16 v20, v5

    invoke-static {v2, v1}, Lcom/google/protobuf/c;->c(I[B)J

    move-result-wide v5

    move-object v4, v10

    move-object v10, v1

    move-object v1, v4

    move v12, v2

    move-object v2, v8

    move-object v8, v3

    move-wide/from16 v3, v20

    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    move-object/from16 v28, v2

    move-object v2, v1

    move-object/from16 v1, v28

    add-int/lit8 v3, v12, 0x8

    :goto_334
    or-int v4, v25, v23

    move-object v5, v10

    move-object v10, v2

    move-object v2, v5

    move-object v5, v8

    move v7, v11

    goto/16 :goto_fb

    :cond_33d
    move v12, v2

    move-object v2, v10

    move-object v10, v1

    move-object v1, v8

    move-object v8, v3

    :cond_342
    move-object v7, v2

    goto/16 :goto_405

    :pswitch_345
    move/from16 v12, p3

    move-object/from16 v8, p6

    move v7, v5

    move/from16 v16, v11

    move-wide/from16 v3, v20

    const/16 v18, -0x1

    const v24, 0xfffff

    move v11, v2

    move-object v2, v10

    move-object/from16 v10, p2

    if-nez v7, :cond_342

    invoke-static {v10, v12, v8}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v5

    iget v6, v8, Lcom/google/protobuf/c$b;->a:I

    invoke-virtual {v2, v1, v3, v4, v6}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    or-int v3, v25, v23

    move-object v4, v10

    move-object v10, v2

    move-object v2, v4

    move v4, v14

    move v14, v3

    move v3, v5

    move-object v5, v8

    move v8, v4

    move/from16 v4, p4

    move v7, v11

    move v6, v13

    goto/16 :goto_1d

    :pswitch_372
    move/from16 v12, p3

    move-object/from16 v8, p6

    move v7, v5

    move/from16 v16, v11

    move-wide/from16 v3, v20

    const/16 v18, -0x1

    const v24, 0xfffff

    move v11, v2

    move-object v2, v10

    move-object/from16 v10, p2

    if-nez v7, :cond_342

    invoke-static {v10, v12, v8}, Lcom/google/protobuf/c;->t([BILcom/google/protobuf/c$b;)I

    move-result v7

    iget-wide v5, v8, Lcom/google/protobuf/c$b;->b:J

    move-object/from16 v28, v2

    move-object v2, v1

    move-object/from16 v1, v28

    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    move-object/from16 v28, v2

    move-object v2, v1

    move-object/from16 v1, v28

    or-int v3, v25, v23

    move-object v4, v10

    move-object v10, v2

    move-object v2, v4

    move/from16 v4, p4

    move-object v5, v8

    move v6, v13

    move v8, v14

    move v14, v3

    move v3, v7

    :goto_3a5
    move v7, v11

    goto/16 :goto_1d

    :pswitch_3a8
    move/from16 v12, p3

    move-object/from16 v8, p6

    move v7, v5

    move/from16 v16, v11

    move-wide/from16 v5, v20

    const/16 v18, -0x1

    const v24, 0xfffff

    move v11, v2

    move-object v2, v10

    move-object/from16 v10, p2

    if-ne v7, v4, :cond_342

    invoke-static {v12, v10}, Lcom/google/protobuf/c;->b(I[B)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, v1, v5, v6, v3}, Lcom/google/protobuf/x0$e;->s(Ljava/lang/Object;JF)V

    add-int/lit8 v3, v12, 0x4

    goto/16 :goto_334

    :pswitch_3cd
    move/from16 v12, p3

    move-object/from16 v8, p6

    move v7, v5

    move/from16 v16, v11

    move-wide/from16 v5, v20

    const/4 v4, 0x1

    const/16 v18, -0x1

    const v24, 0xfffff

    move v11, v2

    move-object v2, v10

    move-object/from16 v10, p2

    if-ne v7, v4, :cond_342

    invoke-static {v12, v10}, Lcom/google/protobuf/c;->c(I[B)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v3

    sget-object v1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    move-wide/from16 v28, v5

    move-wide v5, v3

    move-wide/from16 v3, v28

    move-object v7, v2

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v6}, Lcom/google/protobuf/x0$e;->r(Ljava/lang/Object;JD)V

    move-object v1, v2

    add-int/lit8 v3, v12, 0x8

    or-int v2, v25, v23

    move/from16 v4, p4

    move-object v5, v8

    move v6, v13

    move v8, v14

    move v14, v2

    move-object v2, v10

    move-object v10, v7

    goto :goto_3a5

    :goto_405
    move-object v8, v0

    move-object v10, v1

    move-object/from16 v27, v7

    move-object/from16 v26, v9

    move v7, v11

    move v2, v12

    move v9, v13

    move/from16 v17, v14

    move/from16 v0, v16

    move/from16 v14, v25

    const/16 v19, 0x0

    goto/16 :goto_53c

    :cond_418
    move/from16 v16, v11

    move-wide/from16 v5, v20

    const/16 v18, -0x1

    const v24, 0xfffff

    move v11, v2

    move-object v2, v10

    move-object/from16 v10, p2

    const/16 v4, 0x1b

    if-ne v3, v4, :cond_479

    const/4 v4, 0x2

    if-ne v7, v4, :cond_46a

    invoke-virtual {v2, v1, v5, v6}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/protobuf/Internal$ProtobufList;

    invoke-interface {v3}, Lcom/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v4

    if-nez v4, :cond_44a

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_441

    const/16 v4, 0xa

    goto :goto_443

    :cond_441
    mul-int/lit8 v4, v4, 0x2

    :goto_443
    invoke-interface {v3, v4}, Lcom/google/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v3

    invoke-virtual {v2, v1, v5, v6, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :cond_44a
    move-object v6, v3

    invoke-virtual {v0, v11}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v1

    move/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v7, p6

    move-object v3, v10

    move-object v10, v2

    move/from16 v2, v16

    invoke-static/range {v1 .. v7}, Lcom/google/protobuf/c;->f(Lcom/google/protobuf/r0;I[BIILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/c$b;)I

    move-result v1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move-object/from16 v5, p6

    move v3, v1

    move v7, v11

    move v6, v13

    move-object/from16 v1, p1

    goto/16 :goto_1d

    :cond_46a
    move/from16 v3, p3

    move-object/from16 v27, v2

    move/from16 v17, v8

    move-object/from16 v26, v9

    move v10, v13

    move/from16 v25, v14

    const/16 v19, 0x0

    goto/16 :goto_509

    :cond_479
    move/from16 v4, p3

    move-object v10, v2

    const/16 v1, 0x31

    if-gt v3, v1, :cond_4ca

    move-object v1, v9

    move-object v2, v10

    int-to-long v9, v12

    move-wide/from16 v25, v5

    move v6, v13

    move-wide/from16 v12, v25

    move-object/from16 v26, v1

    move-object/from16 v27, v2

    move/from16 v17, v8

    move v8, v11

    move/from16 v25, v14

    move/from16 v5, v16

    const/16 v19, 0x0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v14, p6

    move v11, v3

    move v3, v4

    move/from16 v4, p4

    invoke-virtual/range {v0 .. v14}, Lcom/google/protobuf/e0;->I(Ljava/lang/Object;[BIIIIIIJIJLcom/google/protobuf/c$b;)I

    move-result v7

    move v9, v6

    move v11, v8

    if-eq v7, v3, :cond_4be

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move-object/from16 v5, p6

    move v3, v7

    move v6, v9

    :goto_4b3
    move v7, v11

    move/from16 v8, v17

    move/from16 v14, v25

    move-object/from16 v9, v26

    :goto_4ba
    move-object/from16 v10, v27

    goto/16 :goto_1d

    :cond_4be
    move-object/from16 v8, p0

    move-object/from16 v10, p1

    move v2, v7

    move v7, v11

    move/from16 v0, v16

    :goto_4c6
    move/from16 v14, v25

    goto/16 :goto_53c

    :cond_4ca
    move/from16 v17, v8

    move-object/from16 v26, v9

    move-object/from16 v27, v10

    move v10, v13

    move/from16 v25, v14

    const/16 v19, 0x0

    move v9, v3

    move v3, v4

    const/16 v0, 0x32

    if-ne v9, v0, :cond_50d

    const/4 v4, 0x2

    if-ne v7, v4, :cond_509

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move-object/from16 v8, p6

    move-wide v6, v5

    move v5, v11

    invoke-virtual/range {v0 .. v8}, Lcom/google/protobuf/e0;->F(Ljava/lang/Object;[BIIIJLcom/google/protobuf/c$b;)I

    move-result v6

    if-eq v6, v3, :cond_4fd

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move-object/from16 v5, p6

    move v3, v6

    move v6, v10

    goto :goto_4b3

    :cond_4fd
    move-object/from16 v8, p0

    move v2, v6

    :goto_500
    move v9, v10

    move v7, v11

    move/from16 v0, v16

    move/from16 v14, v25

    move-object/from16 v10, p1

    goto :goto_53c

    :cond_509
    :goto_509
    move-object/from16 v8, p0

    move v2, v3

    goto :goto_500

    :cond_50d
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move-object/from16 v13, p6

    move v8, v12

    move v12, v11

    move-wide/from16 v28, v5

    move v6, v10

    move-wide/from16 v10, v28

    move/from16 v5, v16

    invoke-virtual/range {v0 .. v13}, Lcom/google/protobuf/e0;->H(Ljava/lang/Object;[BIIIIIIIJILcom/google/protobuf/c$b;)I

    move-result v7

    move-object v8, v0

    move-object v10, v1

    move v0, v5

    move v9, v6

    move v11, v12

    if-eq v7, v3, :cond_539

    move-object/from16 v2, p2

    move/from16 v4, p4

    move-object/from16 v5, p6

    move/from16 v16, v0

    move v3, v7

    move-object v0, v8

    move v6, v9

    move-object v1, v10

    goto/16 :goto_4b3

    :cond_539
    move v2, v7

    move v7, v11

    goto :goto_4c6

    :goto_53c
    if-ne v0, v15, :cond_54b

    if-eqz v15, :cond_54b

    move/from16 v6, p4

    move v9, v0

    move v7, v2

    :goto_544
    move/from16 v0, v17

    const v1, 0xfffff

    goto/16 :goto_86b

    :cond_54b
    iget-boolean v1, v8, Lcom/google/protobuf/e0;->f:Z

    if-eqz v1, :cond_838

    invoke-static {}, Lcom/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Lcom/google/protobuf/ExtensionRegistryLite;

    move-result-object v1

    move-object/from16 v11, v26

    if-eq v11, v1, :cond_82a

    iget-object v1, v8, Lcom/google/protobuf/e0;->e:Lcom/google/protobuf/MessageLite;

    invoke-virtual {v11, v1, v9}, Lcom/google/protobuf/ExtensionRegistryLite;->findLiteExtensionByNumber(Lcom/google/protobuf/MessageLite;I)Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    move-result-object v6

    if-nez v6, :cond_57a

    invoke-static {v10}, Lcom/google/protobuf/e0;->q(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v4

    move-object/from16 v1, p2

    move/from16 v3, p4

    move-object/from16 v5, p6

    invoke-static/range {v0 .. v5}, Lcom/google/protobuf/c;->p(I[BIILcom/google/protobuf/UnknownFieldSetLite;Lcom/google/protobuf/c$b;)I

    move-result v2

    move/from16 v16, v0

    move v4, v3

    :goto_570
    move v0, v2

    move/from16 v20, v7

    move/from16 v21, v9

    move/from16 p3, v14

    :goto_577
    move-object v2, v1

    goto/16 :goto_826

    :cond_57a
    move-object/from16 v1, p2

    move/from16 v4, p4

    move-object/from16 v5, p6

    move/from16 v16, v0

    move-object v0, v10

    check-cast v0, Lcom/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite$ExtendableMessage;->ensureExtensionsAreMutable()Lcom/google/protobuf/FieldSet;

    iget-object v12, v0, Lcom/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Lcom/google/protobuf/FieldSet;

    ushr-int/lit8 v21, v16, 0x3

    iget-object v3, v6, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    iget-boolean v13, v3, Lcom/google/protobuf/GeneratedMessageLite$b;->d:Z

    move-object/from16 v20, v0

    iget-object v0, v8, Lcom/google/protobuf/e0;->n:Lcom/google/protobuf/v0;

    if-eqz v13, :cond_693

    iget-boolean v3, v3, Lcom/google/protobuf/GeneratedMessageLite$b;->e:Z

    if-eqz v3, :cond_693

    sget-object v3, Lcom/google/protobuf/c$a;->a:[I

    invoke-virtual {v6}, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getLiteType()Lcom/google/protobuf/WireFormat$FieldType;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Enum;->ordinal()I

    move-result v13

    aget v3, v3, v13

    packed-switch v3, :pswitch_data_8d6

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Type cannot be packed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v6, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    iget-object v2, v2, Lcom/google/protobuf/GeneratedMessageLite$b;->c:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_5c1
    new-instance v3, Lcom/google/protobuf/o;

    invoke-direct {v3}, Lcom/google/protobuf/o;-><init>()V

    invoke-static {v1, v2, v3, v5}, Lcom/google/protobuf/c;->n([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/c$b;)I

    move-result v2

    iget-object v13, v6, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    iget-object v13, v13, Lcom/google/protobuf/GeneratedMessageLite$b;->a:Lcom/google/protobuf/Internal$EnumLiteMap;

    const/16 v24, 0x0

    move-object/from16 v25, v0

    move-object/from16 v22, v3

    move-object/from16 v23, v13

    invoke-static/range {v20 .. v25}, Lcom/google/protobuf/s0;->j(Ljava/lang/Object;ILjava/util/AbstractList;Lcom/google/protobuf/Internal$EnumLiteMap;Ljava/lang/Object;Lcom/google/protobuf/v0;)Ljava/lang/Object;

    move-object/from16 v0, v22

    iget-object v3, v6, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    invoke-virtual {v12, v3, v0}, Lcom/google/protobuf/FieldSet;->p(Lcom/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    goto :goto_570

    :pswitch_5e1
    new-instance v0, Lcom/google/protobuf/w;

    invoke-direct {v0}, Lcom/google/protobuf/w;-><init>()V

    invoke-static {v1, v2, v0, v5}, Lcom/google/protobuf/c;->m([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/c$b;)I

    move-result v2

    iget-object v3, v6, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    invoke-virtual {v12, v3, v0}, Lcom/google/protobuf/FieldSet;->p(Lcom/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    goto :goto_570

    :pswitch_5f0
    new-instance v0, Lcom/google/protobuf/o;

    invoke-direct {v0}, Lcom/google/protobuf/o;-><init>()V

    invoke-static {v1, v2, v0, v5}, Lcom/google/protobuf/c;->l([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/c$b;)I

    move-result v2

    iget-object v3, v6, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    invoke-virtual {v12, v3, v0}, Lcom/google/protobuf/FieldSet;->p(Lcom/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    goto/16 :goto_570

    :pswitch_600
    new-instance v0, Lcom/google/protobuf/d;

    invoke-direct {v0}, Lcom/google/protobuf/d;-><init>()V

    invoke-static {v1, v2, v0, v5}, Lcom/google/protobuf/c;->g([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/c$b;)I

    move-result v2

    iget-object v3, v6, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    invoke-virtual {v12, v3, v0}, Lcom/google/protobuf/FieldSet;->p(Lcom/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    goto/16 :goto_570

    :pswitch_610
    new-instance v0, Lcom/google/protobuf/o;

    invoke-direct {v0}, Lcom/google/protobuf/o;-><init>()V

    invoke-static {v1, v2, v0, v5}, Lcom/google/protobuf/c;->i([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/c$b;)I

    move-result v2

    iget-object v3, v6, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    invoke-virtual {v12, v3, v0}, Lcom/google/protobuf/FieldSet;->p(Lcom/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    goto/16 :goto_570

    :pswitch_620
    new-instance v0, Lcom/google/protobuf/w;

    invoke-direct {v0}, Lcom/google/protobuf/w;-><init>()V

    invoke-static {v1, v2, v0, v5}, Lcom/google/protobuf/c;->j([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/c$b;)I

    move-result v2

    iget-object v3, v6, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    invoke-virtual {v12, v3, v0}, Lcom/google/protobuf/FieldSet;->p(Lcom/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    goto/16 :goto_570

    :pswitch_630
    new-instance v0, Lcom/google/protobuf/o;

    invoke-direct {v0}, Lcom/google/protobuf/o;-><init>()V

    invoke-static {v1, v2, v0, v5}, Lcom/google/protobuf/c;->n([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/c$b;)I

    move-result v2

    iget-object v3, v6, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    invoke-virtual {v12, v3, v0}, Lcom/google/protobuf/FieldSet;->p(Lcom/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    goto/16 :goto_570

    :pswitch_640
    new-instance v0, Lcom/google/protobuf/w;

    invoke-direct {v0}, Lcom/google/protobuf/w;-><init>()V

    invoke-static {v1, v2, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v2

    iget v3, v5, Lcom/google/protobuf/c$b;->a:I

    add-int/2addr v3, v2

    :goto_64c
    if-ge v2, v3, :cond_65c

    invoke-static {v1, v2, v5}, Lcom/google/protobuf/c;->t([BILcom/google/protobuf/c$b;)I

    move-result v2

    move/from16 p3, v14

    iget-wide v13, v5, Lcom/google/protobuf/c$b;->b:J

    invoke-virtual {v0, v13, v14}, Lcom/google/protobuf/w;->addLong(J)V

    move/from16 v14, p3

    goto :goto_64c

    :cond_65c
    move/from16 p3, v14

    if-ne v2, v3, :cond_66c

    iget-object v3, v6, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    invoke-virtual {v12, v3, v0}, Lcom/google/protobuf/FieldSet;->p(Lcom/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    :goto_665
    move v0, v2

    move/from16 v20, v7

    move/from16 v21, v9

    goto/16 :goto_577

    :cond_66c
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :pswitch_671
    move/from16 p3, v14

    new-instance v0, Lcom/google/protobuf/m;

    invoke-direct {v0}, Lcom/google/protobuf/m;-><init>()V

    invoke-static {v1, v2, v0, v5}, Lcom/google/protobuf/c;->k([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/c$b;)I

    move-result v2

    iget-object v3, v6, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    invoke-virtual {v12, v3, v0}, Lcom/google/protobuf/FieldSet;->p(Lcom/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    goto :goto_665

    :pswitch_682
    move/from16 p3, v14

    new-instance v0, Lcom/google/protobuf/h;

    invoke-direct {v0}, Lcom/google/protobuf/h;-><init>()V

    invoke-static {v1, v2, v0, v5}, Lcom/google/protobuf/c;->h([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/c$b;)I

    move-result v2

    iget-object v3, v6, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    invoke-virtual {v12, v3, v0}, Lcom/google/protobuf/FieldSet;->p(Lcom/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    goto :goto_665

    :cond_693
    move-object v13, v0

    move/from16 p3, v14

    move-object/from16 v0, v20

    move/from16 v3, v21

    invoke-virtual {v6}, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getLiteType()Lcom/google/protobuf/WireFormat$FieldType;

    move-result-object v14

    move/from16 v20, v7

    sget-object v7, Lcom/google/protobuf/WireFormat$FieldType;->ENUM:Lcom/google/protobuf/WireFormat$FieldType;

    move/from16 v21, v9

    const/4 v9, 0x0

    if-ne v14, v7, :cond_6c9

    invoke-static {v1, v2, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v2

    iget-object v7, v6, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    iget-object v7, v7, Lcom/google/protobuf/GeneratedMessageLite$b;->a:Lcom/google/protobuf/Internal$EnumLiteMap;

    iget v14, v5, Lcom/google/protobuf/c$b;->a:I

    invoke-interface {v7, v14}, Lcom/google/protobuf/Internal$EnumLiteMap;->findValueByNumber(I)Lcom/google/protobuf/Internal$EnumLite;

    move-result-object v7

    if-nez v7, :cond_6bf

    iget v6, v5, Lcom/google/protobuf/c$b;->a:I

    invoke-static {v0, v3, v6, v9, v13}, Lcom/google/protobuf/s0;->m(Ljava/lang/Object;IILjava/lang/Object;Lcom/google/protobuf/v0;)Ljava/lang/Object;

    move v0, v2

    goto/16 :goto_577

    :cond_6bf
    iget v0, v5, Lcom/google/protobuf/c$b;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    :goto_6c5
    move v0, v2

    move-object v2, v1

    goto/16 :goto_815

    :cond_6c9
    sget-object v0, Lcom/google/protobuf/c$a;->a:[I

    invoke-virtual {v6}, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getLiteType()Lcom/google/protobuf/WireFormat$FieldType;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    move-result v7

    aget v0, v0, v7

    packed-switch v0, :pswitch_data_8f6

    goto :goto_6c5

    :pswitch_6d9
    sget-object v0, Lcom/google/protobuf/m0;->c:Lcom/google/protobuf/m0;

    invoke-virtual {v6}, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getMessageDefaultInstance()Lcom/google/protobuf/MessageLite;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/google/protobuf/m0;->a(Ljava/lang/Class;)Lcom/google/protobuf/r0;

    move-result-object v0

    invoke-virtual {v6}, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->isRepeated()Z

    move-result v3

    if-eqz v3, :cond_6fa

    invoke-static {v0, v1, v2, v4, v5}, Lcom/google/protobuf/c;->e(Lcom/google/protobuf/r0;[BIILcom/google/protobuf/c$b;)I

    move-result v0

    iget-object v2, v6, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    iget-object v3, v5, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    invoke-virtual {v12, v2, v3}, Lcom/google/protobuf/FieldSet;->a(Lcom/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    goto/16 :goto_577

    :cond_6fa
    iget-object v3, v6, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    invoke-virtual {v12, v3}, Lcom/google/protobuf/FieldSet;->f(Lcom/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_70b

    invoke-interface {v0}, Lcom/google/protobuf/r0;->newInstance()Ljava/lang/Object;

    move-result-object v3

    iget-object v6, v6, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    invoke-virtual {v12, v6, v3}, Lcom/google/protobuf/FieldSet;->p(Lcom/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    :cond_70b
    move-object/from16 v28, v1

    move-object v1, v0

    move-object v0, v3

    move v3, v2

    move-object/from16 v2, v28

    invoke-static/range {v0 .. v5}, Lcom/google/protobuf/c;->v(Ljava/lang/Object;Lcom/google/protobuf/r0;[BIILcom/google/protobuf/c$b;)I

    move-result v0

    move-object/from16 v2, p2

    move-object/from16 v5, p6

    goto/16 :goto_826

    :pswitch_71c
    shl-int/lit8 v0, v3, 0x3

    or-int/lit8 v4, v0, 0x4

    sget-object v0, Lcom/google/protobuf/m0;->c:Lcom/google/protobuf/m0;

    invoke-virtual {v6}, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getMessageDefaultInstance()Lcom/google/protobuf/MessageLite;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/protobuf/m0;->a(Ljava/lang/Class;)Lcom/google/protobuf/r0;

    move-result-object v0

    invoke-virtual {v6}, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->isRepeated()Z

    move-result v1

    if-eqz v1, :cond_749

    move-object/from16 v1, p2

    move/from16 v3, p4

    move-object/from16 v5, p6

    invoke-static/range {v0 .. v5}, Lcom/google/protobuf/c;->d(Lcom/google/protobuf/r0;[BIIILcom/google/protobuf/c$b;)I

    move-result v0

    iget-object v1, v6, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    iget-object v2, v5, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    invoke-virtual {v12, v1, v2}, Lcom/google/protobuf/FieldSet;->a(Lcom/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    move-object/from16 v2, p2

    goto/16 :goto_826

    :cond_749
    move-object/from16 v5, p6

    iget-object v1, v6, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    invoke-virtual {v12, v1}, Lcom/google/protobuf/FieldSet;->f(Lcom/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_75c

    invoke-interface {v0}, Lcom/google/protobuf/r0;->newInstance()Ljava/lang/Object;

    move-result-object v1

    iget-object v3, v6, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    invoke-virtual {v12, v3, v1}, Lcom/google/protobuf/FieldSet;->p(Lcom/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    :cond_75c
    move-object v3, v1

    move-object v1, v0

    move-object v0, v3

    move v3, v2

    move-object v6, v5

    move-object/from16 v2, p2

    move v5, v4

    move/from16 v4, p4

    invoke-static/range {v0 .. v6}, Lcom/google/protobuf/c;->u(Ljava/lang/Object;Lcom/google/protobuf/r0;[BIIILcom/google/protobuf/c$b;)I

    move-result v0

    move-object v5, v6

    goto/16 :goto_826

    :pswitch_76d
    move v3, v2

    move-object v2, v1

    invoke-static {v2, v3, v5}, Lcom/google/protobuf/c;->o([BILcom/google/protobuf/c$b;)I

    move-result v0

    iget-object v9, v5, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    goto/16 :goto_815

    :pswitch_777
    move v3, v2

    move-object v2, v1

    invoke-static {v2, v3, v5}, Lcom/google/protobuf/c;->a([BILcom/google/protobuf/c$b;)I

    move-result v0

    iget-object v9, v5, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    goto/16 :goto_815

    :pswitch_781
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Shouldn\'t reach here."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_789
    move v3, v2

    move-object v2, v1

    invoke-static {v2, v3, v5}, Lcom/google/protobuf/c;->t([BILcom/google/protobuf/c$b;)I

    move-result v0

    iget-wide v3, v5, Lcom/google/protobuf/c$b;->b:J

    invoke-static {v3, v4}, Lcom/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    goto/16 :goto_815

    :pswitch_79b
    move v3, v2

    move-object v2, v1

    invoke-static {v2, v3, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v0

    iget v1, v5, Lcom/google/protobuf/c$b;->a:I

    invoke-static {v1}, Lcom/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    goto/16 :goto_815

    :pswitch_7ad
    move v3, v2

    move-object v2, v1

    invoke-static {v2, v3, v5}, Lcom/google/protobuf/c;->t([BILcom/google/protobuf/c$b;)I

    move-result v0

    iget-wide v3, v5, Lcom/google/protobuf/c$b;->b:J

    const-wide/16 v13, 0x0

    cmp-long v1, v3, v13

    if-eqz v1, :cond_7bd

    const/4 v1, 0x1

    goto :goto_7be

    :cond_7bd
    const/4 v1, 0x0

    :goto_7be
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    goto :goto_815

    :pswitch_7c3
    move v3, v2

    move-object v2, v1

    invoke-static {v3, v2}, Lcom/google/protobuf/c;->b(I[B)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    :goto_7cd
    add-int/lit8 v0, v3, 0x4

    goto :goto_815

    :pswitch_7d0
    move v3, v2

    move-object v2, v1

    invoke-static {v3, v2}, Lcom/google/protobuf/c;->c(I[B)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    :goto_7da
    add-int/lit8 v0, v3, 0x8

    goto :goto_815

    :pswitch_7dd
    move v3, v2

    move-object v2, v1

    invoke-static {v2, v3, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v0

    iget v1, v5, Lcom/google/protobuf/c$b;->a:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    goto :goto_815

    :pswitch_7ea
    move v3, v2

    move-object v2, v1

    invoke-static {v2, v3, v5}, Lcom/google/protobuf/c;->t([BILcom/google/protobuf/c$b;)I

    move-result v0

    iget-wide v3, v5, Lcom/google/protobuf/c$b;->b:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    goto :goto_815

    :pswitch_7f7
    move v3, v2

    move-object v2, v1

    invoke-static {v3, v2}, Lcom/google/protobuf/c;->b(I[B)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    goto :goto_7cd

    :pswitch_806
    move v3, v2

    move-object v2, v1

    invoke-static {v3, v2}, Lcom/google/protobuf/c;->c(I[B)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    goto :goto_7da

    :goto_815
    invoke-virtual {v6}, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->isRepeated()Z

    move-result v1

    if-eqz v1, :cond_821

    iget-object v1, v6, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    invoke-virtual {v12, v1, v9}, Lcom/google/protobuf/FieldSet;->a(Lcom/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    goto :goto_826

    :cond_821
    iget-object v1, v6, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    invoke-virtual {v12, v1, v9}, Lcom/google/protobuf/FieldSet;->p(Lcom/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    :goto_826
    move/from16 v6, p4

    move v3, v0

    goto :goto_84b

    :cond_82a
    :goto_82a
    move-object/from16 v5, p6

    move/from16 v16, v0

    move v3, v2

    move/from16 v20, v7

    move/from16 v21, v9

    move/from16 p3, v14

    move-object/from16 v2, p2

    goto :goto_83b

    :cond_838
    move-object/from16 v11, v26

    goto :goto_82a

    :goto_83b
    invoke-static {v10}, Lcom/google/protobuf/e0;->q(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v4

    move-object v1, v2

    move v2, v3

    move/from16 v0, v16

    move/from16 v3, p4

    invoke-static/range {v0 .. v5}, Lcom/google/protobuf/c;->p(I[BIILcom/google/protobuf/UnknownFieldSetLite;Lcom/google/protobuf/c$b;)I

    move-result v2

    move v6, v3

    move v3, v2

    :goto_84b
    move-object/from16 v2, p2

    move/from16 v14, p3

    move-object/from16 v5, p6

    move v4, v6

    move-object v0, v8

    move-object v1, v10

    move-object v9, v11

    move/from16 v8, v17

    move/from16 v7, v20

    move/from16 v6, v21

    goto/16 :goto_4ba

    :cond_85d
    move v6, v4

    move/from16 v17, v8

    move-object/from16 v27, v10

    move/from16 v25, v14

    move-object v8, v0

    move-object v10, v1

    move v7, v3

    move/from16 v9, v16

    goto/16 :goto_544

    :goto_86b
    if-eq v0, v1, :cond_873

    int-to-long v0, v0

    move-object/from16 v2, v27

    invoke-virtual {v2, v10, v0, v1, v14}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_873
    const/4 v0, 0x0

    iget v1, v8, Lcom/google/protobuf/e0;->j:I

    move-object v3, v0

    move v11, v1

    :goto_878
    iget v0, v8, Lcom/google/protobuf/e0;->k:I

    if-ge v11, v0, :cond_890

    iget-object v0, v8, Lcom/google/protobuf/e0;->i:[I

    aget v2, v0, v11

    iget-object v4, v8, Lcom/google/protobuf/e0;->n:Lcom/google/protobuf/v0;

    move-object/from16 v5, p1

    move-object v0, v8

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->m(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/protobuf/v0;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/google/protobuf/UnknownFieldSetLite;

    add-int/lit8 v11, v11, 0x1

    goto :goto_878

    :cond_890
    move-object v0, v8

    move-object v1, v10

    if-eqz v3, :cond_899

    iget-object v2, v0, Lcom/google/protobuf/e0;->n:Lcom/google/protobuf/v0;

    invoke-virtual {v2, v1, v3}, Lcom/google/protobuf/v0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_899
    if-nez v15, :cond_8a3

    if-ne v7, v6, :cond_89e

    goto :goto_8a7

    :cond_89e
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1

    :cond_8a3
    if-gt v7, v6, :cond_8a8

    if-ne v9, v15, :cond_8a8

    :goto_8a7
    return v7

    :cond_8a8
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1

    nop

    :pswitch_data_8ae
    .packed-switch 0x0
        :pswitch_3cd
        :pswitch_3a8
        :pswitch_372
        :pswitch_372
        :pswitch_345
        :pswitch_307
        :pswitch_2e4
        :pswitch_2ac
        :pswitch_25e
        :pswitch_210
        :pswitch_1e6
        :pswitch_345
        :pswitch_17f
        :pswitch_2e4
        :pswitch_307
        :pswitch_155
        :pswitch_10f
        :pswitch_c7
    .end packed-switch

    :pswitch_data_8d6
    .packed-switch 0x1
        :pswitch_682
        :pswitch_671
        :pswitch_640
        :pswitch_640
        :pswitch_630
        :pswitch_630
        :pswitch_620
        :pswitch_620
        :pswitch_610
        :pswitch_610
        :pswitch_600
        :pswitch_5f0
        :pswitch_5e1
        :pswitch_5c1
    .end packed-switch

    :pswitch_data_8f6
    .packed-switch 0x1
        :pswitch_806
        :pswitch_7f7
        :pswitch_7ea
        :pswitch_7ea
        :pswitch_7dd
        :pswitch_7dd
        :pswitch_7d0
        :pswitch_7d0
        :pswitch_7c3
        :pswitch_7c3
        :pswitch_7ad
        :pswitch_79b
        :pswitch_789
        :pswitch_781
        :pswitch_777
        :pswitch_76d
        :pswitch_71c
        :pswitch_6d9
    .end packed-switch
.end method

.method public final H(Ljava/lang/Object;[BIIIIIIIJILcom/google/protobuf/c$b;)I
    .registers 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;[BIIIIIIIJI",
            "Lcom/google/protobuf/c$b;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move/from16 v7, p6

    move/from16 v1, p7

    move-wide/from16 v2, p10

    move/from16 v8, p12

    sget-object v4, Lcom/google/protobuf/e0;->r:Lsun/misc/Unsafe;

    add-int/lit8 v5, v8, 0x2

    iget-object v6, p0, Lcom/google/protobuf/e0;->a:[I

    aget v5, v6, v5

    const v6, 0xfffff

    and-int/2addr v5, v6

    int-to-long v5, v5

    const/4 v9, 0x5

    const/4 v10, 0x1

    const/4 v11, 0x2

    packed-switch p9, :pswitch_data_1ba

    :cond_1b
    move/from16 v0, p3

    goto/16 :goto_1b8

    :pswitch_1f
    const/4 v2, 0x3

    if-ne v1, v2, :cond_1b

    move/from16 v9, p5

    invoke-virtual {p0, v7, v8, p1}, Lcom/google/protobuf/e0;->z(IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    and-int/lit8 v1, v9, -0x8

    or-int/lit8 v5, v1, 0x4

    invoke-virtual {p0, v8}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v1

    move-object v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v6, p13

    invoke-static/range {v0 .. v6}, Lcom/google/protobuf/c;->u(Ljava/lang/Object;Lcom/google/protobuf/r0;[BIIILcom/google/protobuf/c$b;)I

    move-result v1

    invoke-virtual {p0, v7, v8, p1, v0}, Lcom/google/protobuf/e0;->S(IILjava/lang/Object;Ljava/lang/Object;)V

    return v1

    :pswitch_3f
    move/from16 v0, p3

    move-object/from16 v12, p13

    if-nez v1, :cond_1b8

    invoke-static {p2, v0, v12}, Lcom/google/protobuf/c;->t([BILcom/google/protobuf/c$b;)I

    move-result v0

    iget-wide v8, v12, Lcom/google/protobuf/c$b;->b:J

    invoke-static {v8, v9}, Lcom/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v4, p1, v2, v3, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {v4, p1, v5, v6, v7}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_5a
    move/from16 v0, p3

    move-object/from16 v12, p13

    if-nez v1, :cond_1b8

    invoke-static {p2, v0, v12}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v0

    iget v1, v12, Lcom/google/protobuf/c$b;->a:I

    invoke-static {v1}, Lcom/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v4, p1, v2, v3, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {v4, p1, v5, v6, v7}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_75
    move/from16 v0, p3

    move/from16 v9, p5

    move-object/from16 v12, p13

    if-nez v1, :cond_1b8

    invoke-static {p2, v0, v12}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v0

    iget v1, v12, Lcom/google/protobuf/c$b;->a:I

    invoke-virtual {p0, v8}, Lcom/google/protobuf/e0;->n(I)Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v8

    if-eqz v8, :cond_9d

    invoke-interface {v8, v1}, Lcom/google/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v8

    if-eqz v8, :cond_90

    goto :goto_9d

    :cond_90
    invoke-static {p1}, Lcom/google/protobuf/e0;->q(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object p1

    int-to-long v1, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p1, v9, v1}, Lcom/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    return v0

    :cond_9d
    :goto_9d
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v4, p1, v2, v3, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {v4, p1, v5, v6, v7}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_a8
    move/from16 v0, p3

    move-object/from16 v12, p13

    if-ne v1, v11, :cond_1b8

    invoke-static {p2, v0, v12}, Lcom/google/protobuf/c;->a([BILcom/google/protobuf/c$b;)I

    move-result v0

    iget-object v1, v12, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    invoke-virtual {v4, p1, v2, v3, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {v4, p1, v5, v6, v7}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_bb
    move/from16 v0, p3

    move-object/from16 v12, p13

    if-ne v1, v11, :cond_1b8

    invoke-virtual {p0, v7, v8, p1}, Lcom/google/protobuf/e0;->z(IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v8}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v1

    move-object v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move-object v5, v12

    invoke-static/range {v0 .. v5}, Lcom/google/protobuf/c;->v(Ljava/lang/Object;Lcom/google/protobuf/r0;[BIILcom/google/protobuf/c$b;)I

    move-result v1

    invoke-virtual {p0, v7, v8, p1, v0}, Lcom/google/protobuf/e0;->S(IILjava/lang/Object;Ljava/lang/Object;)V

    return v1

    :pswitch_d7
    move/from16 v0, p3

    move-object/from16 v12, p13

    if-ne v1, v11, :cond_1b8

    invoke-static {p2, v0, v12}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v0

    iget v1, v12, Lcom/google/protobuf/c$b;->a:I

    if-nez v1, :cond_eb

    const-string v1, ""

    invoke-virtual {v4, p1, v2, v3, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_10c

    :cond_eb
    const/high16 v9, 0x20000000

    and-int v9, p8, v9

    if-eqz v9, :cond_101

    add-int v9, v0, v1

    sget-object v10, Lcom/google/protobuf/y0;->a:Lcom/google/protobuf/y0$b;

    invoke-virtual {v10, v0, p2, v9}, Lcom/google/protobuf/y0$b;->g(I[BI)Z

    move-result v9

    if-eqz v9, :cond_fc

    goto :goto_101

    :cond_fc
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1

    :cond_101
    :goto_101
    new-instance v9, Ljava/lang/String;

    sget-object v10, Lcom/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v9, p2, v0, v1, v10}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v4, p1, v2, v3, v9}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/2addr v0, v1

    :goto_10c
    invoke-virtual {v4, p1, v5, v6, v7}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_110
    move/from16 v0, p3

    move-object/from16 v12, p13

    if-nez v1, :cond_1b8

    invoke-static {p2, v0, v12}, Lcom/google/protobuf/c;->t([BILcom/google/protobuf/c$b;)I

    move-result v0

    iget-wide v8, v12, Lcom/google/protobuf/c$b;->b:J

    const-wide/16 v11, 0x0

    cmp-long v1, v8, v11

    if-eqz v1, :cond_123

    goto :goto_124

    :cond_123
    const/4 v10, 0x0

    :goto_124
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v4, p1, v2, v3, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {v4, p1, v5, v6, v7}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_12f
    move/from16 v0, p3

    if-ne v1, v9, :cond_1b8

    invoke-static {v0, p2}, Lcom/google/protobuf/c;->b(I[B)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v4, p1, v2, v3, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x4

    invoke-virtual {v4, p1, v5, v6, v7}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_144
    move/from16 v0, p3

    if-ne v1, v10, :cond_1b8

    invoke-static {v0, p2}, Lcom/google/protobuf/c;->c(I[B)J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v4, p1, v2, v3, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x8

    invoke-virtual {v4, p1, v5, v6, v7}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_159
    move/from16 v0, p3

    move-object/from16 v12, p13

    if-nez v1, :cond_1b8

    invoke-static {p2, v0, v12}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v0

    iget v1, v12, Lcom/google/protobuf/c$b;->a:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v4, p1, v2, v3, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {v4, p1, v5, v6, v7}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_170
    move/from16 v0, p3

    move-object/from16 v12, p13

    if-nez v1, :cond_1b8

    invoke-static {p2, v0, v12}, Lcom/google/protobuf/c;->t([BILcom/google/protobuf/c$b;)I

    move-result v0

    iget-wide v8, v12, Lcom/google/protobuf/c$b;->b:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v4, p1, v2, v3, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {v4, p1, v5, v6, v7}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_187
    move/from16 v0, p3

    if-ne v1, v9, :cond_1b8

    invoke-static {v0, p2}, Lcom/google/protobuf/c;->b(I[B)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v4, p1, v2, v3, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x4

    invoke-virtual {v4, p1, v5, v6, v7}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    return v0

    :pswitch_1a0
    move/from16 v0, p3

    if-ne v1, v10, :cond_1b8

    invoke-static {v0, p2}, Lcom/google/protobuf/c;->c(I[B)J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v4, p1, v2, v3, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x8

    invoke-virtual {v4, p1, v5, v6, v7}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_1b8
    :goto_1b8
    return v0

    nop

    :pswitch_data_1ba
    .packed-switch 0x33
        :pswitch_1a0
        :pswitch_187
        :pswitch_170
        :pswitch_170
        :pswitch_159
        :pswitch_144
        :pswitch_12f
        :pswitch_110
        :pswitch_d7
        :pswitch_bb
        :pswitch_a8
        :pswitch_159
        :pswitch_75
        :pswitch_12f
        :pswitch_144
        :pswitch_5a
        :pswitch_3f
        :pswitch_1f
    .end packed-switch
.end method

.method public final I(Ljava/lang/Object;[BIIIIIIJIJLcom/google/protobuf/c$b;)I
    .registers 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;[BIIIIIIJIJ",
            "Lcom/google/protobuf/c$b;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move/from16 v0, p5

    move/from16 v1, p7

    move/from16 v6, p8

    move-wide/from16 v2, p12

    sget-object v4, Lcom/google/protobuf/e0;->r:Lsun/misc/Unsafe;

    invoke-virtual {v4, p1, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/protobuf/Internal$ProtobufList;

    invoke-interface {v5}, Lcom/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v7

    const/4 v8, 0x2

    if-nez v7, :cond_29

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v7

    if-nez v7, :cond_20

    const/16 v7, 0xa

    goto :goto_22

    :cond_20
    mul-int/lit8 v7, v7, 0x2

    :goto_22
    invoke-interface {v5, v7}, Lcom/google/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v5

    invoke-virtual {v4, p1, v2, v3, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :cond_29
    move-object v4, v5

    const/4 v2, 0x5

    const-wide/16 v9, 0x0

    const/4 v3, 0x1

    packed-switch p11, :pswitch_data_3e2

    :cond_31
    move v7, p3

    goto/16 :goto_3e1

    :pswitch_34
    const/4 p1, 0x3

    if-ne v1, p1, :cond_31

    invoke-virtual {p0, v6}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object p1

    and-int/lit8 v1, v0, -0x8

    or-int/lit8 v1, v1, 0x4

    move-object/from16 p6, p1

    move-object/from16 p7, p2

    move/from16 p8, p3

    move/from16 p9, p4

    move-object/from16 p11, p14

    move/from16 p10, v1

    invoke-static/range {p6 .. p11}, Lcom/google/protobuf/c;->d(Lcom/google/protobuf/r0;[BIIILcom/google/protobuf/c$b;)I

    move-result p1

    move-object/from16 v2, p6

    move/from16 v3, p9

    move/from16 v6, p10

    move-object/from16 v5, p11

    iget-object v7, v5, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_5c
    if-ge p1, v3, :cond_80

    invoke-static {p2, p1, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v7

    iget v8, v5, Lcom/google/protobuf/c$b;->a:I

    if-eq v0, v8, :cond_67

    goto :goto_80

    :cond_67
    move-object/from16 p7, p2

    move-object/from16 p6, v2

    move/from16 p9, v3

    move-object/from16 p11, v5

    move/from16 p10, v6

    move/from16 p8, v7

    invoke-static/range {p6 .. p11}, Lcom/google/protobuf/c;->d(Lcom/google/protobuf/r0;[BIIILcom/google/protobuf/c$b;)I

    move-result p1

    move-object/from16 v1, p6

    iget-object v7, v5, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v2, v1

    goto :goto_5c

    :cond_80
    :goto_80
    return p1

    :pswitch_81
    move v7, p3

    move/from16 v3, p4

    move-object/from16 v5, p14

    if-ne v1, v8, :cond_8d

    invoke-static {p2, p3, v4, v5}, Lcom/google/protobuf/c;->m([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/c$b;)I

    move-result p1

    return p1

    :cond_8d
    if-nez v1, :cond_3e1

    check-cast v4, Lcom/google/protobuf/w;

    invoke-static {p2, p3, v5}, Lcom/google/protobuf/c;->t([BILcom/google/protobuf/c$b;)I

    move-result p1

    iget-wide v6, v5, Lcom/google/protobuf/c$b;->b:J

    invoke-static {v6, v7}, Lcom/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Lcom/google/protobuf/w;->addLong(J)V

    :goto_9e
    if-ge p1, v3, :cond_b7

    invoke-static {p2, p1, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v1

    iget v6, v5, Lcom/google/protobuf/c$b;->a:I

    if-eq v0, v6, :cond_a9

    goto :goto_b7

    :cond_a9
    invoke-static {p2, v1, v5}, Lcom/google/protobuf/c;->t([BILcom/google/protobuf/c$b;)I

    move-result p1

    iget-wide v6, v5, Lcom/google/protobuf/c$b;->b:J

    invoke-static {v6, v7}, Lcom/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Lcom/google/protobuf/w;->addLong(J)V

    goto :goto_9e

    :cond_b7
    :goto_b7
    return p1

    :pswitch_b8
    move v7, p3

    move/from16 v3, p4

    move-object/from16 v5, p14

    if-ne v1, v8, :cond_c4

    invoke-static {p2, p3, v4, v5}, Lcom/google/protobuf/c;->l([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/c$b;)I

    move-result p1

    return p1

    :cond_c4
    if-nez v1, :cond_3e1

    check-cast v4, Lcom/google/protobuf/o;

    invoke-static {p2, p3, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result p1

    iget v1, v5, Lcom/google/protobuf/c$b;->a:I

    invoke-static {v1}, Lcom/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v1

    invoke-virtual {v4, v1}, Lcom/google/protobuf/o;->addInt(I)V

    :goto_d5
    if-ge p1, v3, :cond_ee

    invoke-static {p2, p1, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v1

    iget v6, v5, Lcom/google/protobuf/c$b;->a:I

    if-eq v0, v6, :cond_e0

    goto :goto_ee

    :cond_e0
    invoke-static {p2, v1, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result p1

    iget v1, v5, Lcom/google/protobuf/c$b;->a:I

    invoke-static {v1}, Lcom/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v1

    invoke-virtual {v4, v1}, Lcom/google/protobuf/o;->addInt(I)V

    goto :goto_d5

    :cond_ee
    :goto_ee
    return p1

    :pswitch_ef
    move v7, p3

    move/from16 v3, p4

    move-object/from16 v5, p14

    if-ne v1, v8, :cond_fb

    invoke-static {p2, p3, v4, v5}, Lcom/google/protobuf/c;->n([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/c$b;)I

    move-result v0

    goto :goto_103

    :cond_fb
    if-nez v1, :cond_3e1

    move-object v1, p2

    move v2, v7

    invoke-static/range {v0 .. v5}, Lcom/google/protobuf/c;->s(I[BIILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/c$b;)I

    move-result v0

    :goto_103
    invoke-virtual {p0, v6}, Lcom/google/protobuf/e0;->n(I)Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v1

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/google/protobuf/e0;->n:Lcom/google/protobuf/v0;

    move-object/from16 p7, p1

    move/from16 p8, p6

    move-object/from16 p10, v1

    move-object/from16 p11, v2

    move-object/from16 p12, v3

    move-object/from16 p9, v4

    invoke-static/range {p7 .. p12}, Lcom/google/protobuf/s0;->k(Ljava/lang/Object;ILjava/util/List;Lcom/google/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Lcom/google/protobuf/v0;)Ljava/lang/Object;

    return v0

    :pswitch_11a
    move v2, p3

    move/from16 v3, p4

    move-object/from16 v5, p14

    if-ne v1, v8, :cond_179

    invoke-static {p2, p3, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v1

    iget v2, v5, Lcom/google/protobuf/c$b;->a:I

    if-ltz v2, :cond_174

    array-length v6, p2

    sub-int/2addr v6, v1

    if-gt v2, v6, :cond_16f

    if-nez v2, :cond_135

    sget-object v2, Lcom/google/protobuf/ByteString;->EMPTY:Lcom/google/protobuf/ByteString;

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13d

    :cond_135
    invoke-static {p2, v1, v2}, Lcom/google/protobuf/ByteString;->copyFrom([BII)Lcom/google/protobuf/ByteString;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_13c
    add-int/2addr v1, v2

    :goto_13d
    if-ge v1, v3, :cond_16e

    invoke-static {p2, v1, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v2

    iget v6, v5, Lcom/google/protobuf/c$b;->a:I

    if-eq v0, v6, :cond_148

    goto :goto_16e

    :cond_148
    invoke-static {p2, v2, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v1

    iget v2, v5, Lcom/google/protobuf/c$b;->a:I

    if-ltz v2, :cond_169

    array-length v6, p2

    sub-int/2addr v6, v1

    if-gt v2, v6, :cond_164

    if-nez v2, :cond_15c

    sget-object v2, Lcom/google/protobuf/ByteString;->EMPTY:Lcom/google/protobuf/ByteString;

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13d

    :cond_15c
    invoke-static {p2, v1, v2}, Lcom/google/protobuf/ByteString;->copyFrom([BII)Lcom/google/protobuf/ByteString;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13c

    :cond_164
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1

    :cond_169
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1

    :cond_16e
    :goto_16e
    return v1

    :cond_16f
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1

    :cond_174
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1

    :cond_179
    move v7, v2

    goto/16 :goto_3e1

    :pswitch_17c
    move v2, p3

    move/from16 v3, p4

    move-object/from16 v5, p14

    if-ne v1, v8, :cond_179

    invoke-virtual {p0, v6}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v1

    move-object/from16 p8, p2

    move/from16 p7, v0

    move-object/from16 p6, v1

    move/from16 p9, v2

    move/from16 p10, v3

    move-object/from16 p11, v4

    move-object/from16 p12, v5

    invoke-static/range {p6 .. p12}, Lcom/google/protobuf/c;->f(Lcom/google/protobuf/r0;I[BIILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/c$b;)I

    move-result p1

    return p1

    :pswitch_19a
    move v7, p3

    move-object/from16 v5, p14

    move-object v6, v4

    move v4, v0

    move/from16 v0, p4

    if-ne v1, v8, :cond_3e1

    const-wide/32 v1, 0x20000000

    and-long v1, p9, v1

    const-string v3, ""

    cmp-long v8, v1, v9

    if-nez v8, :cond_1f6

    invoke-static {p2, p3, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v1

    iget v2, v5, Lcom/google/protobuf/c$b;->a:I

    if-ltz v2, :cond_1f1

    if-nez v2, :cond_1bc

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1c7

    :cond_1bc
    new-instance v7, Ljava/lang/String;

    sget-object v8, Lcom/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v7, p2, v1, v2, v8}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1c6
    add-int/2addr v1, v2

    :goto_1c7
    if-ge v1, v0, :cond_1f0

    invoke-static {p2, v1, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v2

    iget v7, v5, Lcom/google/protobuf/c$b;->a:I

    if-eq v4, v7, :cond_1d2

    goto :goto_1f0

    :cond_1d2
    invoke-static {p2, v2, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v1

    iget v2, v5, Lcom/google/protobuf/c$b;->a:I

    if-ltz v2, :cond_1eb

    if-nez v2, :cond_1e0

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1c7

    :cond_1e0
    new-instance v7, Ljava/lang/String;

    sget-object v8, Lcom/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v7, p2, v1, v2, v8}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1c6

    :cond_1eb
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1

    :cond_1f0
    :goto_1f0
    return v1

    :cond_1f1
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1

    :cond_1f6
    invoke-static {p2, p3, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v1

    iget v2, v5, Lcom/google/protobuf/c$b;->a:I

    if-ltz v2, :cond_257

    if-nez v2, :cond_204

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_219

    :cond_204
    add-int v7, v1, v2

    sget-object v8, Lcom/google/protobuf/y0;->a:Lcom/google/protobuf/y0$b;

    invoke-virtual {v8, v1, p2, v7}, Lcom/google/protobuf/y0$b;->g(I[BI)Z

    move-result v8

    if-eqz v8, :cond_252

    new-instance v8, Ljava/lang/String;

    sget-object v9, Lcom/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v8, p2, v1, v2, v9}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_218
    move v1, v7

    :goto_219
    if-ge v1, v0, :cond_251

    invoke-static {p2, v1, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v2

    iget v7, v5, Lcom/google/protobuf/c$b;->a:I

    if-eq v4, v7, :cond_224

    goto :goto_251

    :cond_224
    invoke-static {p2, v2, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v1

    iget v2, v5, Lcom/google/protobuf/c$b;->a:I

    if-ltz v2, :cond_24c

    if-nez v2, :cond_232

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_219

    :cond_232
    add-int v7, v1, v2

    sget-object v8, Lcom/google/protobuf/y0;->a:Lcom/google/protobuf/y0$b;

    invoke-virtual {v8, v1, p2, v7}, Lcom/google/protobuf/y0$b;->g(I[BI)Z

    move-result v8

    if-eqz v8, :cond_247

    new-instance v8, Ljava/lang/String;

    sget-object v9, Lcom/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v8, p2, v1, v2, v9}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_218

    :cond_247
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1

    :cond_24c
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1

    :cond_251
    :goto_251
    return v1

    :cond_252
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1

    :cond_257
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1

    :pswitch_25c
    move v7, p3

    move-object/from16 v5, p14

    move-object v6, v4

    move v4, v0

    move/from16 v0, p4

    if-ne v1, v8, :cond_26a

    invoke-static {p2, p3, v6, v5}, Lcom/google/protobuf/c;->g([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/c$b;)I

    move-result p1

    return p1

    :cond_26a
    if-nez v1, :cond_3e1

    move-object v1, v6

    check-cast v1, Lcom/google/protobuf/d;

    invoke-static {p2, p3, v5}, Lcom/google/protobuf/c;->t([BILcom/google/protobuf/c$b;)I

    move-result v2

    iget-wide v6, v5, Lcom/google/protobuf/c$b;->b:J

    const/4 v8, 0x0

    cmp-long v11, v6, v9

    if-eqz v11, :cond_27c

    const/4 v6, 0x1

    goto :goto_27d

    :cond_27c
    const/4 v6, 0x0

    :goto_27d
    invoke-virtual {v1, v6}, Lcom/google/protobuf/d;->addBoolean(Z)V

    :goto_280
    if-ge v2, v0, :cond_29c

    invoke-static {p2, v2, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v6

    iget v7, v5, Lcom/google/protobuf/c$b;->a:I

    if-eq v4, v7, :cond_28b

    goto :goto_29c

    :cond_28b
    invoke-static {p2, v6, v5}, Lcom/google/protobuf/c;->t([BILcom/google/protobuf/c$b;)I

    move-result v2

    iget-wide v6, v5, Lcom/google/protobuf/c$b;->b:J

    cmp-long v11, v6, v9

    if-eqz v11, :cond_297

    const/4 v6, 0x1

    goto :goto_298

    :cond_297
    const/4 v6, 0x0

    :goto_298
    invoke-virtual {v1, v6}, Lcom/google/protobuf/d;->addBoolean(Z)V

    goto :goto_280

    :cond_29c
    :goto_29c
    return v2

    :pswitch_29d
    move v7, p3

    move-object/from16 v5, p14

    move-object v6, v4

    move v4, v0

    move/from16 v0, p4

    if-ne v1, v8, :cond_2ab

    invoke-static {p2, p3, v6, v5}, Lcom/google/protobuf/c;->i([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/c$b;)I

    move-result p1

    return p1

    :cond_2ab
    if-ne v1, v2, :cond_3e1

    move-object v1, v6

    check-cast v1, Lcom/google/protobuf/o;

    invoke-static {p3, p2}, Lcom/google/protobuf/c;->b(I[B)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/google/protobuf/o;->addInt(I)V

    add-int/lit8 v2, v7, 0x4

    :goto_2b9
    if-ge v2, v0, :cond_2ce

    invoke-static {p2, v2, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v3

    iget v6, v5, Lcom/google/protobuf/c$b;->a:I

    if-eq v4, v6, :cond_2c4

    goto :goto_2ce

    :cond_2c4
    invoke-static {v3, p2}, Lcom/google/protobuf/c;->b(I[B)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/google/protobuf/o;->addInt(I)V

    add-int/lit8 v2, v3, 0x4

    goto :goto_2b9

    :cond_2ce
    :goto_2ce
    return v2

    :pswitch_2cf
    move v7, p3

    move-object/from16 v5, p14

    move-object v6, v4

    move v4, v0

    move/from16 v0, p4

    if-ne v1, v8, :cond_2dd

    invoke-static {p2, p3, v6, v5}, Lcom/google/protobuf/c;->j([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/c$b;)I

    move-result p1

    return p1

    :cond_2dd
    if-ne v1, v3, :cond_3e1

    move-object v1, v6

    check-cast v1, Lcom/google/protobuf/w;

    invoke-static {p3, p2}, Lcom/google/protobuf/c;->c(I[B)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/google/protobuf/w;->addLong(J)V

    add-int/lit8 v2, v7, 0x8

    :goto_2eb
    if-ge v2, v0, :cond_300

    invoke-static {p2, v2, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v3

    iget v6, v5, Lcom/google/protobuf/c$b;->a:I

    if-eq v4, v6, :cond_2f6

    goto :goto_300

    :cond_2f6
    invoke-static {v3, p2}, Lcom/google/protobuf/c;->c(I[B)J

    move-result-wide v6

    invoke-virtual {v1, v6, v7}, Lcom/google/protobuf/w;->addLong(J)V

    add-int/lit8 v2, v3, 0x8

    goto :goto_2eb

    :cond_300
    :goto_300
    return v2

    :pswitch_301
    move v7, p3

    move-object/from16 v5, p14

    move-object v6, v4

    move v4, v0

    move/from16 v0, p4

    if-ne v1, v8, :cond_30f

    invoke-static {p2, p3, v6, v5}, Lcom/google/protobuf/c;->n([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/c$b;)I

    move-result p1

    return p1

    :cond_30f
    if-nez v1, :cond_3e1

    move-object/from16 p7, p2

    move/from16 p9, v0

    move/from16 p6, v4

    move-object/from16 p11, v5

    move-object/from16 p10, v6

    move/from16 p8, v7

    invoke-static/range {p6 .. p11}, Lcom/google/protobuf/c;->s(I[BIILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/c$b;)I

    move-result p1

    return p1

    :pswitch_322
    move v7, p3

    move-object/from16 v5, p14

    move-object v6, v4

    move v4, v0

    move/from16 v0, p4

    if-ne v1, v8, :cond_349

    move-object v4, v6

    check-cast v4, Lcom/google/protobuf/w;

    invoke-static {p2, p3, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v0

    iget v1, v5, Lcom/google/protobuf/c$b;->a:I

    add-int/2addr v1, v0

    :goto_335
    if-ge v0, v1, :cond_341

    invoke-static {p2, v0, v5}, Lcom/google/protobuf/c;->t([BILcom/google/protobuf/c$b;)I

    move-result v0

    iget-wide v2, v5, Lcom/google/protobuf/c$b;->b:J

    invoke-virtual {v4, v2, v3}, Lcom/google/protobuf/w;->addLong(J)V

    goto :goto_335

    :cond_341
    if-ne v0, v1, :cond_344

    return v0

    :cond_344
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1

    :cond_349
    if-nez v1, :cond_3e1

    move-object v1, v6

    check-cast v1, Lcom/google/protobuf/w;

    invoke-static {p2, p3, v5}, Lcom/google/protobuf/c;->t([BILcom/google/protobuf/c$b;)I

    move-result v2

    iget-wide v6, v5, Lcom/google/protobuf/c$b;->b:J

    invoke-virtual {v1, v6, v7}, Lcom/google/protobuf/w;->addLong(J)V

    :goto_357
    if-ge v2, v0, :cond_36c

    invoke-static {p2, v2, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v3

    iget v6, v5, Lcom/google/protobuf/c$b;->a:I

    if-eq v4, v6, :cond_362

    goto :goto_36c

    :cond_362
    invoke-static {p2, v3, v5}, Lcom/google/protobuf/c;->t([BILcom/google/protobuf/c$b;)I

    move-result v2

    iget-wide v6, v5, Lcom/google/protobuf/c$b;->b:J

    invoke-virtual {v1, v6, v7}, Lcom/google/protobuf/w;->addLong(J)V

    goto :goto_357

    :cond_36c
    :goto_36c
    return v2

    :pswitch_36d
    move v7, p3

    move-object/from16 v5, p14

    move-object v6, v4

    move v4, v0

    move/from16 v0, p4

    if-ne v1, v8, :cond_37b

    invoke-static {p2, p3, v6, v5}, Lcom/google/protobuf/c;->k([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/c$b;)I

    move-result p1

    return p1

    :cond_37b
    if-ne v1, v2, :cond_3e1

    move-object v1, v6

    check-cast v1, Lcom/google/protobuf/m;

    invoke-static {p3, p2}, Lcom/google/protobuf/c;->b(I[B)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/google/protobuf/m;->addFloat(F)V

    add-int/lit8 v2, v7, 0x4

    :goto_38d
    if-ge v2, v0, :cond_3a6

    invoke-static {p2, v2, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v3

    iget v6, v5, Lcom/google/protobuf/c$b;->a:I

    if-eq v4, v6, :cond_398

    goto :goto_3a6

    :cond_398
    invoke-static {v3, p2}, Lcom/google/protobuf/c;->b(I[B)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/google/protobuf/m;->addFloat(F)V

    add-int/lit8 v2, v3, 0x4

    goto :goto_38d

    :cond_3a6
    :goto_3a6
    return v2

    :pswitch_3a7
    move v7, p3

    move-object/from16 v5, p14

    move-object v6, v4

    move v4, v0

    move/from16 v0, p4

    if-ne v1, v8, :cond_3b5

    invoke-static {p2, p3, v6, v5}, Lcom/google/protobuf/c;->h([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/c$b;)I

    move-result p1

    return p1

    :cond_3b5
    if-ne v1, v3, :cond_3e1

    move-object v1, v6

    check-cast v1, Lcom/google/protobuf/h;

    invoke-static {p3, p2}, Lcom/google/protobuf/c;->c(I[B)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/google/protobuf/h;->addDouble(D)V

    add-int/lit8 v2, v7, 0x8

    :goto_3c7
    if-ge v2, v0, :cond_3e0

    invoke-static {p2, v2, v5}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v3

    iget v6, v5, Lcom/google/protobuf/c$b;->a:I

    if-eq v4, v6, :cond_3d2

    goto :goto_3e0

    :cond_3d2
    invoke-static {v3, p2}, Lcom/google/protobuf/c;->c(I[B)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v6

    invoke-virtual {v1, v6, v7}, Lcom/google/protobuf/h;->addDouble(D)V

    add-int/lit8 v2, v3, 0x8

    goto :goto_3c7

    :cond_3e0
    :goto_3e0
    return v2

    :cond_3e1
    :goto_3e1
    return v7

    :pswitch_data_3e2
    .packed-switch 0x12
        :pswitch_3a7
        :pswitch_36d
        :pswitch_322
        :pswitch_322
        :pswitch_301
        :pswitch_2cf
        :pswitch_29d
        :pswitch_25c
        :pswitch_19a
        :pswitch_17c
        :pswitch_11a
        :pswitch_301
        :pswitch_ef
        :pswitch_29d
        :pswitch_2cf
        :pswitch_b8
        :pswitch_81
        :pswitch_3a7
        :pswitch_36d
        :pswitch_322
        :pswitch_322
        :pswitch_301
        :pswitch_2cf
        :pswitch_29d
        :pswitch_25c
        :pswitch_301
        :pswitch_ef
        :pswitch_29d
        :pswitch_2cf
        :pswitch_b8
        :pswitch_81
        :pswitch_34
    .end packed-switch
.end method

.method public final J(Ljava/lang/Object;JLcom/google/protobuf/f;Lcom/google/protobuf/r0;Lcom/google/protobuf/ExtensionRegistryLite;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/protobuf/e0;->m:Lcom/google/protobuf/v;

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object p1

    iget-object p2, p4, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    iget p3, p4, Lcom/google/protobuf/f;->b:I

    invoke-static {p3}, Lcom/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p3

    const/4 v0, 0x3

    if-ne p3, v0, :cond_34

    iget p3, p4, Lcom/google/protobuf/f;->b:I

    :cond_13
    invoke-interface {p5}, Lcom/google/protobuf/r0;->newInstance()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p4, v0, p5, p6}, Lcom/google/protobuf/f;->b(Ljava/lang/Object;Lcom/google/protobuf/r0;Lcom/google/protobuf/ExtensionRegistryLite;)V

    invoke-interface {p5, v0}, Lcom/google/protobuf/r0;->b(Ljava/lang/Object;)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p2}, Lcom/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-nez v0, :cond_33

    iget v0, p4, Lcom/google/protobuf/f;->d:I

    if-eqz v0, :cond_2b

    goto :goto_33

    :cond_2b
    invoke-virtual {p2}, Lcom/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    if-eq v0, p3, :cond_13

    iput v0, p4, Lcom/google/protobuf/f;->d:I

    :cond_33
    :goto_33
    return-void

    :cond_34
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p1

    throw p1
.end method

.method public final K(Ljava/lang/Object;ILcom/google/protobuf/f;Lcom/google/protobuf/r0;Lcom/google/protobuf/ExtensionRegistryLite;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0xfffff

    and-int/2addr p2, v0

    int-to-long v0, p2

    iget-object p2, p0, Lcom/google/protobuf/e0;->m:Lcom/google/protobuf/v;

    invoke-virtual {p2, p1, v0, v1}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object p1

    iget-object p2, p3, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    iget v0, p3, Lcom/google/protobuf/f;->b:I

    invoke-static {v0}, Lcom/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_39

    iget v0, p3, Lcom/google/protobuf/f;->b:I

    :cond_18
    invoke-interface {p4}, Lcom/google/protobuf/r0;->newInstance()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p3, v1, p4, p5}, Lcom/google/protobuf/f;->c(Ljava/lang/Object;Lcom/google/protobuf/r0;Lcom/google/protobuf/ExtensionRegistryLite;)V

    invoke-interface {p4, v1}, Lcom/google/protobuf/r0;->b(Ljava/lang/Object;)V

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p2}, Lcom/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v1

    if-nez v1, :cond_38

    iget v1, p3, Lcom/google/protobuf/f;->d:I

    if-eqz v1, :cond_30

    goto :goto_38

    :cond_30
    invoke-virtual {p2}, Lcom/google/protobuf/CodedInputStream;->readTag()I

    move-result v1

    if-eq v1, v0, :cond_18

    iput v1, p3, Lcom/google/protobuf/f;->d:I

    :cond_38
    :goto_38
    return-void

    :cond_39
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p1

    throw p1
.end method

.method public final L(Ljava/lang/Object;ILcom/google/protobuf/f;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/high16 v0, 0x20000000

    and-int/2addr v0, p2

    const/4 v1, 0x2

    const v2, 0xfffff

    if-eqz v0, :cond_18

    and-int/2addr p2, v2

    int-to-long v2, p2

    invoke-virtual {p3, v1}, Lcom/google/protobuf/f;->x(I)V

    iget-object p2, p3, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {p2}, Lcom/google/protobuf/CodedInputStream;->readStringRequireUtf8()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, v3, p1, p2}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_18
    iget-boolean v0, p0, Lcom/google/protobuf/e0;->g:Z

    if-eqz v0, :cond_2b

    and-int/2addr p2, v2

    int-to-long v2, p2

    invoke-virtual {p3, v1}, Lcom/google/protobuf/f;->x(I)V

    iget-object p2, p3, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {p2}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, v3, p1, p2}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_2b
    and-int/2addr p2, v2

    int-to-long v0, p2

    invoke-virtual {p3}, Lcom/google/protobuf/f;->e()Lcom/google/protobuf/ByteString;

    move-result-object p2

    invoke-static {v0, v1, p1, p2}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public final M(Ljava/lang/Object;ILcom/google/protobuf/f;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/high16 v0, 0x20000000

    and-int/2addr v0, p2

    const v1, 0xfffff

    iget-object v2, p0, Lcom/google/protobuf/e0;->m:Lcom/google/protobuf/v;

    if-eqz v0, :cond_15

    and-int/2addr p2, v1

    int-to-long v0, p2

    invoke-virtual {v2, p1, v0, v1}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p3, p1, p2}, Lcom/google/protobuf/f;->t(Ljava/util/List;Z)V

    return-void

    :cond_15
    and-int/2addr p2, v1

    int-to-long v0, p2

    invoke-virtual {v2, p1, v0, v1}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p3, p1, p2}, Lcom/google/protobuf/f;->t(Ljava/util/List;Z)V

    return-void
.end method

.method public final O(ILjava/lang/Object;)V
    .registers 8

    add-int/lit8 p1, p1, 0x2

    iget-object v0, p0, Lcom/google/protobuf/e0;->a:[I

    aget p1, v0, p1

    const v0, 0xfffff

    and-int/2addr v0, p1

    int-to-long v0, v0

    const-wide/32 v2, 0xfffff

    cmp-long v4, v0, v2

    if-nez v4, :cond_13

    return-void

    :cond_13
    ushr-int/lit8 p1, p1, 0x14

    const/4 v2, 0x1

    shl-int p1, v2, p1

    sget-object v2, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v2, p2, v0, v1}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v2

    or-int/2addr p1, v2

    invoke-static {p2, v0, v1, p1}, Lcom/google/protobuf/x0;->q(Ljava/lang/Object;JI)V

    return-void
.end method

.method public final P(IILjava/lang/Object;)V
    .registers 6

    add-int/lit8 p2, p2, 0x2

    iget-object v0, p0, Lcom/google/protobuf/e0;->a:[I

    aget p2, v0, p2

    const v0, 0xfffff

    and-int/2addr p2, v0

    int-to-long v0, p2

    invoke-static {p3, v0, v1, p1}, Lcom/google/protobuf/x0;->q(Ljava/lang/Object;JI)V

    return-void
.end method

.method public final Q(II)I
    .registers 8

    iget-object v0, p0, Lcom/google/protobuf/e0;->a:[I

    array-length v1, v0

    div-int/lit8 v1, v1, 0x3

    add-int/lit8 v1, v1, -0x1

    :goto_7
    if-gt p2, v1, :cond_1e

    add-int v2, v1, p2

    ushr-int/lit8 v2, v2, 0x1

    mul-int/lit8 v3, v2, 0x3

    aget v4, v0, v3

    if-ne p1, v4, :cond_14

    return v3

    :cond_14
    if-ge p1, v4, :cond_1a

    add-int/lit8 v2, v2, -0x1

    move v1, v2

    goto :goto_7

    :cond_1a
    add-int/lit8 v2, v2, 0x1

    move p2, v2

    goto :goto_7

    :cond_1e
    const/4 p1, -0x1

    return p1
.end method

.method public final R(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 7

    sget-object v0, Lcom/google/protobuf/e0;->r:Lsun/misc/Unsafe;

    invoke-virtual {p0, p1}, Lcom/google/protobuf/e0;->U(I)I

    move-result v1

    const v2, 0xfffff

    and-int/2addr v1, v2

    int-to-long v1, v1

    invoke-virtual {v0, p2, v1, v2, p3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {p0, p1, p2}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    return-void
.end method

.method public final S(IILjava/lang/Object;Ljava/lang/Object;)V
    .registers 8

    sget-object v0, Lcom/google/protobuf/e0;->r:Lsun/misc/Unsafe;

    invoke-virtual {p0, p2}, Lcom/google/protobuf/e0;->U(I)I

    move-result v1

    const v2, 0xfffff

    and-int/2addr v1, v2

    int-to-long v1, v1

    invoke-virtual {v0, p3, v1, v2, p4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    invoke-virtual {p0, p1, p2, p3}, Lcom/google/protobuf/e0;->P(IILjava/lang/Object;)V

    return-void
.end method

.method public final U(I)I
    .registers 3

    add-int/lit8 p1, p1, 0x1

    iget-object v0, p0, Lcom/google/protobuf/e0;->a:[I

    aget p1, v0, p1

    return p1
.end method

.method public final V(Ljava/lang/Object;Lcom/google/protobuf/Writer;)V
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lcom/google/protobuf/Writer;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v6, p2

    iget-boolean v2, v0, Lcom/google/protobuf/e0;->f:Z

    iget-object v7, v0, Lcom/google/protobuf/e0;->o:Lcom/google/protobuf/j;

    if-eqz v2, :cond_24

    invoke-virtual {v7, v1}, Lcom/google/protobuf/j;->c(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object v2

    iget-object v3, v2, Lcom/google/protobuf/FieldSet;->a:Lcom/google/protobuf/t0;

    invoke-virtual {v3}, Ljava/util/AbstractMap;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_24

    invoke-virtual {v2}, Lcom/google/protobuf/FieldSet;->l()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    move-object v9, v2

    goto :goto_26

    :cond_24
    const/4 v3, 0x0

    const/4 v9, 0x0

    :goto_26
    iget-object v10, v0, Lcom/google/protobuf/e0;->a:[I

    array-length v11, v10

    sget-object v12, Lcom/google/protobuf/e0;->r:Lsun/misc/Unsafe;

    const/4 v2, 0x0

    const v4, 0xfffff

    const/4 v5, 0x0

    :goto_30
    if-ge v2, v11, :cond_57e

    invoke-virtual {v0, v2}, Lcom/google/protobuf/e0;->U(I)I

    move-result v15

    aget v8, v10, v2

    invoke-static {v15}, Lcom/google/protobuf/e0;->T(I)I

    move-result v14

    const v16, 0xfffff

    const/16 v13, 0x11

    move-object/from16 v17, v3

    if-gt v14, v13, :cond_6b

    add-int/lit8 v13, v2, 0x2

    aget v13, v10, v13

    const/16 v18, 0x1

    and-int v3, v13, v16

    if-eq v3, v4, :cond_5e

    const v4, 0xfffff

    if-ne v3, v4, :cond_56

    const/4 v5, 0x0

    goto :goto_5c

    :cond_56
    int-to-long v4, v3

    invoke-virtual {v12, v1, v4, v5}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v4

    move v5, v4

    :goto_5c
    move v4, v3

    goto :goto_60

    :cond_5e
    move/from16 v19, v4

    :goto_60
    ushr-int/lit8 v3, v13, 0x14

    shl-int v3, v18, v3

    move v13, v5

    move v5, v3

    move v3, v4

    move v4, v13

    move-object/from16 v13, v17

    goto :goto_75

    :cond_6b
    move/from16 v19, v4

    const/16 v18, 0x1

    move v4, v5

    move-object/from16 v13, v17

    move/from16 v3, v19

    const/4 v5, 0x0

    :goto_75
    move/from16 v17, v3

    if-eqz v13, :cond_94

    invoke-virtual {v7, v13}, Lcom/google/protobuf/j;->a(Ljava/util/Map$Entry;)I

    move-result v3

    if-gt v3, v8, :cond_94

    invoke-virtual {v7, v6, v13}, Lcom/google/protobuf/j;->j(Lcom/google/protobuf/Writer;Ljava/util/Map$Entry;)V

    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_90

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    move-object v13, v3

    goto :goto_91

    :cond_90
    const/4 v13, 0x0

    :goto_91
    move/from16 v3, v17

    goto :goto_75

    :cond_94
    const v16, 0xfffff

    and-int v3, v15, v16

    move-object v15, v9

    move-object/from16 v19, v10

    int-to-long v9, v3

    packed-switch v14, :pswitch_data_5a0

    :cond_a0
    :goto_a0
    move/from16 v3, v17

    const/4 v14, 0x0

    goto/16 :goto_574

    :pswitch_a5
    invoke-virtual {v0, v8, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a0

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v5

    move-object v9, v6

    check-cast v9, Lcom/google/protobuf/g;

    invoke-virtual {v9, v8, v3, v5}, Lcom/google/protobuf/g;->d(ILjava/lang/Object;Lcom/google/protobuf/r0;)V

    goto :goto_a0

    :pswitch_ba
    invoke-virtual {v0, v8, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a0

    invoke-static {v1, v9, v10}, Lcom/google/protobuf/e0;->E(Ljava/lang/Object;J)J

    move-result-wide v9

    move-object v3, v6

    check-cast v3, Lcom/google/protobuf/g;

    iget-object v3, v3, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v3, v8, v9, v10}, Lcom/google/protobuf/CodedOutputStream;->writeSInt64(IJ)V

    goto :goto_a0

    :pswitch_cd
    invoke-virtual {v0, v8, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a0

    invoke-static {v1, v9, v10}, Lcom/google/protobuf/e0;->D(Ljava/lang/Object;J)I

    move-result v3

    move-object v5, v6

    check-cast v5, Lcom/google/protobuf/g;

    iget-object v5, v5, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v5, v8, v3}, Lcom/google/protobuf/CodedOutputStream;->writeSInt32(II)V

    goto :goto_a0

    :pswitch_e0
    invoke-virtual {v0, v8, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a0

    invoke-static {v1, v9, v10}, Lcom/google/protobuf/e0;->E(Ljava/lang/Object;J)J

    move-result-wide v9

    move-object v3, v6

    check-cast v3, Lcom/google/protobuf/g;

    iget-object v3, v3, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v3, v8, v9, v10}, Lcom/google/protobuf/CodedOutputStream;->writeSFixed64(IJ)V

    goto :goto_a0

    :pswitch_f3
    invoke-virtual {v0, v8, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a0

    invoke-static {v1, v9, v10}, Lcom/google/protobuf/e0;->D(Ljava/lang/Object;J)I

    move-result v3

    move-object v5, v6

    check-cast v5, Lcom/google/protobuf/g;

    iget-object v5, v5, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v5, v8, v3}, Lcom/google/protobuf/CodedOutputStream;->writeSFixed32(II)V

    goto :goto_a0

    :pswitch_106
    invoke-virtual {v0, v8, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a0

    invoke-static {v1, v9, v10}, Lcom/google/protobuf/e0;->D(Ljava/lang/Object;J)I

    move-result v3

    move-object v5, v6

    check-cast v5, Lcom/google/protobuf/g;

    iget-object v5, v5, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v5, v8, v3}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    goto :goto_a0

    :pswitch_119
    invoke-virtual {v0, v8, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a0

    invoke-static {v1, v9, v10}, Lcom/google/protobuf/e0;->D(Ljava/lang/Object;J)I

    move-result v3

    move-object v5, v6

    check-cast v5, Lcom/google/protobuf/g;

    iget-object v5, v5, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v5, v8, v3}, Lcom/google/protobuf/CodedOutputStream;->writeUInt32(II)V

    goto/16 :goto_a0

    :pswitch_12d
    invoke-virtual {v0, v8, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a0

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/protobuf/ByteString;

    move-object v5, v6

    check-cast v5, Lcom/google/protobuf/g;

    invoke-virtual {v5, v8, v3}, Lcom/google/protobuf/g;->a(ILcom/google/protobuf/ByteString;)V

    goto/16 :goto_a0

    :pswitch_141
    invoke-virtual {v0, v8, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a0

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v5

    move-object v9, v6

    check-cast v9, Lcom/google/protobuf/g;

    invoke-virtual {v9, v8, v3, v5}, Lcom/google/protobuf/g;->g(ILjava/lang/Object;Lcom/google/protobuf/r0;)V

    goto/16 :goto_a0

    :pswitch_157
    invoke-virtual {v0, v8, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a0

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v8, v3, v6}, Lcom/google/protobuf/e0;->X(ILjava/lang/Object;Lcom/google/protobuf/Writer;)V

    goto/16 :goto_a0

    :pswitch_166
    invoke-virtual {v0, v8, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a0

    sget-object v3, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v3, v1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    move-object v5, v6

    check-cast v5, Lcom/google/protobuf/g;

    iget-object v5, v5, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v5, v8, v3}, Lcom/google/protobuf/CodedOutputStream;->writeBool(IZ)V

    goto/16 :goto_a0

    :pswitch_182
    invoke-virtual {v0, v8, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a0

    invoke-static {v1, v9, v10}, Lcom/google/protobuf/e0;->D(Ljava/lang/Object;J)I

    move-result v3

    move-object v5, v6

    check-cast v5, Lcom/google/protobuf/g;

    invoke-virtual {v5, v8, v3}, Lcom/google/protobuf/g;->b(II)V

    goto/16 :goto_a0

    :pswitch_194
    invoke-virtual {v0, v8, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a0

    invoke-static {v1, v9, v10}, Lcom/google/protobuf/e0;->E(Ljava/lang/Object;J)J

    move-result-wide v9

    move-object v3, v6

    check-cast v3, Lcom/google/protobuf/g;

    invoke-virtual {v3, v8, v9, v10}, Lcom/google/protobuf/g;->c(IJ)V

    goto/16 :goto_a0

    :pswitch_1a6
    invoke-virtual {v0, v8, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a0

    invoke-static {v1, v9, v10}, Lcom/google/protobuf/e0;->D(Ljava/lang/Object;J)I

    move-result v3

    move-object v5, v6

    check-cast v5, Lcom/google/protobuf/g;

    invoke-virtual {v5, v8, v3}, Lcom/google/protobuf/g;->e(II)V

    goto/16 :goto_a0

    :pswitch_1b8
    invoke-virtual {v0, v8, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a0

    invoke-static {v1, v9, v10}, Lcom/google/protobuf/e0;->E(Ljava/lang/Object;J)J

    move-result-wide v9

    move-object v3, v6

    check-cast v3, Lcom/google/protobuf/g;

    iget-object v3, v3, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v3, v8, v9, v10}, Lcom/google/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    goto/16 :goto_a0

    :pswitch_1cc
    invoke-virtual {v0, v8, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a0

    invoke-static {v1, v9, v10}, Lcom/google/protobuf/e0;->E(Ljava/lang/Object;J)J

    move-result-wide v9

    move-object v3, v6

    check-cast v3, Lcom/google/protobuf/g;

    invoke-virtual {v3, v8, v9, v10}, Lcom/google/protobuf/g;->f(IJ)V

    goto/16 :goto_a0

    :pswitch_1de
    invoke-virtual {v0, v8, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a0

    sget-object v3, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v3, v1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    move-object v5, v6

    check-cast v5, Lcom/google/protobuf/g;

    iget-object v5, v5, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v5, v8, v3}, Lcom/google/protobuf/CodedOutputStream;->writeFloat(IF)V

    goto/16 :goto_a0

    :pswitch_1fa
    invoke-virtual {v0, v8, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a0

    sget-object v3, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v3, v1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    move-object v3, v6

    check-cast v3, Lcom/google/protobuf/g;

    iget-object v3, v3, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v3, v8, v9, v10}, Lcom/google/protobuf/CodedOutputStream;->writeDouble(ID)V

    goto/16 :goto_a0

    :pswitch_216
    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v6, v8, v3, v2}, Lcom/google/protobuf/e0;->W(Lcom/google/protobuf/Writer;ILjava/lang/Object;I)V

    goto/16 :goto_a0

    :pswitch_21f
    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-virtual {v0, v2}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v8

    invoke-static {v3, v5, v6, v8}, Lcom/google/protobuf/s0;->u(ILjava/util/List;Lcom/google/protobuf/Writer;Lcom/google/protobuf/r0;)V

    goto/16 :goto_a0

    :pswitch_230
    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    const/4 v8, 0x1

    invoke-static {v3, v5, v6, v8}, Lcom/google/protobuf/s0;->B(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_a0

    :pswitch_23e
    const/4 v8, 0x1

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v8}, Lcom/google/protobuf/s0;->A(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_a0

    :pswitch_24c
    const/4 v8, 0x1

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v8}, Lcom/google/protobuf/s0;->z(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_a0

    :pswitch_25a
    const/4 v8, 0x1

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v8}, Lcom/google/protobuf/s0;->y(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_a0

    :pswitch_268
    const/4 v8, 0x1

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v8}, Lcom/google/protobuf/s0;->q(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_a0

    :pswitch_276
    const/4 v8, 0x1

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v8}, Lcom/google/protobuf/s0;->D(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_a0

    :pswitch_284
    const/4 v8, 0x1

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v8}, Lcom/google/protobuf/s0;->n(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_a0

    :pswitch_292
    const/4 v8, 0x1

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v8}, Lcom/google/protobuf/s0;->r(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_a0

    :pswitch_2a0
    const/4 v8, 0x1

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v8}, Lcom/google/protobuf/s0;->s(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_a0

    :pswitch_2ae
    const/4 v8, 0x1

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v8}, Lcom/google/protobuf/s0;->v(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_a0

    :pswitch_2bc
    const/4 v8, 0x1

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v8}, Lcom/google/protobuf/s0;->E(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_a0

    :pswitch_2ca
    const/4 v8, 0x1

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v8}, Lcom/google/protobuf/s0;->w(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_a0

    :pswitch_2d8
    const/4 v8, 0x1

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v8}, Lcom/google/protobuf/s0;->t(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_a0

    :pswitch_2e6
    const/4 v8, 0x1

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v8}, Lcom/google/protobuf/s0;->p(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_a0

    :pswitch_2f4
    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    const/4 v8, 0x0

    invoke-static {v3, v5, v6, v8}, Lcom/google/protobuf/s0;->B(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_a0

    :pswitch_302
    const/4 v8, 0x0

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v8}, Lcom/google/protobuf/s0;->A(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_a0

    :pswitch_310
    const/4 v8, 0x0

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v8}, Lcom/google/protobuf/s0;->z(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_a0

    :pswitch_31e
    const/4 v8, 0x0

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v8}, Lcom/google/protobuf/s0;->y(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_a0

    :pswitch_32c
    const/4 v8, 0x0

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v8}, Lcom/google/protobuf/s0;->q(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_a0

    :pswitch_33a
    const/4 v8, 0x0

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v8}, Lcom/google/protobuf/s0;->D(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_a0

    :pswitch_348
    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6}, Lcom/google/protobuf/s0;->o(ILjava/util/List;Lcom/google/protobuf/Writer;)V

    goto/16 :goto_a0

    :pswitch_355
    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-virtual {v0, v2}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v8

    invoke-static {v3, v5, v6, v8}, Lcom/google/protobuf/s0;->x(ILjava/util/List;Lcom/google/protobuf/Writer;Lcom/google/protobuf/r0;)V

    goto/16 :goto_a0

    :pswitch_366
    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6}, Lcom/google/protobuf/s0;->C(ILjava/util/List;Lcom/google/protobuf/Writer;)V

    goto/16 :goto_a0

    :pswitch_373
    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    const/4 v14, 0x0

    invoke-static {v3, v5, v6, v14}, Lcom/google/protobuf/s0;->n(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    :goto_37f
    move/from16 v3, v17

    goto/16 :goto_574

    :pswitch_383
    const/4 v14, 0x0

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v14}, Lcom/google/protobuf/s0;->r(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto :goto_37f

    :pswitch_390
    const/4 v14, 0x0

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v14}, Lcom/google/protobuf/s0;->s(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto :goto_37f

    :pswitch_39d
    const/4 v14, 0x0

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v14}, Lcom/google/protobuf/s0;->v(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto :goto_37f

    :pswitch_3aa
    const/4 v14, 0x0

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v14}, Lcom/google/protobuf/s0;->E(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto :goto_37f

    :pswitch_3b7
    const/4 v14, 0x0

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v14}, Lcom/google/protobuf/s0;->w(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto :goto_37f

    :pswitch_3c4
    const/4 v14, 0x0

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v14}, Lcom/google/protobuf/s0;->t(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto :goto_37f

    :pswitch_3d1
    const/4 v14, 0x0

    aget v3, v19, v2

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v3, v5, v6, v14}, Lcom/google/protobuf/s0;->p(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto :goto_37f

    :pswitch_3de
    move/from16 v3, v17

    const/4 v14, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_574

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v2}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v9

    move-object v10, v6

    check-cast v10, Lcom/google/protobuf/g;

    invoke-virtual {v10, v8, v5, v9}, Lcom/google/protobuf/g;->d(ILjava/lang/Object;Lcom/google/protobuf/r0;)V

    goto/16 :goto_574

    :pswitch_3f7
    move/from16 v3, v17

    const/4 v14, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_40c

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v9

    move-object v0, v6

    check-cast v0, Lcom/google/protobuf/g;

    iget-object v0, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v0, v8, v9, v10}, Lcom/google/protobuf/CodedOutputStream;->writeSInt64(IJ)V

    :cond_40c
    :goto_40c
    move-object/from16 v0, p0

    goto/16 :goto_574

    :pswitch_410
    move/from16 v3, v17

    const/4 v14, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_40c

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    move-object v5, v6

    check-cast v5, Lcom/google/protobuf/g;

    iget-object v5, v5, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v5, v8, v0}, Lcom/google/protobuf/CodedOutputStream;->writeSInt32(II)V

    goto :goto_40c

    :pswitch_426
    move/from16 v3, v17

    const/4 v14, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_40c

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v9

    move-object v0, v6

    check-cast v0, Lcom/google/protobuf/g;

    iget-object v0, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v0, v8, v9, v10}, Lcom/google/protobuf/CodedOutputStream;->writeSFixed64(IJ)V

    goto :goto_40c

    :pswitch_43c
    move/from16 v3, v17

    const/4 v14, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_40c

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    move-object v5, v6

    check-cast v5, Lcom/google/protobuf/g;

    iget-object v5, v5, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v5, v8, v0}, Lcom/google/protobuf/CodedOutputStream;->writeSFixed32(II)V

    goto :goto_40c

    :pswitch_452
    move/from16 v3, v17

    const/4 v14, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_40c

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    move-object v5, v6

    check-cast v5, Lcom/google/protobuf/g;

    iget-object v5, v5, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v5, v8, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    goto :goto_40c

    :pswitch_468
    move/from16 v3, v17

    const/4 v14, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_40c

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    move-object v5, v6

    check-cast v5, Lcom/google/protobuf/g;

    iget-object v5, v5, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v5, v8, v0}, Lcom/google/protobuf/CodedOutputStream;->writeUInt32(II)V

    goto :goto_40c

    :pswitch_47e
    move/from16 v3, v17

    const/4 v14, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_40c

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/protobuf/ByteString;

    move-object v5, v6

    check-cast v5, Lcom/google/protobuf/g;

    invoke-virtual {v5, v8, v0}, Lcom/google/protobuf/g;->a(ILcom/google/protobuf/ByteString;)V

    goto/16 :goto_40c

    :pswitch_495
    move/from16 v3, v17

    const/4 v14, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_574

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v2}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v9

    move-object v10, v6

    check-cast v10, Lcom/google/protobuf/g;

    invoke-virtual {v10, v8, v5, v9}, Lcom/google/protobuf/g;->g(ILjava/lang/Object;Lcom/google/protobuf/r0;)V

    goto/16 :goto_574

    :pswitch_4ae
    move/from16 v3, v17

    const/4 v14, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_40c

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v8, v0, v6}, Lcom/google/protobuf/e0;->X(ILjava/lang/Object;Lcom/google/protobuf/Writer;)V

    goto/16 :goto_40c

    :pswitch_4c0
    move/from16 v3, v17

    const/4 v14, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_40c

    sget-object v0, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v0, v1, v9, v10}, Lcom/google/protobuf/x0$e;->e(Ljava/lang/Object;J)Z

    move-result v0

    move-object v5, v6

    check-cast v5, Lcom/google/protobuf/g;

    iget-object v5, v5, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v5, v8, v0}, Lcom/google/protobuf/CodedOutputStream;->writeBool(IZ)V

    goto/16 :goto_40c

    :pswitch_4d9
    move/from16 v3, v17

    const/4 v14, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_40c

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    move-object v5, v6

    check-cast v5, Lcom/google/protobuf/g;

    invoke-virtual {v5, v8, v0}, Lcom/google/protobuf/g;->b(II)V

    goto/16 :goto_40c

    :pswitch_4ee
    move/from16 v3, v17

    const/4 v14, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_40c

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v9

    move-object v0, v6

    check-cast v0, Lcom/google/protobuf/g;

    invoke-virtual {v0, v8, v9, v10}, Lcom/google/protobuf/g;->c(IJ)V

    goto/16 :goto_40c

    :pswitch_503
    move/from16 v3, v17

    const/4 v14, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_40c

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    move-object v5, v6

    check-cast v5, Lcom/google/protobuf/g;

    invoke-virtual {v5, v8, v0}, Lcom/google/protobuf/g;->e(II)V

    goto/16 :goto_40c

    :pswitch_518
    move/from16 v3, v17

    const/4 v14, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_40c

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v9

    move-object v0, v6

    check-cast v0, Lcom/google/protobuf/g;

    iget-object v0, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v0, v8, v9, v10}, Lcom/google/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    goto/16 :goto_40c

    :pswitch_52f
    move/from16 v3, v17

    const/4 v14, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_40c

    invoke-virtual {v12, v1, v9, v10}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v9

    move-object v0, v6

    check-cast v0, Lcom/google/protobuf/g;

    invoke-virtual {v0, v8, v9, v10}, Lcom/google/protobuf/g;->f(IJ)V

    goto/16 :goto_40c

    :pswitch_544
    move/from16 v3, v17

    const/4 v14, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_40c

    sget-object v0, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v0, v1, v9, v10}, Lcom/google/protobuf/x0$e;->i(Ljava/lang/Object;J)F

    move-result v0

    move-object v5, v6

    check-cast v5, Lcom/google/protobuf/g;

    iget-object v5, v5, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v5, v8, v0}, Lcom/google/protobuf/CodedOutputStream;->writeFloat(IF)V

    goto/16 :goto_40c

    :pswitch_55d
    move/from16 v3, v17

    const/4 v14, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_574

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, v1, v9, v10}, Lcom/google/protobuf/x0$e;->h(Ljava/lang/Object;J)D

    move-result-wide v9

    move-object v5, v6

    check-cast v5, Lcom/google/protobuf/g;

    iget-object v5, v5, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v5, v8, v9, v10}, Lcom/google/protobuf/CodedOutputStream;->writeDouble(ID)V

    :cond_574
    :goto_574
    add-int/lit8 v2, v2, 0x3

    move v5, v4

    move-object v9, v15

    move-object/from16 v10, v19

    move v4, v3

    move-object v3, v13

    goto/16 :goto_30

    :cond_57e
    move-object/from16 v17, v3

    move-object v15, v9

    :goto_581
    if-eqz v3, :cond_596

    invoke-virtual {v7, v6, v3}, Lcom/google/protobuf/j;->j(Lcom/google/protobuf/Writer;Ljava/util/Map$Entry;)V

    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_594

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    move-object v3, v2

    goto :goto_581

    :cond_594
    const/4 v3, 0x0

    goto :goto_581

    :cond_596
    iget-object v2, v0, Lcom/google/protobuf/e0;->n:Lcom/google/protobuf/v0;

    invoke-virtual {v2, v1}, Lcom/google/protobuf/v0;->g(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v1

    invoke-virtual {v2, v1, v6}, Lcom/google/protobuf/v0;->r(Ljava/lang/Object;Lcom/google/protobuf/Writer;)V

    return-void

    :pswitch_data_5a0
    .packed-switch 0x0
        :pswitch_55d
        :pswitch_544
        :pswitch_52f
        :pswitch_518
        :pswitch_503
        :pswitch_4ee
        :pswitch_4d9
        :pswitch_4c0
        :pswitch_4ae
        :pswitch_495
        :pswitch_47e
        :pswitch_468
        :pswitch_452
        :pswitch_43c
        :pswitch_426
        :pswitch_410
        :pswitch_3f7
        :pswitch_3de
        :pswitch_3d1
        :pswitch_3c4
        :pswitch_3b7
        :pswitch_3aa
        :pswitch_39d
        :pswitch_390
        :pswitch_383
        :pswitch_373
        :pswitch_366
        :pswitch_355
        :pswitch_348
        :pswitch_33a
        :pswitch_32c
        :pswitch_31e
        :pswitch_310
        :pswitch_302
        :pswitch_2f4
        :pswitch_2e6
        :pswitch_2d8
        :pswitch_2ca
        :pswitch_2bc
        :pswitch_2ae
        :pswitch_2a0
        :pswitch_292
        :pswitch_284
        :pswitch_276
        :pswitch_268
        :pswitch_25a
        :pswitch_24c
        :pswitch_23e
        :pswitch_230
        :pswitch_21f
        :pswitch_216
        :pswitch_1fa
        :pswitch_1de
        :pswitch_1cc
        :pswitch_1b8
        :pswitch_1a6
        :pswitch_194
        :pswitch_182
        :pswitch_166
        :pswitch_157
        :pswitch_141
        :pswitch_12d
        :pswitch_119
        :pswitch_106
        :pswitch_f3
        :pswitch_e0
        :pswitch_cd
        :pswitch_ba
        :pswitch_a5
    .end packed-switch
.end method

.method public final W(Lcom/google/protobuf/Writer;ILjava/lang/Object;I)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/google/protobuf/Writer;",
            "I",
            "Ljava/lang/Object;",
            "I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p3, :cond_172

    invoke-virtual {p0, p4}, Lcom/google/protobuf/e0;->o(I)Ljava/lang/Object;

    move-result-object p4

    iget-object v0, p0, Lcom/google/protobuf/e0;->p:Lcom/google/protobuf/y;

    invoke-interface {v0, p4}, Lcom/google/protobuf/y;->b(Ljava/lang/Object;)Lcom/google/protobuf/MapEntryLite$b;

    move-result-object p4

    invoke-interface {v0, p3}, Lcom/google/protobuf/y;->d(Ljava/lang/Object;)Lcom/google/protobuf/MapFieldLite;

    move-result-object p3

    check-cast p1, Lcom/google/protobuf/g;

    iget-object v0, p1, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    iget-object p1, p1, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v0}, Lcom/google/protobuf/CodedOutputStream;->isSerializationDeterministic()Z

    move-result v1

    const/4 v2, 0x2

    if-eqz v1, :cond_140

    sget-object v1, Lcom/google/protobuf/g$a;->a:[I

    iget-object v3, p4, Lcom/google/protobuf/MapEntryLite$b;->a:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aget v1, v1, v3

    const/4 v3, 0x0

    packed-switch v1, :pswitch_data_174

    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "does not support key type: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p4, Lcom/google/protobuf/MapEntryLite$b;->a:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_41
    invoke-virtual {p3}, Ljava/util/HashMap;->size()I

    move-result p1

    new-array v1, p1, [Ljava/lang/String;

    invoke-virtual {p3}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    :goto_50
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_62

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    add-int/lit8 v7, v5, 0x1

    aput-object v6, v1, v5

    move v5, v7

    goto :goto_50

    :cond_62
    invoke-static {v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    :goto_65
    if-ge v3, p1, :cond_172

    aget-object v4, v1, v3

    invoke-virtual {p3, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, p2, v2}, Lcom/google/protobuf/CodedOutputStream;->writeTag(II)V

    invoke-static {p4, v4, v5}, Lcom/google/protobuf/MapEntryLite;->computeSerializedSize(Lcom/google/protobuf/MapEntryLite$b;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v6

    invoke-virtual {v0, v6}, Lcom/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    invoke-static {v0, p4, v4, v5}, Lcom/google/protobuf/MapEntryLite;->writeTo(Lcom/google/protobuf/CodedOutputStream;Lcom/google/protobuf/MapEntryLite$b;Ljava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_65

    :pswitch_7d
    invoke-virtual {p3}, Ljava/util/HashMap;->size()I

    move-result p1

    new-array v1, p1, [J

    invoke-virtual {p3}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    :goto_8c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    add-int/lit8 v8, v5, 0x1

    aput-wide v6, v1, v5

    move v5, v8

    goto :goto_8c

    :cond_a2
    invoke-static {v1}, Ljava/util/Arrays;->sort([J)V

    :goto_a5
    if-ge v3, p1, :cond_172

    aget-wide v4, v1, v3

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {p3, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v0, p2, v2}, Lcom/google/protobuf/CodedOutputStream;->writeTag(II)V

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-static {p4, v7, v6}, Lcom/google/protobuf/MapEntryLite;->computeSerializedSize(Lcom/google/protobuf/MapEntryLite$b;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v7

    invoke-virtual {v0, v7}, Lcom/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {v0, p4, v4, v6}, Lcom/google/protobuf/MapEntryLite;->writeTo(Lcom/google/protobuf/CodedOutputStream;Lcom/google/protobuf/MapEntryLite$b;Ljava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_a5

    :pswitch_c9
    invoke-virtual {p3}, Ljava/util/HashMap;->size()I

    move-result p1

    new-array v1, p1, [I

    invoke-virtual {p3}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    :goto_d8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_ee

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    add-int/lit8 v7, v5, 0x1

    aput v6, v1, v5

    move v5, v7

    goto :goto_d8

    :cond_ee
    invoke-static {v1}, Ljava/util/Arrays;->sort([I)V

    :goto_f1
    if-ge v3, p1, :cond_172

    aget v4, v1, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p3, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, p2, v2}, Lcom/google/protobuf/CodedOutputStream;->writeTag(II)V

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {p4, v6, v5}, Lcom/google/protobuf/MapEntryLite;->computeSerializedSize(Lcom/google/protobuf/MapEntryLite$b;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v6

    invoke-virtual {v0, v6}, Lcom/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v0, p4, v4, v5}, Lcom/google/protobuf/MapEntryLite;->writeTo(Lcom/google/protobuf/CodedOutputStream;Lcom/google/protobuf/MapEntryLite$b;Ljava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_f1

    :pswitch_115
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p3, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_12a

    invoke-virtual {p1, p2, v2}, Lcom/google/protobuf/CodedOutputStream;->writeTag(II)V

    invoke-static {p4, v0, v1}, Lcom/google/protobuf/MapEntryLite;->computeSerializedSize(Lcom/google/protobuf/MapEntryLite$b;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {p1, v3}, Lcom/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    invoke-static {p1, p4, v0, v1}, Lcom/google/protobuf/MapEntryLite;->writeTo(Lcom/google/protobuf/CodedOutputStream;Lcom/google/protobuf/MapEntryLite$b;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_12a
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p3, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    if-eqz p3, :cond_172

    invoke-virtual {p1, p2, v2}, Lcom/google/protobuf/CodedOutputStream;->writeTag(II)V

    invoke-static {p4, v0, p3}, Lcom/google/protobuf/MapEntryLite;->computeSerializedSize(Lcom/google/protobuf/MapEntryLite$b;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    invoke-static {p1, p4, v0, p3}, Lcom/google/protobuf/MapEntryLite;->writeTo(Lcom/google/protobuf/CodedOutputStream;Lcom/google/protobuf/MapEntryLite$b;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_140
    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_148
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_172

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/Map$Entry;

    invoke-virtual {v0, p2, v2}, Lcom/google/protobuf/CodedOutputStream;->writeTag(II)V

    invoke-interface {p3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {p4, v1, v3}, Lcom/google/protobuf/MapEntryLite;->computeSerializedSize(Lcom/google/protobuf/MapEntryLite$b;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    invoke-interface {p3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p3

    invoke-static {v0, p4, v1, p3}, Lcom/google/protobuf/MapEntryLite;->writeTo(Lcom/google/protobuf/CodedOutputStream;Lcom/google/protobuf/MapEntryLite$b;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_148

    :cond_172
    return-void

    nop

    :pswitch_data_174
    .packed-switch 0x1
        :pswitch_115
        :pswitch_c9
        :pswitch_c9
        :pswitch_c9
        :pswitch_c9
        :pswitch_c9
        :pswitch_7d
        :pswitch_7d
        :pswitch_7d
        :pswitch_7d
        :pswitch_7d
        :pswitch_41
    .end packed-switch
.end method

.method public final a(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/google/protobuf/e0;->k(Ljava/lang/Object;)V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    :goto_7
    iget-object v1, p0, Lcom/google/protobuf/e0;->a:[I

    array-length v2, v1

    if-ge v0, v2, :cond_1b6

    invoke-virtual {p0, v0}, Lcom/google/protobuf/e0;->U(I)I

    move-result v2

    const v3, 0xfffff

    and-int/2addr v3, v2

    int-to-long v6, v3

    aget v1, v1, v0

    invoke-static {v2}, Lcom/google/protobuf/e0;->T(I)I

    move-result v2

    packed-switch v2, :pswitch_data_1e4

    goto :goto_22

    :pswitch_1f
    invoke-virtual {p0, v0, p1, p2}, Lcom/google/protobuf/e0;->x(ILjava/lang/Object;Ljava/lang/Object;)V

    :cond_22
    :goto_22
    move-object v5, p1

    goto/16 :goto_1b1

    :pswitch_25
    invoke-virtual {p0, v1, v0, p2}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    sget-object v2, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v2, p2, v6, v7}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v6, v7, p1, v2}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, v1, v0, p1}, Lcom/google/protobuf/e0;->P(IILjava/lang/Object;)V

    goto :goto_22

    :pswitch_38
    invoke-virtual {p0, v0, p1, p2}, Lcom/google/protobuf/e0;->x(ILjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_22

    :pswitch_3c
    invoke-virtual {p0, v1, v0, p2}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    sget-object v2, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v2, p2, v6, v7}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v6, v7, p1, v2}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, v1, v0, p1}, Lcom/google/protobuf/e0;->P(IILjava/lang/Object;)V

    goto :goto_22

    :pswitch_4f
    sget-object v1, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    sget-object v1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v1, p1, v6, v7}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, p2, v6, v7}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    iget-object v3, p0, Lcom/google/protobuf/e0;->p:Lcom/google/protobuf/y;

    invoke-interface {v3, v2, v1}, Lcom/google/protobuf/y;->a(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/protobuf/MapFieldLite;

    move-result-object v1

    invoke-static {v6, v7, p1, v1}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_22

    :pswitch_65
    iget-object v1, p0, Lcom/google/protobuf/e0;->m:Lcom/google/protobuf/v;

    invoke-virtual {v1, v6, v7, p1, p2}, Lcom/google/protobuf/v;->b(JLjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_22

    :pswitch_6b
    invoke-virtual {p0, v0, p1, p2}, Lcom/google/protobuf/e0;->w(ILjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_22

    :pswitch_6f
    invoke-virtual {p0, v0, p2}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    sget-object v1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v1, p2, v6, v7}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v1

    invoke-static {p1, v6, v7, v1, v2}, Lcom/google/protobuf/x0;->r(Ljava/lang/Object;JJ)V

    invoke-virtual {p0, v0, p1}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto :goto_22

    :pswitch_82
    invoke-virtual {p0, v0, p2}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    sget-object v1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v1, p2, v6, v7}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v1

    invoke-static {p1, v6, v7, v1}, Lcom/google/protobuf/x0;->q(Ljava/lang/Object;JI)V

    invoke-virtual {p0, v0, p1}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto :goto_22

    :pswitch_95
    invoke-virtual {p0, v0, p2}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    sget-object v1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v1, p2, v6, v7}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v1

    invoke-static {p1, v6, v7, v1, v2}, Lcom/google/protobuf/x0;->r(Ljava/lang/Object;JJ)V

    invoke-virtual {p0, v0, p1}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto/16 :goto_22

    :pswitch_a9
    invoke-virtual {p0, v0, p2}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    sget-object v1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v1, p2, v6, v7}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v1

    invoke-static {p1, v6, v7, v1}, Lcom/google/protobuf/x0;->q(Ljava/lang/Object;JI)V

    invoke-virtual {p0, v0, p1}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto/16 :goto_22

    :pswitch_bd
    invoke-virtual {p0, v0, p2}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    sget-object v1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v1, p2, v6, v7}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v1

    invoke-static {p1, v6, v7, v1}, Lcom/google/protobuf/x0;->q(Ljava/lang/Object;JI)V

    invoke-virtual {p0, v0, p1}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto/16 :goto_22

    :pswitch_d1
    invoke-virtual {p0, v0, p2}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    sget-object v1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v1, p2, v6, v7}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v1

    invoke-static {p1, v6, v7, v1}, Lcom/google/protobuf/x0;->q(Ljava/lang/Object;JI)V

    invoke-virtual {p0, v0, p1}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto/16 :goto_22

    :pswitch_e5
    invoke-virtual {p0, v0, p2}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    sget-object v1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v1, p2, v6, v7}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v6, v7, p1, v1}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, v0, p1}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto/16 :goto_22

    :pswitch_f9
    invoke-virtual {p0, v0, p1, p2}, Lcom/google/protobuf/e0;->w(ILjava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_22

    :pswitch_fe
    invoke-virtual {p0, v0, p2}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    sget-object v1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v1, p2, v6, v7}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v6, v7, p1, v1}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, v0, p1}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto/16 :goto_22

    :pswitch_112
    invoke-virtual {p0, v0, p2}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    sget-object v1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v1, p2, v6, v7}, Lcom/google/protobuf/x0$e;->e(Ljava/lang/Object;J)Z

    move-result v2

    invoke-virtual {v1, p1, v6, v7, v2}, Lcom/google/protobuf/x0$e;->o(Ljava/lang/Object;JZ)V

    invoke-virtual {p0, v0, p1}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto/16 :goto_22

    :pswitch_126
    invoke-virtual {p0, v0, p2}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    sget-object v1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v1, p2, v6, v7}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v1

    invoke-static {p1, v6, v7, v1}, Lcom/google/protobuf/x0;->q(Ljava/lang/Object;JI)V

    invoke-virtual {p0, v0, p1}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto/16 :goto_22

    :pswitch_13a
    invoke-virtual {p0, v0, p2}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    sget-object v1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v1, p2, v6, v7}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v1

    invoke-static {p1, v6, v7, v1, v2}, Lcom/google/protobuf/x0;->r(Ljava/lang/Object;JJ)V

    invoke-virtual {p0, v0, p1}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto/16 :goto_22

    :pswitch_14e
    invoke-virtual {p0, v0, p2}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    sget-object v1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v1, p2, v6, v7}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v1

    invoke-static {p1, v6, v7, v1}, Lcom/google/protobuf/x0;->q(Ljava/lang/Object;JI)V

    invoke-virtual {p0, v0, p1}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto/16 :goto_22

    :pswitch_162
    invoke-virtual {p0, v0, p2}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    sget-object v1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v1, p2, v6, v7}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v1

    invoke-static {p1, v6, v7, v1, v2}, Lcom/google/protobuf/x0;->r(Ljava/lang/Object;JJ)V

    invoke-virtual {p0, v0, p1}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto/16 :goto_22

    :pswitch_176
    invoke-virtual {p0, v0, p2}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    sget-object v1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v1, p2, v6, v7}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v1

    invoke-static {p1, v6, v7, v1, v2}, Lcom/google/protobuf/x0;->r(Ljava/lang/Object;JJ)V

    invoke-virtual {p0, v0, p1}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto/16 :goto_22

    :pswitch_18a
    invoke-virtual {p0, v0, p2}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    sget-object v1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v1, p2, v6, v7}, Lcom/google/protobuf/x0$e;->i(Ljava/lang/Object;J)F

    move-result v2

    invoke-virtual {v1, p1, v6, v7, v2}, Lcom/google/protobuf/x0$e;->s(Ljava/lang/Object;JF)V

    invoke-virtual {p0, v0, p1}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto/16 :goto_22

    :pswitch_19e
    invoke-virtual {p0, v0, p2}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p2, v6, v7}, Lcom/google/protobuf/x0$e;->h(Ljava/lang/Object;J)D

    move-result-wide v8

    move-object v5, p1

    invoke-virtual/range {v4 .. v9}, Lcom/google/protobuf/x0$e;->r(Ljava/lang/Object;JD)V

    invoke-virtual {p0, v0, v5}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    :goto_1b1
    add-int/lit8 v0, v0, 0x3

    move-object p1, v5

    goto/16 :goto_7

    :cond_1b6
    move-object v5, p1

    sget-object p1, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    iget-object p1, p0, Lcom/google/protobuf/e0;->n:Lcom/google/protobuf/v0;

    invoke-virtual {p1, v5}, Lcom/google/protobuf/v0;->g(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    invoke-virtual {p1, p2}, Lcom/google/protobuf/v0;->g(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/google/protobuf/v0;->k(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    invoke-virtual {p1, v5, v0}, Lcom/google/protobuf/v0;->o(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-boolean p1, p0, Lcom/google/protobuf/e0;->f:Z

    if-eqz p1, :cond_1e3

    iget-object p1, p0, Lcom/google/protobuf/e0;->o:Lcom/google/protobuf/j;

    invoke-virtual {p1, p2}, Lcom/google/protobuf/j;->c(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object p2

    iget-object v0, p2, Lcom/google/protobuf/FieldSet;->a:Lcom/google/protobuf/t0;

    invoke-virtual {v0}, Ljava/util/AbstractMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1e3

    invoke-virtual {p1, v5}, Lcom/google/protobuf/j;->d(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/google/protobuf/FieldSet;->n(Lcom/google/protobuf/FieldSet;)V

    :cond_1e3
    return-void

    :pswitch_data_1e4
    .packed-switch 0x0
        :pswitch_19e
        :pswitch_18a
        :pswitch_176
        :pswitch_162
        :pswitch_14e
        :pswitch_13a
        :pswitch_126
        :pswitch_112
        :pswitch_fe
        :pswitch_f9
        :pswitch_e5
        :pswitch_d1
        :pswitch_bd
        :pswitch_a9
        :pswitch_95
        :pswitch_82
        :pswitch_6f
        :pswitch_6b
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_65
        :pswitch_4f
        :pswitch_3c
        :pswitch_3c
        :pswitch_3c
        :pswitch_3c
        :pswitch_3c
        :pswitch_3c
        :pswitch_3c
        :pswitch_3c
        :pswitch_3c
        :pswitch_38
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_1f
    .end packed-switch
.end method

.method public final b(Ljava/lang/Object;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/google/protobuf/e0;->t(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_8d

    :cond_8
    instance-of v0, p1, Lcom/google/protobuf/GeneratedMessageLite;

    if-eqz v0, :cond_18

    move-object v0, p1

    check-cast v0, Lcom/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->clearMemoizedSerializedSize()V

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->clearMemoizedHashCode()V

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->markImmutable()V

    :cond_18
    iget-object v0, p0, Lcom/google/protobuf/e0;->a:[I

    array-length v1, v0

    const/4 v2, 0x0

    :goto_1c
    if-ge v2, v1, :cond_7f

    invoke-virtual {p0, v2}, Lcom/google/protobuf/e0;->U(I)I

    move-result v3

    const v4, 0xfffff

    and-int/2addr v4, v3

    int-to-long v4, v4

    invoke-static {v3}, Lcom/google/protobuf/e0;->T(I)I

    move-result v3

    const/16 v6, 0x9

    if-eq v3, v6, :cond_69

    const/16 v6, 0x3c

    if-eq v3, v6, :cond_53

    const/16 v6, 0x44

    if-eq v3, v6, :cond_53

    packed-switch v3, :pswitch_data_8e

    goto :goto_7c

    :pswitch_3b
    sget-object v3, Lcom/google/protobuf/e0;->r:Lsun/misc/Unsafe;

    invoke-virtual {v3, p1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_7c

    iget-object v7, p0, Lcom/google/protobuf/e0;->p:Lcom/google/protobuf/y;

    invoke-interface {v7, v6}, Lcom/google/protobuf/y;->e(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v3, p1, v4, v5, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_7c

    :pswitch_4d
    iget-object v3, p0, Lcom/google/protobuf/e0;->m:Lcom/google/protobuf/v;

    invoke-virtual {v3, p1, v4, v5}, Lcom/google/protobuf/v;->a(Ljava/lang/Object;J)V

    goto :goto_7c

    :cond_53
    aget v3, v0, v2

    invoke-virtual {p0, v3, v2, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7c

    invoke-virtual {p0, v2}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v3

    sget-object v6, Lcom/google/protobuf/e0;->r:Lsun/misc/Unsafe;

    invoke-virtual {v6, p1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v3, v4}, Lcom/google/protobuf/r0;->b(Ljava/lang/Object;)V

    goto :goto_7c

    :cond_69
    :pswitch_69
    invoke-virtual {p0, v2, p1}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7c

    invoke-virtual {p0, v2}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v3

    sget-object v6, Lcom/google/protobuf/e0;->r:Lsun/misc/Unsafe;

    invoke-virtual {v6, p1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v3, v4}, Lcom/google/protobuf/r0;->b(Ljava/lang/Object;)V

    :cond_7c
    :goto_7c
    add-int/lit8 v2, v2, 0x3

    goto :goto_1c

    :cond_7f
    iget-object v0, p0, Lcom/google/protobuf/e0;->n:Lcom/google/protobuf/v0;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/v0;->j(Ljava/lang/Object;)V

    iget-boolean v0, p0, Lcom/google/protobuf/e0;->f:Z

    if-eqz v0, :cond_8d

    iget-object v0, p0, Lcom/google/protobuf/e0;->o:Lcom/google/protobuf/j;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/j;->f(Ljava/lang/Object;)V

    :cond_8d
    :goto_8d
    return-void

    :pswitch_data_8e
    .packed-switch 0x11
        :pswitch_69
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_3b
    .end packed-switch
.end method

.method public final c(Ljava/lang/Object;)Z
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const v6, 0xfffff

    const/4 v7, 0x0

    const v2, 0xfffff

    const/4 v3, 0x0

    const/4 v8, 0x0

    :goto_d
    iget v4, v0, Lcom/google/protobuf/e0;->j:I

    const/4 v5, 0x1

    if-ge v8, v4, :cond_120

    iget-object v4, v0, Lcom/google/protobuf/e0;->i:[I

    aget v4, v4, v8

    iget-object v9, v0, Lcom/google/protobuf/e0;->a:[I

    aget v10, v9, v4

    invoke-virtual {v0, v4}, Lcom/google/protobuf/e0;->U(I)I

    move-result v11

    add-int/lit8 v12, v4, 0x2

    aget v9, v9, v12

    and-int v12, v9, v6

    ushr-int/lit8 v9, v9, 0x14

    shl-int/2addr v5, v9

    if-eq v12, v2, :cond_36

    if-eq v12, v6, :cond_32

    sget-object v2, Lcom/google/protobuf/e0;->r:Lsun/misc/Unsafe;

    int-to-long v13, v12

    invoke-virtual {v2, v1, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v3

    :cond_32
    move v2, v4

    move v4, v3

    move v3, v12

    goto :goto_3a

    :cond_36
    move v15, v3

    move v3, v2

    move v2, v4

    move v4, v15

    :goto_3a
    const/high16 v9, 0x10000000

    and-int/2addr v9, v11

    if-eqz v9, :cond_47

    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v9

    if-nez v9, :cond_47

    goto/16 :goto_130

    :cond_47
    invoke-static {v11}, Lcom/google/protobuf/e0;->T(I)I

    move-result v9

    const/16 v12, 0x9

    if-eq v9, v12, :cond_100

    const/16 v12, 0x11

    if-eq v9, v12, :cond_100

    const/16 v5, 0x1b

    if-eq v9, v5, :cond_d5

    const/16 v5, 0x3c

    if-eq v9, v5, :cond_bb

    const/16 v5, 0x44

    if-eq v9, v5, :cond_bb

    const/16 v5, 0x31

    if-eq v9, v5, :cond_d5

    const/16 v5, 0x32

    if-eq v9, v5, :cond_69

    goto/16 :goto_11a

    :cond_69
    and-int v5, v11, v6

    int-to-long v9, v5

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, v1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    iget-object v9, v0, Lcom/google/protobuf/e0;->p:Lcom/google/protobuf/y;

    invoke-interface {v9, v5}, Lcom/google/protobuf/y;->d(Ljava/lang/Object;)Lcom/google/protobuf/MapFieldLite;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/HashMap;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_80

    goto/16 :goto_11a

    :cond_80
    invoke-virtual {v0, v2}, Lcom/google/protobuf/e0;->o(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v9, v2}, Lcom/google/protobuf/y;->b(Ljava/lang/Object;)Lcom/google/protobuf/MapEntryLite$b;

    move-result-object v2

    iget-object v2, v2, Lcom/google/protobuf/MapEntryLite$b;->c:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v2}, Lcom/google/protobuf/WireFormat$FieldType;->getJavaType()Lcom/google/protobuf/WireFormat$JavaType;

    move-result-object v2

    sget-object v9, Lcom/google/protobuf/WireFormat$JavaType;->MESSAGE:Lcom/google/protobuf/WireFormat$JavaType;

    if-eq v2, v9, :cond_94

    goto/16 :goto_11a

    :cond_94
    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v5, 0x0

    :cond_9d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_11a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    if-nez v5, :cond_b3

    sget-object v5, Lcom/google/protobuf/m0;->c:Lcom/google/protobuf/m0;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v5, v10}, Lcom/google/protobuf/m0;->a(Ljava/lang/Class;)Lcom/google/protobuf/r0;

    move-result-object v5

    :cond_b3
    invoke-interface {v5, v9}, Lcom/google/protobuf/r0;->c(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_9d

    goto/16 :goto_130

    :cond_bb
    invoke-virtual {v0, v10, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_11a

    invoke-virtual {v0, v2}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v2

    and-int v5, v11, v6

    int-to-long v9, v5

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, v1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v2, v5}, Lcom/google/protobuf/r0;->c(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_11a

    goto :goto_130

    :cond_d5
    and-int v5, v11, v6

    int-to-long v9, v5

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, v1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_e7

    goto :goto_11a

    :cond_e7
    invoke-virtual {v0, v2}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v2

    const/4 v9, 0x0

    :goto_ec
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_11a

    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v2, v10}, Lcom/google/protobuf/r0;->c(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_fd

    goto :goto_130

    :cond_fd
    add-int/lit8 v9, v9, 0x1

    goto :goto_ec

    :cond_100
    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_11a

    invoke-virtual {v0, v2}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v2

    and-int v5, v11, v6

    int-to-long v9, v5

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, v1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v2, v5}, Lcom/google/protobuf/r0;->c(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_11a

    goto :goto_130

    :cond_11a
    :goto_11a
    add-int/lit8 v8, v8, 0x1

    move v2, v3

    move v3, v4

    goto/16 :goto_d

    :cond_120
    iget-boolean v2, v0, Lcom/google/protobuf/e0;->f:Z

    if-eqz v2, :cond_131

    iget-object v2, v0, Lcom/google/protobuf/e0;->o:Lcom/google/protobuf/j;

    invoke-virtual {v2, v1}, Lcom/google/protobuf/j;->c(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/protobuf/FieldSet;->j()Z

    move-result v1

    if-nez v1, :cond_131

    :goto_130
    return v7

    :cond_131
    return v5
.end method

.method public final d(Lcom/google/protobuf/MessageLite;Lcom/google/protobuf/Writer;)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object v0, p2

    check-cast v0, Lcom/google/protobuf/g;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lcom/google/protobuf/Writer$FieldOrder;->ASCENDING:Lcom/google/protobuf/Writer$FieldOrder;

    sget-object v2, Lcom/google/protobuf/Writer$FieldOrder;->DESCENDING:Lcom/google/protobuf/Writer$FieldOrder;

    if-ne v1, v2, :cond_5c0

    iget-object v1, p0, Lcom/google/protobuf/e0;->o:Lcom/google/protobuf/j;

    iget-object v2, p0, Lcom/google/protobuf/e0;->a:[I

    iget-object v3, p0, Lcom/google/protobuf/e0;->n:Lcom/google/protobuf/v0;

    invoke-virtual {v3, p1}, Lcom/google/protobuf/v0;->g(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v4

    invoke-virtual {v3, v4, p2}, Lcom/google/protobuf/v0;->r(Ljava/lang/Object;Lcom/google/protobuf/Writer;)V

    iget-boolean v3, p0, Lcom/google/protobuf/e0;->f:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_5f

    invoke-virtual {v1, p1}, Lcom/google/protobuf/j;->c(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object v3

    iget-object v5, v3, Lcom/google/protobuf/FieldSet;->a:Lcom/google/protobuf/t0;

    invoke-virtual {v5}, Ljava/util/AbstractMap;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_5f

    iget-object v5, v3, Lcom/google/protobuf/FieldSet;->a:Lcom/google/protobuf/t0;

    iget-boolean v3, v3, Lcom/google/protobuf/FieldSet;->c:Z

    if-eqz v3, :cond_47

    new-instance v3, Lcom/google/protobuf/LazyField$b;

    iget-object v6, v5, Lcom/google/protobuf/u0;->g:Lcom/google/protobuf/u0$b;

    if-nez v6, :cond_3d

    new-instance v6, Lcom/google/protobuf/u0$b;

    invoke-direct {v6, v5}, Lcom/google/protobuf/u0$b;-><init>(Lcom/google/protobuf/u0;)V

    iput-object v6, v5, Lcom/google/protobuf/u0;->g:Lcom/google/protobuf/u0$b;

    :cond_3d
    iget-object v5, v5, Lcom/google/protobuf/u0;->g:Lcom/google/protobuf/u0$b;

    invoke-virtual {v5}, Lcom/google/protobuf/u0$b;->iterator()Ljava/util/Iterator;

    move-result-object v5

    invoke-direct {v3, v5}, Lcom/google/protobuf/LazyField$b;-><init>(Ljava/util/Iterator;)V

    goto :goto_58

    :cond_47
    iget-object v3, v5, Lcom/google/protobuf/u0;->g:Lcom/google/protobuf/u0$b;

    if-nez v3, :cond_52

    new-instance v3, Lcom/google/protobuf/u0$b;

    invoke-direct {v3, v5}, Lcom/google/protobuf/u0$b;-><init>(Lcom/google/protobuf/u0;)V

    iput-object v3, v5, Lcom/google/protobuf/u0;->g:Lcom/google/protobuf/u0$b;

    :cond_52
    iget-object v3, v5, Lcom/google/protobuf/u0;->g:Lcom/google/protobuf/u0$b;

    invoke-virtual {v3}, Lcom/google/protobuf/u0$b;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_58
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    goto :goto_61

    :cond_5f
    move-object v3, v4

    move-object v5, v3

    :goto_61
    array-length v6, v2

    add-int/lit8 v6, v6, -0x3

    :goto_64
    if-ltz v6, :cond_5aa

    invoke-virtual {p0, v6}, Lcom/google/protobuf/e0;->U(I)I

    move-result v7

    aget v8, v2, v6

    :goto_6c
    if-eqz v5, :cond_86

    invoke-virtual {v1, v5}, Lcom/google/protobuf/j;->a(Ljava/util/Map$Entry;)I

    move-result v9

    if-le v9, v8, :cond_86

    invoke-virtual {v1, p2, v5}, Lcom/google/protobuf/j;->j(Lcom/google/protobuf/Writer;Ljava/util/Map$Entry;)V

    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_84

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    goto :goto_6c

    :cond_84
    move-object v5, v4

    goto :goto_6c

    :cond_86
    invoke-static {v7}, Lcom/google/protobuf/e0;->T(I)I

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x1

    const v12, 0xfffff

    packed-switch v9, :pswitch_data_5c4

    goto/16 :goto_5a6

    :pswitch_94
    invoke-virtual {p0, v8, v6, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {p0, v6}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v9

    invoke-virtual {v0, v8, v7, v9}, Lcom/google/protobuf/g;->d(ILjava/lang/Object;Lcom/google/protobuf/r0;)V

    goto/16 :goto_5a6

    :pswitch_ab
    invoke-virtual {p0, v8, v6, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    invoke-static {p1, v9, v10}, Lcom/google/protobuf/e0;->E(Ljava/lang/Object;J)J

    move-result-wide v9

    iget-object v7, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v7, v8, v9, v10}, Lcom/google/protobuf/CodedOutputStream;->writeSInt64(IJ)V

    goto/16 :goto_5a6

    :pswitch_be
    invoke-virtual {p0, v8, v6, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    invoke-static {p1, v9, v10}, Lcom/google/protobuf/e0;->D(Ljava/lang/Object;J)I

    move-result v7

    iget-object v9, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v9, v8, v7}, Lcom/google/protobuf/CodedOutputStream;->writeSInt32(II)V

    goto/16 :goto_5a6

    :pswitch_d1
    invoke-virtual {p0, v8, v6, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    invoke-static {p1, v9, v10}, Lcom/google/protobuf/e0;->E(Ljava/lang/Object;J)J

    move-result-wide v9

    iget-object v7, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v7, v8, v9, v10}, Lcom/google/protobuf/CodedOutputStream;->writeSFixed64(IJ)V

    goto/16 :goto_5a6

    :pswitch_e4
    invoke-virtual {p0, v8, v6, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    invoke-static {p1, v9, v10}, Lcom/google/protobuf/e0;->D(Ljava/lang/Object;J)I

    move-result v7

    iget-object v9, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v9, v8, v7}, Lcom/google/protobuf/CodedOutputStream;->writeSFixed32(II)V

    goto/16 :goto_5a6

    :pswitch_f7
    invoke-virtual {p0, v8, v6, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    invoke-static {p1, v9, v10}, Lcom/google/protobuf/e0;->D(Ljava/lang/Object;J)I

    move-result v7

    iget-object v9, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v9, v8, v7}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    goto/16 :goto_5a6

    :pswitch_10a
    invoke-virtual {p0, v8, v6, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    invoke-static {p1, v9, v10}, Lcom/google/protobuf/e0;->D(Ljava/lang/Object;J)I

    move-result v7

    iget-object v9, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v9, v8, v7}, Lcom/google/protobuf/CodedOutputStream;->writeUInt32(II)V

    goto/16 :goto_5a6

    :pswitch_11d
    invoke-virtual {p0, v8, v6, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/google/protobuf/ByteString;

    invoke-virtual {v0, v8, v7}, Lcom/google/protobuf/g;->a(ILcom/google/protobuf/ByteString;)V

    goto/16 :goto_5a6

    :pswitch_132
    invoke-virtual {p0, v8, v6, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {p0, v6}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v9

    invoke-virtual {v0, v8, v7, v9}, Lcom/google/protobuf/g;->g(ILjava/lang/Object;Lcom/google/protobuf/r0;)V

    goto/16 :goto_5a6

    :pswitch_149
    invoke-virtual {p0, v8, v6, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v8, v7, p2}, Lcom/google/protobuf/e0;->X(ILjava/lang/Object;Lcom/google/protobuf/Writer;)V

    goto/16 :goto_5a6

    :pswitch_15c
    invoke-virtual {p0, v8, v6, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    iget-object v9, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v9, v8, v7}, Lcom/google/protobuf/CodedOutputStream;->writeBool(IZ)V

    goto/16 :goto_5a6

    :pswitch_177
    invoke-virtual {p0, v8, v6, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    invoke-static {p1, v9, v10}, Lcom/google/protobuf/e0;->D(Ljava/lang/Object;J)I

    move-result v7

    invoke-virtual {v0, v8, v7}, Lcom/google/protobuf/g;->b(II)V

    goto/16 :goto_5a6

    :pswitch_188
    invoke-virtual {p0, v8, v6, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    invoke-static {p1, v9, v10}, Lcom/google/protobuf/e0;->E(Ljava/lang/Object;J)J

    move-result-wide v9

    invoke-virtual {v0, v8, v9, v10}, Lcom/google/protobuf/g;->c(IJ)V

    goto/16 :goto_5a6

    :pswitch_199
    invoke-virtual {p0, v8, v6, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    invoke-static {p1, v9, v10}, Lcom/google/protobuf/e0;->D(Ljava/lang/Object;J)I

    move-result v7

    invoke-virtual {v0, v8, v7}, Lcom/google/protobuf/g;->e(II)V

    goto/16 :goto_5a6

    :pswitch_1aa
    invoke-virtual {p0, v8, v6, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    invoke-static {p1, v9, v10}, Lcom/google/protobuf/e0;->E(Ljava/lang/Object;J)J

    move-result-wide v9

    iget-object v7, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v7, v8, v9, v10}, Lcom/google/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    goto/16 :goto_5a6

    :pswitch_1bd
    invoke-virtual {p0, v8, v6, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    invoke-static {p1, v9, v10}, Lcom/google/protobuf/e0;->E(Ljava/lang/Object;J)J

    move-result-wide v9

    invoke-virtual {v0, v8, v9, v10}, Lcom/google/protobuf/g;->f(IJ)V

    goto/16 :goto_5a6

    :pswitch_1ce
    invoke-virtual {p0, v8, v6, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    iget-object v9, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v9, v8, v7}, Lcom/google/protobuf/CodedOutputStream;->writeFloat(IF)V

    goto/16 :goto_5a6

    :pswitch_1e9
    invoke-virtual {p0, v8, v6, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Double;

    invoke-virtual {v7}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    iget-object v7, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v7, v8, v9, v10}, Lcom/google/protobuf/CodedOutputStream;->writeDouble(ID)V

    goto/16 :goto_5a6

    :pswitch_204
    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {p0, p2, v8, v7, v6}, Lcom/google/protobuf/e0;->W(Lcom/google/protobuf/Writer;ILjava/lang/Object;I)V

    goto/16 :goto_5a6

    :pswitch_211
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-virtual {p0, v6}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v9

    invoke-static {v8, v7, p2, v9}, Lcom/google/protobuf/s0;->u(ILjava/util/List;Lcom/google/protobuf/Writer;Lcom/google/protobuf/r0;)V

    goto/16 :goto_5a6

    :pswitch_226
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v11}, Lcom/google/protobuf/s0;->B(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_237
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v11}, Lcom/google/protobuf/s0;->A(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_248
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v11}, Lcom/google/protobuf/s0;->z(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_259
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v11}, Lcom/google/protobuf/s0;->y(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_26a
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v11}, Lcom/google/protobuf/s0;->q(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_27b
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v11}, Lcom/google/protobuf/s0;->D(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_28c
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v11}, Lcom/google/protobuf/s0;->n(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_29d
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v11}, Lcom/google/protobuf/s0;->r(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_2ae
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v11}, Lcom/google/protobuf/s0;->s(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_2bf
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v11}, Lcom/google/protobuf/s0;->v(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_2d0
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v11}, Lcom/google/protobuf/s0;->E(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_2e1
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v11}, Lcom/google/protobuf/s0;->w(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_2f2
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v11}, Lcom/google/protobuf/s0;->t(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_303
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v11}, Lcom/google/protobuf/s0;->p(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_314
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v11, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v11, v12}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v10}, Lcom/google/protobuf/s0;->B(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_325
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v11, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v11, v12}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v10}, Lcom/google/protobuf/s0;->A(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_336
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v11, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v11, v12}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v10}, Lcom/google/protobuf/s0;->z(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_347
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v11, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v11, v12}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v10}, Lcom/google/protobuf/s0;->y(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_358
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v11, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v11, v12}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v10}, Lcom/google/protobuf/s0;->q(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_369
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v11, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v11, v12}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v10}, Lcom/google/protobuf/s0;->D(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_37a
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2}, Lcom/google/protobuf/s0;->o(ILjava/util/List;Lcom/google/protobuf/Writer;)V

    goto/16 :goto_5a6

    :pswitch_38b
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-virtual {p0, v6}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v9

    invoke-static {v8, v7, p2, v9}, Lcom/google/protobuf/s0;->x(ILjava/util/List;Lcom/google/protobuf/Writer;Lcom/google/protobuf/r0;)V

    goto/16 :goto_5a6

    :pswitch_3a0
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2}, Lcom/google/protobuf/s0;->C(ILjava/util/List;Lcom/google/protobuf/Writer;)V

    goto/16 :goto_5a6

    :pswitch_3b1
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v11, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v11, v12}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v10}, Lcom/google/protobuf/s0;->n(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_3c2
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v11, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v11, v12}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v10}, Lcom/google/protobuf/s0;->r(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_3d3
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v11, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v11, v12}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v10}, Lcom/google/protobuf/s0;->s(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_3e4
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v11, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v11, v12}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v10}, Lcom/google/protobuf/s0;->v(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_3f5
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v11, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v11, v12}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v10}, Lcom/google/protobuf/s0;->E(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_406
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v11, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v11, v12}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v10}, Lcom/google/protobuf/s0;->w(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_417
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v11, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v11, v12}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v10}, Lcom/google/protobuf/s0;->t(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_428
    aget v8, v2, v6

    and-int/2addr v7, v12

    int-to-long v11, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v11, v12}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-static {v8, v7, p2, v10}, Lcom/google/protobuf/s0;->p(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    goto/16 :goto_5a6

    :pswitch_439
    invoke-virtual {p0, v6, p1}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {p0, v6}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v9

    invoke-virtual {v0, v8, v7, v9}, Lcom/google/protobuf/g;->d(ILjava/lang/Object;Lcom/google/protobuf/r0;)V

    goto/16 :goto_5a6

    :pswitch_450
    invoke-virtual {p0, v6, p1}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v9

    iget-object v7, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v7, v8, v9, v10}, Lcom/google/protobuf/CodedOutputStream;->writeSInt64(IJ)V

    goto/16 :goto_5a6

    :pswitch_465
    invoke-virtual {p0, v6, p1}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v7

    iget-object v9, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v9, v8, v7}, Lcom/google/protobuf/CodedOutputStream;->writeSInt32(II)V

    goto/16 :goto_5a6

    :pswitch_47a
    invoke-virtual {p0, v6, p1}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v9

    iget-object v7, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v7, v8, v9, v10}, Lcom/google/protobuf/CodedOutputStream;->writeSFixed64(IJ)V

    goto/16 :goto_5a6

    :pswitch_48f
    invoke-virtual {p0, v6, p1}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v7

    iget-object v9, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v9, v8, v7}, Lcom/google/protobuf/CodedOutputStream;->writeSFixed32(II)V

    goto/16 :goto_5a6

    :pswitch_4a4
    invoke-virtual {p0, v6, p1}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v7

    iget-object v9, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v9, v8, v7}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    goto/16 :goto_5a6

    :pswitch_4b9
    invoke-virtual {p0, v6, p1}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v7

    iget-object v9, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v9, v8, v7}, Lcom/google/protobuf/CodedOutputStream;->writeUInt32(II)V

    goto/16 :goto_5a6

    :pswitch_4ce
    invoke-virtual {p0, v6, p1}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/google/protobuf/ByteString;

    invoke-virtual {v0, v8, v7}, Lcom/google/protobuf/g;->a(ILcom/google/protobuf/ByteString;)V

    goto/16 :goto_5a6

    :pswitch_4e3
    invoke-virtual {p0, v6, p1}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {p0, v6}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v9

    invoke-virtual {v0, v8, v7, v9}, Lcom/google/protobuf/g;->g(ILjava/lang/Object;Lcom/google/protobuf/r0;)V

    goto/16 :goto_5a6

    :pswitch_4fa
    invoke-virtual {p0, v6, p1}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v8, v7, p2}, Lcom/google/protobuf/e0;->X(ILjava/lang/Object;Lcom/google/protobuf/Writer;)V

    goto/16 :goto_5a6

    :pswitch_50d
    invoke-virtual {p0, v6, p1}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->e(Ljava/lang/Object;J)Z

    move-result v7

    iget-object v9, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v9, v8, v7}, Lcom/google/protobuf/CodedOutputStream;->writeBool(IZ)V

    goto/16 :goto_5a6

    :pswitch_522
    invoke-virtual {p0, v6, p1}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v7

    invoke-virtual {v0, v8, v7}, Lcom/google/protobuf/g;->b(II)V

    goto/16 :goto_5a6

    :pswitch_535
    invoke-virtual {p0, v6, p1}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v9

    invoke-virtual {v0, v8, v9, v10}, Lcom/google/protobuf/g;->c(IJ)V

    goto :goto_5a6

    :pswitch_547
    invoke-virtual {p0, v6, p1}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v7

    invoke-virtual {v0, v8, v7}, Lcom/google/protobuf/g;->e(II)V

    goto :goto_5a6

    :pswitch_559
    invoke-virtual {p0, v6, p1}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v9

    iget-object v7, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v7, v8, v9, v10}, Lcom/google/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    goto :goto_5a6

    :pswitch_56d
    invoke-virtual {p0, v6, p1}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v9

    invoke-virtual {v0, v8, v9, v10}, Lcom/google/protobuf/g;->f(IJ)V

    goto :goto_5a6

    :pswitch_57f
    invoke-virtual {p0, v6, p1}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->i(Ljava/lang/Object;J)F

    move-result v7

    iget-object v9, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v9, v8, v7}, Lcom/google/protobuf/CodedOutputStream;->writeFloat(IF)V

    goto :goto_5a6

    :pswitch_593
    invoke-virtual {p0, v6, p1}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5a6

    and-int/2addr v7, v12

    int-to-long v9, v7

    sget-object v7, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v7, p1, v9, v10}, Lcom/google/protobuf/x0$e;->h(Ljava/lang/Object;J)D

    move-result-wide v9

    iget-object v7, v0, Lcom/google/protobuf/g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v7, v8, v9, v10}, Lcom/google/protobuf/CodedOutputStream;->writeDouble(ID)V

    :cond_5a6
    :goto_5a6
    add-int/lit8 v6, v6, -0x3

    goto/16 :goto_64

    :cond_5aa
    :goto_5aa
    if-eqz v5, :cond_5bf

    invoke-virtual {v1, p2, v5}, Lcom/google/protobuf/j;->j(Lcom/google/protobuf/Writer;Ljava/util/Map$Entry;)V

    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_5bd

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    move-object v5, p1

    goto :goto_5aa

    :cond_5bd
    move-object v5, v4

    goto :goto_5aa

    :cond_5bf
    return-void

    :cond_5c0
    invoke-virtual {p0, p1, p2}, Lcom/google/protobuf/e0;->V(Ljava/lang/Object;Lcom/google/protobuf/Writer;)V

    return-void

    :pswitch_data_5c4
    .packed-switch 0x0
        :pswitch_593
        :pswitch_57f
        :pswitch_56d
        :pswitch_559
        :pswitch_547
        :pswitch_535
        :pswitch_522
        :pswitch_50d
        :pswitch_4fa
        :pswitch_4e3
        :pswitch_4ce
        :pswitch_4b9
        :pswitch_4a4
        :pswitch_48f
        :pswitch_47a
        :pswitch_465
        :pswitch_450
        :pswitch_439
        :pswitch_428
        :pswitch_417
        :pswitch_406
        :pswitch_3f5
        :pswitch_3e4
        :pswitch_3d3
        :pswitch_3c2
        :pswitch_3b1
        :pswitch_3a0
        :pswitch_38b
        :pswitch_37a
        :pswitch_369
        :pswitch_358
        :pswitch_347
        :pswitch_336
        :pswitch_325
        :pswitch_314
        :pswitch_303
        :pswitch_2f2
        :pswitch_2e1
        :pswitch_2d0
        :pswitch_2bf
        :pswitch_2ae
        :pswitch_29d
        :pswitch_28c
        :pswitch_27b
        :pswitch_26a
        :pswitch_259
        :pswitch_248
        :pswitch_237
        :pswitch_226
        :pswitch_211
        :pswitch_204
        :pswitch_1e9
        :pswitch_1ce
        :pswitch_1bd
        :pswitch_1aa
        :pswitch_199
        :pswitch_188
        :pswitch_177
        :pswitch_15c
        :pswitch_149
        :pswitch_132
        :pswitch_11d
        :pswitch_10a
        :pswitch_f7
        :pswitch_e4
        :pswitch_d1
        :pswitch_be
        :pswitch_ab
        :pswitch_94
    .end packed-switch
.end method

.method public final e(Lcom/google/protobuf/AbstractMessageLite;)I
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v6, Lcom/google/protobuf/e0;->r:Lsun/misc/Unsafe;

    const/4 v7, 0x0

    const v8, 0xfffff

    const/4 v2, 0x0

    const v3, 0xfffff

    const/4 v4, 0x0

    const/4 v9, 0x0

    :goto_10
    iget-object v5, v0, Lcom/google/protobuf/e0;->a:[I

    array-length v10, v5

    if-ge v2, v10, :cond_690

    invoke-virtual {v0, v2}, Lcom/google/protobuf/e0;->U(I)I

    move-result v10

    invoke-static {v10}, Lcom/google/protobuf/e0;->T(I)I

    move-result v11

    aget v12, v5, v2

    add-int/lit8 v13, v2, 0x2

    aget v5, v5, v13

    and-int v13, v5, v8

    const/16 v14, 0x11

    const/4 v15, 0x1

    if-gt v11, v14, :cond_3c

    if-eq v13, v3, :cond_37

    if-ne v13, v8, :cond_30

    const/4 v4, 0x0

    goto :goto_36

    :cond_30
    int-to-long v3, v13

    invoke-virtual {v6, v1, v3, v4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v3

    move v4, v3

    :goto_36
    move v3, v13

    :cond_37
    ushr-int/lit8 v5, v5, 0x14

    shl-int v5, v15, v5

    goto :goto_3d

    :cond_3c
    const/4 v5, 0x0

    :goto_3d
    and-int/2addr v10, v8

    move/from16 v16, v9

    int-to-long v8, v10

    sget-object v10, Lcom/google/protobuf/FieldType;->DOUBLE_LIST_PACKED:Lcom/google/protobuf/FieldType;

    invoke-virtual {v10}, Lcom/google/protobuf/FieldType;->id()I

    move-result v10

    if-lt v11, v10, :cond_52

    sget-object v10, Lcom/google/protobuf/FieldType;->SINT64_LIST_PACKED:Lcom/google/protobuf/FieldType;

    invoke-virtual {v10}, Lcom/google/protobuf/FieldType;->id()I

    move-result v10

    if-gt v11, v10, :cond_52

    goto :goto_53

    :cond_52
    const/4 v13, 0x0

    :goto_53
    const-wide/16 v14, 0x0

    iget-boolean v10, v0, Lcom/google/protobuf/e0;->h:Z

    packed-switch v11, :pswitch_data_6b0

    goto/16 :goto_687

    :pswitch_5c
    invoke-virtual {v0, v12, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_687

    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/protobuf/MessageLite;

    invoke-virtual {v0, v2}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v8

    invoke-static {v12, v5, v8}, Lcom/google/protobuf/CodedOutputStream;->computeGroupSize(ILcom/google/protobuf/MessageLite;Lcom/google/protobuf/r0;)I

    move-result v5

    :goto_70
    add-int v9, v5, v16

    goto/16 :goto_689

    :pswitch_74
    invoke-virtual {v0, v12, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_687

    invoke-static {v1, v8, v9}, Lcom/google/protobuf/e0;->E(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v12, v8, v9}, Lcom/google/protobuf/CodedOutputStream;->computeSInt64Size(IJ)I

    move-result v5

    goto :goto_70

    :pswitch_83
    invoke-virtual {v0, v12, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_687

    invoke-static {v1, v8, v9}, Lcom/google/protobuf/e0;->D(Ljava/lang/Object;J)I

    move-result v5

    invoke-static {v12, v5}, Lcom/google/protobuf/CodedOutputStream;->computeSInt32Size(II)I

    move-result v5

    goto :goto_70

    :pswitch_92
    invoke-virtual {v0, v12, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_687

    invoke-static {v12, v14, v15}, Lcom/google/protobuf/CodedOutputStream;->computeSFixed64Size(IJ)I

    move-result v5

    goto :goto_70

    :pswitch_9d
    invoke-virtual {v0, v12, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_687

    invoke-static {v12, v7}, Lcom/google/protobuf/CodedOutputStream;->computeSFixed32Size(II)I

    move-result v5

    goto :goto_70

    :pswitch_a8
    invoke-virtual {v0, v12, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_687

    invoke-static {v1, v8, v9}, Lcom/google/protobuf/e0;->D(Ljava/lang/Object;J)I

    move-result v5

    invoke-static {v12, v5}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v5

    goto :goto_70

    :pswitch_b7
    invoke-virtual {v0, v12, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_687

    invoke-static {v1, v8, v9}, Lcom/google/protobuf/e0;->D(Ljava/lang/Object;J)I

    move-result v5

    invoke-static {v12, v5}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32Size(II)I

    move-result v5

    goto :goto_70

    :pswitch_c6
    invoke-virtual {v0, v12, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_687

    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/protobuf/ByteString;

    invoke-static {v12, v5}, Lcom/google/protobuf/CodedOutputStream;->computeBytesSize(ILcom/google/protobuf/ByteString;)I

    move-result v5

    goto :goto_70

    :pswitch_d7
    invoke-virtual {v0, v12, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_687

    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v2}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v8

    sget-object v9, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    instance-of v9, v5, Lcom/google/protobuf/LazyFieldLite;

    if-eqz v9, :cond_f3

    check-cast v5, Lcom/google/protobuf/LazyFieldLite;

    invoke-static {v12, v5}, Lcom/google/protobuf/CodedOutputStream;->computeLazyFieldSize(ILcom/google/protobuf/LazyFieldLite;)I

    move-result v5

    goto/16 :goto_70

    :cond_f3
    check-cast v5, Lcom/google/protobuf/MessageLite;

    invoke-static {v12, v5, v8}, Lcom/google/protobuf/CodedOutputStream;->computeMessageSize(ILcom/google/protobuf/MessageLite;Lcom/google/protobuf/r0;)I

    move-result v5

    goto/16 :goto_70

    :pswitch_fb
    invoke-virtual {v0, v12, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_687

    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    instance-of v8, v5, Lcom/google/protobuf/ByteString;

    if-eqz v8, :cond_114

    check-cast v5, Lcom/google/protobuf/ByteString;

    invoke-static {v12, v5}, Lcom/google/protobuf/CodedOutputStream;->computeBytesSize(ILcom/google/protobuf/ByteString;)I

    move-result v5

    :goto_10f
    add-int v5, v5, v16

    move v9, v5

    goto/16 :goto_689

    :cond_114
    check-cast v5, Ljava/lang/String;

    invoke-static {v12, v5}, Lcom/google/protobuf/CodedOutputStream;->computeStringSize(ILjava/lang/String;)I

    move-result v5

    goto :goto_10f

    :pswitch_11b
    invoke-virtual {v0, v12, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_687

    const/4 v10, 0x1

    invoke-static {v12, v10}, Lcom/google/protobuf/CodedOutputStream;->computeBoolSize(IZ)I

    move-result v5

    goto/16 :goto_70

    :pswitch_128
    invoke-virtual {v0, v12, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_687

    invoke-static {v12, v7}, Lcom/google/protobuf/CodedOutputStream;->computeFixed32Size(II)I

    move-result v5

    goto/16 :goto_70

    :pswitch_134
    invoke-virtual {v0, v12, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_687

    invoke-static {v12, v14, v15}, Lcom/google/protobuf/CodedOutputStream;->computeFixed64Size(IJ)I

    move-result v5

    goto/16 :goto_70

    :pswitch_140
    invoke-virtual {v0, v12, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_687

    invoke-static {v1, v8, v9}, Lcom/google/protobuf/e0;->D(Ljava/lang/Object;J)I

    move-result v5

    invoke-static {v12, v5}, Lcom/google/protobuf/CodedOutputStream;->computeInt32Size(II)I

    move-result v5

    goto/16 :goto_70

    :pswitch_150
    invoke-virtual {v0, v12, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_687

    invoke-static {v1, v8, v9}, Lcom/google/protobuf/e0;->E(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v12, v8, v9}, Lcom/google/protobuf/CodedOutputStream;->computeUInt64Size(IJ)I

    move-result v5

    goto/16 :goto_70

    :pswitch_160
    invoke-virtual {v0, v12, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_687

    invoke-static {v1, v8, v9}, Lcom/google/protobuf/e0;->E(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v12, v8, v9}, Lcom/google/protobuf/CodedOutputStream;->computeInt64Size(IJ)I

    move-result v5

    goto/16 :goto_70

    :pswitch_170
    invoke-virtual {v0, v12, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_687

    const/4 v5, 0x0

    invoke-static {v12, v5}, Lcom/google/protobuf/CodedOutputStream;->computeFloatSize(IF)I

    move-result v5

    goto/16 :goto_70

    :pswitch_17d
    invoke-virtual {v0, v12, v2, v1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_687

    const-wide/16 v8, 0x0

    invoke-static {v12, v8, v9}, Lcom/google/protobuf/CodedOutputStream;->computeDoubleSize(ID)I

    move-result v5

    goto/16 :goto_70

    :pswitch_18b
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v2}, Lcom/google/protobuf/e0;->o(I)Ljava/lang/Object;

    move-result-object v8

    iget-object v9, v0, Lcom/google/protobuf/e0;->p:Lcom/google/protobuf/y;

    invoke-interface {v9, v12, v5, v8}, Lcom/google/protobuf/y;->g(ILjava/lang/Object;Ljava/lang/Object;)I

    move-result v5

    goto/16 :goto_70

    :pswitch_19b
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-virtual {v0, v2}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v8

    sget-object v9, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v9

    if-nez v9, :cond_1af

    const/4 v11, 0x0

    goto :goto_1c1

    :cond_1af
    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_1b1
    if-ge v10, v9, :cond_1c1

    invoke-interface {v5, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/google/protobuf/MessageLite;

    invoke-static {v12, v13, v8}, Lcom/google/protobuf/CodedOutputStream;->computeGroupSize(ILcom/google/protobuf/MessageLite;Lcom/google/protobuf/r0;)I

    move-result v13

    add-int/2addr v11, v13

    add-int/lit8 v10, v10, 0x1

    goto :goto_1b1

    :cond_1c1
    :goto_1c1
    add-int v9, v16, v11

    goto/16 :goto_689

    :pswitch_1c5
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v5}, Lcom/google/protobuf/s0;->g(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_687

    if-eqz v10, :cond_1d7

    int-to-long v8, v13

    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_1d7
    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    invoke-static {v5}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    :goto_1df
    add-int/2addr v9, v8

    add-int/2addr v9, v5

    add-int v9, v9, v16

    goto/16 :goto_689

    :pswitch_1e5
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v5}, Lcom/google/protobuf/s0;->f(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_687

    if-eqz v10, :cond_1f7

    int-to-long v8, v13

    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_1f7
    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    invoke-static {v5}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto :goto_1df

    :pswitch_200
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    sget-object v8, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    mul-int/lit8 v5, v5, 0x8

    if-lez v5, :cond_687

    if-eqz v10, :cond_216

    int-to-long v8, v13

    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_216
    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    invoke-static {v5}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto :goto_1df

    :pswitch_21f
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    sget-object v8, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    mul-int/lit8 v5, v5, 0x4

    if-lez v5, :cond_687

    if-eqz v10, :cond_235

    int-to-long v8, v13

    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_235
    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    invoke-static {v5}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto :goto_1df

    :pswitch_23e
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v5}, Lcom/google/protobuf/s0;->a(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_687

    if-eqz v10, :cond_250

    int-to-long v8, v13

    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_250
    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    invoke-static {v5}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto :goto_1df

    :pswitch_259
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v5}, Lcom/google/protobuf/s0;->h(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_687

    if-eqz v10, :cond_26b

    int-to-long v8, v13

    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_26b
    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    invoke-static {v5}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1df

    :pswitch_275
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    sget-object v8, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_687

    if-eqz v10, :cond_289

    int-to-long v8, v13

    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_289
    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    invoke-static {v5}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1df

    :pswitch_293
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    sget-object v8, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    mul-int/lit8 v5, v5, 0x4

    if-lez v5, :cond_687

    if-eqz v10, :cond_2a9

    int-to-long v8, v13

    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_2a9
    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    invoke-static {v5}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1df

    :pswitch_2b3
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    sget-object v8, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    mul-int/lit8 v5, v5, 0x8

    if-lez v5, :cond_687

    if-eqz v10, :cond_2c9

    int-to-long v8, v13

    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_2c9
    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    invoke-static {v5}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1df

    :pswitch_2d3
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v5}, Lcom/google/protobuf/s0;->d(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_687

    if-eqz v10, :cond_2e5

    int-to-long v8, v13

    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_2e5
    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    invoke-static {v5}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1df

    :pswitch_2ef
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v5}, Lcom/google/protobuf/s0;->i(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_687

    if-eqz v10, :cond_301

    int-to-long v8, v13

    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_301
    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    invoke-static {v5}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1df

    :pswitch_30b
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v5}, Lcom/google/protobuf/s0;->e(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_687

    if-eqz v10, :cond_31d

    int-to-long v8, v13

    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_31d
    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    invoke-static {v5}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1df

    :pswitch_327
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    sget-object v8, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    mul-int/lit8 v5, v5, 0x4

    if-lez v5, :cond_687

    if-eqz v10, :cond_33d

    int-to-long v8, v13

    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_33d
    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    invoke-static {v5}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1df

    :pswitch_347
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    sget-object v8, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    mul-int/lit8 v5, v5, 0x8

    if-lez v5, :cond_687

    if-eqz v10, :cond_35d

    int-to-long v8, v13

    invoke-virtual {v6, v1, v8, v9, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_35d
    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v8

    invoke-static {v5}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v9

    goto/16 :goto_1df

    :pswitch_367
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    sget-object v8, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    if-nez v8, :cond_377

    :goto_375
    const/4 v9, 0x0

    goto :goto_382

    :cond_377
    invoke-static {v5}, Lcom/google/protobuf/s0;->g(Ljava/util/List;)I

    move-result v5

    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v9

    :goto_37f
    mul-int v9, v9, v8

    add-int/2addr v9, v5

    :cond_382
    :goto_382
    add-int v9, v16, v9

    goto/16 :goto_689

    :pswitch_386
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    sget-object v8, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    if-nez v8, :cond_395

    goto :goto_375

    :cond_395
    invoke-static {v5}, Lcom/google/protobuf/s0;->f(Ljava/util/List;)I

    move-result v5

    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v9

    goto :goto_37f

    :pswitch_39e
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v12, v5}, Lcom/google/protobuf/s0;->c(ILjava/util/List;)I

    move-result v5

    goto/16 :goto_70

    :pswitch_3aa
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v12, v5}, Lcom/google/protobuf/s0;->b(ILjava/util/List;)I

    move-result v5

    goto/16 :goto_70

    :pswitch_3b6
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    sget-object v8, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    if-nez v8, :cond_3c5

    goto :goto_375

    :cond_3c5
    invoke-static {v5}, Lcom/google/protobuf/s0;->a(Ljava/util/List;)I

    move-result v5

    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v9

    goto :goto_37f

    :pswitch_3ce
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    sget-object v8, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    if-nez v8, :cond_3dd

    goto :goto_375

    :cond_3dd
    invoke-static {v5}, Lcom/google/protobuf/s0;->h(Ljava/util/List;)I

    move-result v5

    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v9

    goto :goto_37f

    :pswitch_3e6
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    sget-object v8, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    if-nez v8, :cond_3f5

    goto :goto_375

    :cond_3f5
    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v9

    mul-int v9, v9, v8

    const/4 v8, 0x0

    :goto_3fc
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    if-ge v8, v10, :cond_382

    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/google/protobuf/ByteString;

    invoke-static {v10}, Lcom/google/protobuf/CodedOutputStream;->computeBytesSizeNoTag(Lcom/google/protobuf/ByteString;)I

    move-result v10

    add-int/2addr v9, v10

    add-int/lit8 v8, v8, 0x1

    goto :goto_3fc

    :pswitch_410
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-virtual {v0, v2}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v8

    sget-object v9, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v9

    if-nez v9, :cond_424

    const/4 v10, 0x0

    goto :goto_448

    :cond_424
    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v10

    mul-int v10, v10, v9

    const/4 v11, 0x0

    :goto_42b
    if-ge v11, v9, :cond_448

    invoke-interface {v5, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    instance-of v13, v12, Lcom/google/protobuf/LazyFieldLite;

    if-eqz v13, :cond_43e

    check-cast v12, Lcom/google/protobuf/LazyFieldLite;

    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeLazyFieldSizeNoTag(Lcom/google/protobuf/LazyFieldLite;)I

    move-result v12

    :goto_43b
    add-int/2addr v12, v10

    move v10, v12

    goto :goto_445

    :cond_43e
    check-cast v12, Lcom/google/protobuf/MessageLite;

    invoke-static {v12, v8}, Lcom/google/protobuf/CodedOutputStream;->computeMessageSizeNoTag(Lcom/google/protobuf/MessageLite;Lcom/google/protobuf/r0;)I

    move-result v12

    goto :goto_43b

    :goto_445
    add-int/lit8 v11, v11, 0x1

    goto :goto_42b

    :cond_448
    :goto_448
    add-int v9, v16, v10

    goto/16 :goto_689

    :pswitch_44c
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    sget-object v8, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    if-nez v8, :cond_45c

    goto/16 :goto_375

    :cond_45c
    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v9

    mul-int v9, v9, v8

    instance-of v10, v5, Lcom/google/protobuf/LazyStringList;

    if-eqz v10, :cond_486

    check-cast v5, Lcom/google/protobuf/LazyStringList;

    const/4 v10, 0x0

    :goto_469
    if-ge v10, v8, :cond_382

    invoke-interface {v5, v10}, Lcom/google/protobuf/LazyStringList;->getRaw(I)Ljava/lang/Object;

    move-result-object v11

    instance-of v12, v11, Lcom/google/protobuf/ByteString;

    if-eqz v12, :cond_47c

    check-cast v11, Lcom/google/protobuf/ByteString;

    invoke-static {v11}, Lcom/google/protobuf/CodedOutputStream;->computeBytesSizeNoTag(Lcom/google/protobuf/ByteString;)I

    move-result v11

    :goto_479
    add-int/2addr v11, v9

    move v9, v11

    goto :goto_483

    :cond_47c
    check-cast v11, Ljava/lang/String;

    invoke-static {v11}, Lcom/google/protobuf/CodedOutputStream;->computeStringSizeNoTag(Ljava/lang/String;)I

    move-result v11

    goto :goto_479

    :goto_483
    add-int/lit8 v10, v10, 0x1

    goto :goto_469

    :cond_486
    const/4 v10, 0x0

    :goto_487
    if-ge v10, v8, :cond_382

    invoke-interface {v5, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    instance-of v12, v11, Lcom/google/protobuf/ByteString;

    if-eqz v12, :cond_49a

    check-cast v11, Lcom/google/protobuf/ByteString;

    invoke-static {v11}, Lcom/google/protobuf/CodedOutputStream;->computeBytesSizeNoTag(Lcom/google/protobuf/ByteString;)I

    move-result v11

    :goto_497
    add-int/2addr v11, v9

    move v9, v11

    goto :goto_4a1

    :cond_49a
    check-cast v11, Ljava/lang/String;

    invoke-static {v11}, Lcom/google/protobuf/CodedOutputStream;->computeStringSizeNoTag(Ljava/lang/String;)I

    move-result v11

    goto :goto_497

    :goto_4a1
    add-int/lit8 v10, v10, 0x1

    goto :goto_487

    :pswitch_4a4
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    sget-object v8, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-nez v5, :cond_4b4

    const/4 v8, 0x0

    goto :goto_4bb

    :cond_4b4
    const/4 v10, 0x1

    invoke-static {v12, v10}, Lcom/google/protobuf/CodedOutputStream;->computeBoolSize(IZ)I

    move-result v8

    mul-int v8, v8, v5

    :goto_4bb
    add-int v9, v16, v8

    goto/16 :goto_689

    :pswitch_4bf
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v12, v5}, Lcom/google/protobuf/s0;->b(ILjava/util/List;)I

    move-result v5

    goto/16 :goto_70

    :pswitch_4cb
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v12, v5}, Lcom/google/protobuf/s0;->c(ILjava/util/List;)I

    move-result v5

    goto/16 :goto_70

    :pswitch_4d7
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    sget-object v8, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    if-nez v8, :cond_4e7

    goto/16 :goto_375

    :cond_4e7
    invoke-static {v5}, Lcom/google/protobuf/s0;->d(Ljava/util/List;)I

    move-result v5

    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v9

    goto/16 :goto_37f

    :pswitch_4f1
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    sget-object v8, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    if-nez v8, :cond_501

    goto/16 :goto_375

    :cond_501
    invoke-static {v5}, Lcom/google/protobuf/s0;->i(Ljava/util/List;)I

    move-result v5

    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v9

    goto/16 :goto_37f

    :pswitch_50b
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    sget-object v8, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    if-nez v8, :cond_51b

    goto/16 :goto_375

    :cond_51b
    invoke-static {v5}, Lcom/google/protobuf/s0;->e(Ljava/util/List;)I

    move-result v8

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v12}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v9

    mul-int v9, v9, v5

    add-int/2addr v9, v8

    goto/16 :goto_382

    :pswitch_52c
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v12, v5}, Lcom/google/protobuf/s0;->b(ILjava/util/List;)I

    move-result v5

    goto/16 :goto_70

    :pswitch_538
    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v12, v5}, Lcom/google/protobuf/s0;->c(ILjava/util/List;)I

    move-result v5

    goto/16 :goto_70

    :pswitch_544
    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_687

    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/protobuf/MessageLite;

    invoke-virtual {v0, v2}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v8

    invoke-static {v12, v5, v8}, Lcom/google/protobuf/CodedOutputStream;->computeGroupSize(ILcom/google/protobuf/MessageLite;Lcom/google/protobuf/r0;)I

    move-result v5

    goto/16 :goto_70

    :pswitch_55a
    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_56e

    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v12, v8, v9}, Lcom/google/protobuf/CodedOutputStream;->computeSInt64Size(IJ)I

    move-result v0

    :goto_568
    add-int v9, v0, v16

    :goto_56a
    move-object/from16 v0, p0

    goto/16 :goto_689

    :cond_56e
    move-object/from16 v0, p0

    goto/16 :goto_687

    :pswitch_572
    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_56e

    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-static {v12, v0}, Lcom/google/protobuf/CodedOutputStream;->computeSInt32Size(II)I

    move-result v0

    goto :goto_568

    :pswitch_581
    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_593

    invoke-static {v12, v14, v15}, Lcom/google/protobuf/CodedOutputStream;->computeSFixed64Size(IJ)I

    move-result v0

    :goto_58b
    add-int v9, v0, v16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto/16 :goto_689

    :cond_593
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto/16 :goto_687

    :pswitch_599
    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_593

    invoke-static {v12, v7}, Lcom/google/protobuf/CodedOutputStream;->computeSFixed32Size(II)I

    move-result v0

    goto :goto_58b

    :pswitch_5a4
    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_56e

    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-static {v12, v0}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v0

    goto :goto_568

    :pswitch_5b3
    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_56e

    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-static {v12, v0}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32Size(II)I

    move-result v0

    goto :goto_568

    :pswitch_5c2
    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_56e

    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/protobuf/ByteString;

    invoke-static {v12, v0}, Lcom/google/protobuf/CodedOutputStream;->computeBytesSize(ILcom/google/protobuf/ByteString;)I

    move-result v0

    goto :goto_568

    :pswitch_5d3
    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_687

    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v2}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v8

    sget-object v9, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    instance-of v9, v5, Lcom/google/protobuf/LazyFieldLite;

    if-eqz v9, :cond_5ef

    check-cast v5, Lcom/google/protobuf/LazyFieldLite;

    invoke-static {v12, v5}, Lcom/google/protobuf/CodedOutputStream;->computeLazyFieldSize(ILcom/google/protobuf/LazyFieldLite;)I

    move-result v5

    goto/16 :goto_70

    :cond_5ef
    check-cast v5, Lcom/google/protobuf/MessageLite;

    invoke-static {v12, v5, v8}, Lcom/google/protobuf/CodedOutputStream;->computeMessageSize(ILcom/google/protobuf/MessageLite;Lcom/google/protobuf/r0;)I

    move-result v5

    goto/16 :goto_70

    :pswitch_5f7
    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_56e

    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    instance-of v5, v0, Lcom/google/protobuf/ByteString;

    if-eqz v5, :cond_610

    check-cast v0, Lcom/google/protobuf/ByteString;

    invoke-static {v12, v0}, Lcom/google/protobuf/CodedOutputStream;->computeBytesSize(ILcom/google/protobuf/ByteString;)I

    move-result v0

    :goto_60b
    add-int v0, v0, v16

    move v9, v0

    goto/16 :goto_56a

    :cond_610
    check-cast v0, Ljava/lang/String;

    invoke-static {v12, v0}, Lcom/google/protobuf/CodedOutputStream;->computeStringSize(ILjava/lang/String;)I

    move-result v0

    goto :goto_60b

    :pswitch_617
    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_593

    const/4 v10, 0x1

    invoke-static {v12, v10}, Lcom/google/protobuf/CodedOutputStream;->computeBoolSize(IZ)I

    move-result v0

    goto/16 :goto_58b

    :pswitch_624
    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_593

    invoke-static {v12, v7}, Lcom/google/protobuf/CodedOutputStream;->computeFixed32Size(II)I

    move-result v0

    goto/16 :goto_58b

    :pswitch_630
    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_593

    invoke-static {v12, v14, v15}, Lcom/google/protobuf/CodedOutputStream;->computeFixed64Size(IJ)I

    move-result v0

    goto/16 :goto_58b

    :pswitch_63c
    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_56e

    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-static {v12, v0}, Lcom/google/protobuf/CodedOutputStream;->computeInt32Size(II)I

    move-result v0

    goto/16 :goto_568

    :pswitch_64c
    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_56e

    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v12, v8, v9}, Lcom/google/protobuf/CodedOutputStream;->computeUInt64Size(IJ)I

    move-result v0

    goto/16 :goto_568

    :pswitch_65c
    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_56e

    invoke-virtual {v6, v1, v8, v9}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v12, v8, v9}, Lcom/google/protobuf/CodedOutputStream;->computeInt64Size(IJ)I

    move-result v0

    goto/16 :goto_568

    :pswitch_66c
    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_593

    const/4 v5, 0x0

    invoke-static {v12, v5}, Lcom/google/protobuf/CodedOutputStream;->computeFloatSize(IF)I

    move-result v0

    goto/16 :goto_58b

    :pswitch_679
    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/e0;->s(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_687

    const-wide/16 v8, 0x0

    invoke-static {v12, v8, v9}, Lcom/google/protobuf/CodedOutputStream;->computeDoubleSize(ID)I

    move-result v5

    goto/16 :goto_70

    :cond_687
    :goto_687
    move/from16 v9, v16

    :goto_689
    add-int/lit8 v2, v2, 0x3

    const v8, 0xfffff

    goto/16 :goto_10

    :cond_690
    move/from16 v16, v9

    iget-object v2, v0, Lcom/google/protobuf/e0;->n:Lcom/google/protobuf/v0;

    invoke-virtual {v2, v1}, Lcom/google/protobuf/v0;->g(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/google/protobuf/v0;->h(Ljava/lang/Object;)I

    move-result v2

    add-int v2, v2, v16

    iget-boolean v3, v0, Lcom/google/protobuf/e0;->f:Z

    if-eqz v3, :cond_6ae

    iget-object v3, v0, Lcom/google/protobuf/e0;->o:Lcom/google/protobuf/j;

    invoke-virtual {v3, v1}, Lcom/google/protobuf/j;->c(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/protobuf/FieldSet;->i()I

    move-result v1

    add-int/2addr v1, v2

    return v1

    :cond_6ae
    return v2

    nop

    :pswitch_data_6b0
    .packed-switch 0x0
        :pswitch_679
        :pswitch_66c
        :pswitch_65c
        :pswitch_64c
        :pswitch_63c
        :pswitch_630
        :pswitch_624
        :pswitch_617
        :pswitch_5f7
        :pswitch_5d3
        :pswitch_5c2
        :pswitch_5b3
        :pswitch_5a4
        :pswitch_599
        :pswitch_581
        :pswitch_572
        :pswitch_55a
        :pswitch_544
        :pswitch_538
        :pswitch_52c
        :pswitch_50b
        :pswitch_4f1
        :pswitch_4d7
        :pswitch_4cb
        :pswitch_4bf
        :pswitch_4a4
        :pswitch_44c
        :pswitch_410
        :pswitch_3e6
        :pswitch_3ce
        :pswitch_3b6
        :pswitch_3aa
        :pswitch_39e
        :pswitch_386
        :pswitch_367
        :pswitch_347
        :pswitch_327
        :pswitch_30b
        :pswitch_2ef
        :pswitch_2d3
        :pswitch_2b3
        :pswitch_293
        :pswitch_275
        :pswitch_259
        :pswitch_23e
        :pswitch_21f
        :pswitch_200
        :pswitch_1e5
        :pswitch_1c5
        :pswitch_19b
        :pswitch_18b
        :pswitch_17d
        :pswitch_170
        :pswitch_160
        :pswitch_150
        :pswitch_140
        :pswitch_134
        :pswitch_128
        :pswitch_11b
        :pswitch_fb
        :pswitch_d7
        :pswitch_c6
        :pswitch_b7
        :pswitch_a8
        :pswitch_9d
        :pswitch_92
        :pswitch_83
        :pswitch_74
        :pswitch_5c
    .end packed-switch
.end method

.method public final f(Ljava/lang/Object;Lcom/google/protobuf/f;Lcom/google/protobuf/ExtensionRegistryLite;)V
    .registers 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v4, p3

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static/range {p1 .. p1}, Lcom/google/protobuf/e0;->k(Ljava/lang/Object;)V

    iget-object v5, v1, Lcom/google/protobuf/e0;->n:Lcom/google/protobuf/v0;

    iget-object v8, v1, Lcom/google/protobuf/e0;->i:[I

    iget v9, v1, Lcom/google/protobuf/e0;->k:I

    iget v10, v1, Lcom/google/protobuf/e0;->j:I

    const/4 v6, 0x0

    const/4 v12, 0x0

    :goto_14
    :try_start_14
    invoke-virtual/range {p2 .. p2}, Lcom/google/protobuf/f;->a()I

    move-result v2
    :try_end_18
    .catchall {:try_start_14 .. :try_end_18} :catchall_88d

    :try_start_18
    iget v0, v1, Lcom/google/protobuf/e0;->c:I

    const/4 v13, 0x0

    if-lt v2, v0, :cond_2c

    iget v0, v1, Lcom/google/protobuf/e0;->d:I

    if-gt v2, v0, :cond_2c

    invoke-virtual {v1, v2, v13}, Lcom/google/protobuf/e0;->Q(II)I

    move-result v0
    :try_end_25
    .catchall {:try_start_18 .. :try_end_25} :catchall_88a

    move v3, v0

    goto :goto_2e

    :goto_27
    move-object/from16 v2, p1

    move-object v15, v6

    goto/16 :goto_9b

    :cond_2c
    const/4 v0, -0x1

    const/4 v3, -0x1

    :goto_2e
    if-gez v3, :cond_de

    const v0, 0x7fffffff

    if-ne v2, v0, :cond_52

    move-object v4, v6

    :goto_36
    if-ge v10, v9, :cond_48

    aget v3, v8, v10

    move-object/from16 v6, p1

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v6}, Lcom/google/protobuf/e0;->m(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/protobuf/v0;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v14, v1

    move-object v1, v2

    add-int/lit8 v10, v10, 0x1

    move-object v1, v14

    goto :goto_36

    :cond_48
    move-object v14, v1

    move-object/from16 v1, p1

    if-eqz v4, :cond_880

    invoke-virtual {v5, v1, v4}, Lcom/google/protobuf/v0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_880

    :cond_52
    move-object v14, v1

    move-object/from16 v1, p1

    :try_start_55
    iget-boolean v0, v14, Lcom/google/protobuf/e0;->f:Z
    :try_end_57
    .catchall {:try_start_55 .. :try_end_57} :catchall_d7

    move v3, v0

    iget-object v0, v14, Lcom/google/protobuf/e0;->o:Lcom/google/protobuf/j;

    if-nez v3, :cond_5e

    const/4 v3, 0x0

    goto :goto_65

    :cond_5e
    :try_start_5e
    iget-object v3, v14, Lcom/google/protobuf/e0;->e:Lcom/google/protobuf/MessageLite;

    invoke-virtual {v0, v4, v3, v2}, Lcom/google/protobuf/j;->b(Lcom/google/protobuf/ExtensionRegistryLite;Lcom/google/protobuf/MessageLite;I)Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    move-result-object v2
    :try_end_64
    .catchall {:try_start_5e .. :try_end_64} :catchall_d7

    move-object v3, v2

    :goto_65
    if-eqz v3, :cond_89

    if-nez v12, :cond_6d

    :try_start_69
    invoke-virtual {v0, v1}, Lcom/google/protobuf/j;->d(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object v12
    :try_end_6d
    .catchall {:try_start_69 .. :try_end_6d} :catchall_72

    :cond_6d
    move-object/from16 v2, p2

    move-object v7, v5

    move-object v5, v12

    goto :goto_78

    :catchall_72
    move-exception v0

    move-object v2, v1

    :goto_74
    move/from16 v19, v10

    goto/16 :goto_893

    :goto_78
    :try_start_78
    invoke-virtual/range {v0 .. v7}, Lcom/google/protobuf/j;->g(Ljava/lang/Object;Lcom/google/protobuf/f;Ljava/lang/Object;Lcom/google/protobuf/ExtensionRegistryLite;Lcom/google/protobuf/FieldSet;Ljava/lang/Object;Lcom/google/protobuf/v0;)Ljava/lang/Object;

    move-result-object v6
    :try_end_7c
    .catchall {:try_start_78 .. :try_end_7c} :catchall_84

    move-object v12, v5

    move-object v5, v4

    move-object v4, v2

    move-object v2, v1

    :goto_80
    move-object v4, v5

    move-object v5, v7

    move-object v1, v14

    goto :goto_14

    :catchall_84
    move-exception v0

    move-object v2, v1

    move-object v15, v6

    move-object v5, v7

    goto :goto_74

    :cond_89
    move-object v2, v1

    move-object v7, v5

    move-object v15, v6

    move-object v5, v4

    move-object/from16 v4, p2

    :try_start_8f
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_92
    .catchall {:try_start_8f .. :try_end_92} :catchall_cf

    if-nez v15, :cond_a0

    :try_start_94
    invoke-virtual {v7, v2}, Lcom/google/protobuf/v0;->f(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v6
    :try_end_98
    .catchall {:try_start_94 .. :try_end_98} :catchall_99

    goto :goto_a1

    :catchall_99
    move-exception v0

    move-object v5, v7

    :goto_9b
    move/from16 v19, v10

    :goto_9d
    move-object v6, v15

    goto/16 :goto_893

    :cond_a0
    move-object v6, v15

    :goto_a1
    :try_start_a1
    invoke-virtual {v7, v6, v4, v13}, Lcom/google/protobuf/v0;->l(Ljava/lang/Object;Lcom/google/protobuf/p0;I)Z

    move-result v0
    :try_end_a5
    .catchall {:try_start_a1 .. :try_end_a5} :catchall_c6

    if-eqz v0, :cond_a8

    goto :goto_80

    :cond_a8
    move-object v4, v6

    :goto_a9
    if-ge v10, v9, :cond_bc

    aget v3, v8, v10

    move-object/from16 v6, p1

    move-object v5, v7

    move-object v1, v14

    invoke-virtual/range {v1 .. v6}, Lcom/google/protobuf/e0;->m(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/protobuf/v0;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v7, v2

    move-object v14, v5

    add-int/lit8 v10, v10, 0x1

    move-object v7, v14

    move-object v14, v1

    goto :goto_a9

    :cond_bc
    move-object v1, v14

    move-object v14, v7

    move-object v7, v2

    if-eqz v4, :cond_880

    :goto_c1
    invoke-virtual {v14, v7, v4}, Lcom/google/protobuf/v0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_880

    :catchall_c6
    move-exception v0

    move-object v1, v14

    move-object v14, v7

    move-object v7, v2

    :goto_ca
    move/from16 v19, v10

    :goto_cc
    move-object v5, v14

    goto/16 :goto_893

    :catchall_cf
    move-exception v0

    move-object v1, v14

    move-object v14, v7

    move-object v7, v2

    :goto_d3
    move/from16 v19, v10

    :goto_d5
    move-object v5, v14

    goto :goto_9d

    :catchall_d7
    move-exception v0

    move-object v7, v1

    move-object v15, v6

    move-object v1, v14

    move-object v14, v5

    move-object v2, v7

    goto :goto_74

    :cond_de
    move-object/from16 v7, p1

    move-object v14, v5

    move-object v15, v6

    move-object v5, v4

    move-object/from16 v4, p2

    :try_start_e5
    invoke-virtual {v1, v3}, Lcom/google/protobuf/e0;->U(I)I

    move-result v0
    :try_end_e9
    .catchall {:try_start_e5 .. :try_end_e9} :catchall_fc

    :try_start_e9
    invoke-static {v0}, Lcom/google/protobuf/e0;->T(I)I

    move-result v6
    :try_end_ed
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_e9 .. :try_end_ed} :catch_849
    .catchall {:try_start_e9 .. :try_end_ed} :catchall_843

    const v18, 0xfffff

    iget-object v11, v1, Lcom/google/protobuf/e0;->m:Lcom/google/protobuf/v;

    packed-switch v6, :pswitch_data_8ac

    if-nez v15, :cond_108

    :try_start_f7
    invoke-virtual {v14, v7}, Lcom/google/protobuf/v0;->f(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v6
    :try_end_fb
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_f7 .. :try_end_fb} :catch_ff
    .catchall {:try_start_f7 .. :try_end_fb} :catchall_fc

    goto :goto_109

    :catchall_fc
    move-exception v0

    move-object v2, v7

    goto :goto_d3

    :catch_ff
    move-object v2, v7

    move/from16 v19, v10

    move-object v13, v12

    move-object v6, v15

    :goto_104
    move-object v7, v1

    move-object v10, v4

    goto/16 :goto_851

    :cond_108
    move-object v6, v15

    :goto_109
    :try_start_109
    invoke-virtual {v14, v6, v4, v13}, Lcom/google/protobuf/v0;->l(Ljava/lang/Object;Lcom/google/protobuf/p0;I)Z

    move-result v0
    :try_end_10d
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_109 .. :try_end_10d} :catch_12d
    .catchall {:try_start_109 .. :try_end_10d} :catchall_12a

    if-nez v0, :cond_122

    move-object v4, v6

    :goto_110
    if-ge v10, v9, :cond_11f

    aget v3, v8, v10

    move-object/from16 v6, p1

    move-object v2, v7

    move-object v5, v14

    invoke-virtual/range {v1 .. v6}, Lcom/google/protobuf/e0;->m(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/protobuf/v0;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v10, v10, 0x1

    goto :goto_110

    :cond_11f
    if-eqz v4, :cond_880

    goto :goto_c1

    :cond_122
    move-object v2, v7

    move/from16 v19, v10

    move-object v13, v12

    move-object v7, v1

    move-object v10, v4

    goto/16 :goto_83b

    :catchall_12a
    move-exception v0

    move-object v2, v7

    goto :goto_ca

    :catch_12d
    move-object v2, v7

    move/from16 v19, v10

    move-object v13, v12

    goto :goto_104

    :pswitch_132
    :try_start_132
    invoke-virtual {v1, v2, v3, v7}, Lcom/google/protobuf/e0;->z(IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/protobuf/MessageLite;

    invoke-virtual {v1, v3}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v6

    const/4 v11, 0x3

    invoke-virtual {v4, v11}, Lcom/google/protobuf/f;->x(I)V

    invoke-virtual {v4, v0, v6, v5}, Lcom/google/protobuf/f;->b(Ljava/lang/Object;Lcom/google/protobuf/r0;Lcom/google/protobuf/ExtensionRegistryLite;)V

    invoke-virtual {v1, v2, v3, v7, v0}, Lcom/google/protobuf/e0;->S(IILjava/lang/Object;Ljava/lang/Object;)V
    :try_end_146
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_132 .. :try_end_146} :catch_ff
    .catchall {:try_start_132 .. :try_end_146} :catchall_fc

    move-object v2, v7

    move/from16 v19, v10

    move-object v13, v12

    move-object v7, v1

    move-object v10, v4

    goto/16 :goto_83a

    :pswitch_14e
    and-int v0, v0, v18

    move/from16 v19, v10

    int-to-long v10, v0

    :try_start_153
    invoke-virtual {v4, v13}, Lcom/google/protobuf/f;->x(I)V

    iget-object v0, v4, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/google/protobuf/CodedInputStream;->readSInt64()J

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v10, v11, v7, v0}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v3, v7}, Lcom/google/protobuf/e0;->P(IILjava/lang/Object;)V

    :goto_166
    move-object v10, v4

    move-object v2, v7

    move-object v13, v12

    move-object v7, v1

    goto/16 :goto_83a

    :catchall_16c
    move-exception v0

    move-object v2, v7

    goto/16 :goto_d5

    :catch_170
    move-object v10, v4

    move-object v2, v7

    move-object v13, v12

    move-object v6, v15

    move-object v7, v1

    goto/16 :goto_851

    :pswitch_177
    move/from16 v19, v10

    and-int v0, v0, v18

    int-to-long v10, v0

    invoke-virtual {v4, v13}, Lcom/google/protobuf/f;->x(I)V

    iget-object v0, v4, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/google/protobuf/CodedInputStream;->readSInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v10, v11, v7, v0}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v3, v7}, Lcom/google/protobuf/e0;->P(IILjava/lang/Object;)V

    goto :goto_166

    :pswitch_190
    move/from16 v19, v10

    and-int v0, v0, v18

    int-to-long v10, v0

    const/4 v0, 0x1

    invoke-virtual {v4, v0}, Lcom/google/protobuf/f;->x(I)V

    iget-object v0, v4, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/google/protobuf/CodedInputStream;->readSFixed64()J

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v10, v11, v7, v0}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v3, v7}, Lcom/google/protobuf/e0;->P(IILjava/lang/Object;)V

    goto :goto_166

    :pswitch_1aa
    move/from16 v19, v10

    and-int v0, v0, v18

    int-to-long v10, v0

    const/4 v0, 0x5

    invoke-virtual {v4, v0}, Lcom/google/protobuf/f;->x(I)V

    iget-object v0, v4, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/google/protobuf/CodedInputStream;->readSFixed32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v10, v11, v7, v0}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v3, v7}, Lcom/google/protobuf/e0;->P(IILjava/lang/Object;)V

    goto :goto_166

    :pswitch_1c4
    move/from16 v19, v10

    invoke-virtual {v4, v13}, Lcom/google/protobuf/f;->x(I)V

    iget-object v6, v4, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v6}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v6

    invoke-virtual {v1, v3}, Lcom/google/protobuf/e0;->n(I)Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v10

    if-eqz v10, :cond_1e6

    invoke-interface {v10, v6}, Lcom/google/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v10

    if-eqz v10, :cond_1dc

    goto :goto_1e6

    :cond_1dc
    invoke-static {v7, v2, v6, v15, v14}, Lcom/google/protobuf/s0;->m(Ljava/lang/Object;IILjava/lang/Object;Lcom/google/protobuf/v0;)Ljava/lang/Object;

    move-result-object v6

    move-object v10, v4

    move-object v2, v7

    move-object v13, v12

    move-object v7, v1

    goto/16 :goto_83b

    :cond_1e6
    :goto_1e6
    and-int v0, v0, v18

    int-to-long v10, v0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v10, v11, v7, v0}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v3, v7}, Lcom/google/protobuf/e0;->P(IILjava/lang/Object;)V

    goto/16 :goto_166

    :pswitch_1f5
    move/from16 v19, v10

    and-int v0, v0, v18

    int-to-long v10, v0

    invoke-virtual {v4, v13}, Lcom/google/protobuf/f;->x(I)V

    iget-object v0, v4, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v10, v11, v7, v0}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v3, v7}, Lcom/google/protobuf/e0;->P(IILjava/lang/Object;)V

    goto/16 :goto_166

    :pswitch_20f
    move/from16 v19, v10

    and-int v0, v0, v18

    int-to-long v10, v0

    invoke-virtual {v4}, Lcom/google/protobuf/f;->e()Lcom/google/protobuf/ByteString;

    move-result-object v0

    invoke-static {v10, v11, v7, v0}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v3, v7}, Lcom/google/protobuf/e0;->P(IILjava/lang/Object;)V

    goto/16 :goto_166

    :pswitch_220
    move/from16 v19, v10

    invoke-virtual {v1, v2, v3, v7}, Lcom/google/protobuf/e0;->z(IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/protobuf/MessageLite;

    invoke-virtual {v1, v3}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v6

    const/4 v10, 0x2

    invoke-virtual {v4, v10}, Lcom/google/protobuf/f;->x(I)V

    invoke-virtual {v4, v0, v6, v5}, Lcom/google/protobuf/f;->c(Ljava/lang/Object;Lcom/google/protobuf/r0;Lcom/google/protobuf/ExtensionRegistryLite;)V

    invoke-virtual {v1, v2, v3, v7, v0}, Lcom/google/protobuf/e0;->S(IILjava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_166

    :pswitch_238
    move/from16 v19, v10

    invoke-virtual {v1, v7, v0, v4}, Lcom/google/protobuf/e0;->L(Ljava/lang/Object;ILcom/google/protobuf/f;)V

    invoke-virtual {v1, v2, v3, v7}, Lcom/google/protobuf/e0;->P(IILjava/lang/Object;)V

    goto/16 :goto_166

    :pswitch_242
    move/from16 v19, v10

    and-int v0, v0, v18

    int-to-long v10, v0

    invoke-virtual {v4, v13}, Lcom/google/protobuf/f;->x(I)V

    iget-object v0, v4, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/google/protobuf/CodedInputStream;->readBool()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v10, v11, v7, v0}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v3, v7}, Lcom/google/protobuf/e0;->P(IILjava/lang/Object;)V

    goto/16 :goto_166

    :pswitch_25c
    move/from16 v19, v10

    and-int v0, v0, v18

    int-to-long v10, v0

    const/4 v0, 0x5

    invoke-virtual {v4, v0}, Lcom/google/protobuf/f;->x(I)V

    iget-object v0, v4, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/google/protobuf/CodedInputStream;->readFixed32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v10, v11, v7, v0}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v3, v7}, Lcom/google/protobuf/e0;->P(IILjava/lang/Object;)V

    goto/16 :goto_166

    :pswitch_277
    move/from16 v19, v10

    and-int v0, v0, v18

    int-to-long v10, v0

    const/4 v0, 0x1

    invoke-virtual {v4, v0}, Lcom/google/protobuf/f;->x(I)V

    iget-object v0, v4, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/google/protobuf/CodedInputStream;->readFixed64()J

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v10, v11, v7, v0}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v3, v7}, Lcom/google/protobuf/e0;->P(IILjava/lang/Object;)V

    goto/16 :goto_166

    :pswitch_292
    move/from16 v19, v10

    and-int v0, v0, v18

    int-to-long v10, v0

    invoke-virtual {v4, v13}, Lcom/google/protobuf/f;->x(I)V

    iget-object v0, v4, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/google/protobuf/CodedInputStream;->readInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v10, v11, v7, v0}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v3, v7}, Lcom/google/protobuf/e0;->P(IILjava/lang/Object;)V

    goto/16 :goto_166

    :pswitch_2ac
    move/from16 v19, v10

    and-int v0, v0, v18

    int-to-long v10, v0

    invoke-virtual {v4, v13}, Lcom/google/protobuf/f;->x(I)V

    iget-object v0, v4, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/google/protobuf/CodedInputStream;->readUInt64()J

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v10, v11, v7, v0}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v3, v7}, Lcom/google/protobuf/e0;->P(IILjava/lang/Object;)V

    goto/16 :goto_166

    :pswitch_2c6
    move/from16 v19, v10

    and-int v0, v0, v18

    int-to-long v10, v0

    invoke-virtual {v4, v13}, Lcom/google/protobuf/f;->x(I)V

    iget-object v0, v4, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/google/protobuf/CodedInputStream;->readInt64()J

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v10, v11, v7, v0}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v3, v7}, Lcom/google/protobuf/e0;->P(IILjava/lang/Object;)V

    goto/16 :goto_166

    :pswitch_2e0
    move/from16 v19, v10

    and-int v0, v0, v18

    int-to-long v10, v0

    const/4 v0, 0x5

    invoke-virtual {v4, v0}, Lcom/google/protobuf/f;->x(I)V

    iget-object v0, v4, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/google/protobuf/CodedInputStream;->readFloat()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v10, v11, v7, v0}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v3, v7}, Lcom/google/protobuf/e0;->P(IILjava/lang/Object;)V

    goto/16 :goto_166

    :pswitch_2fb
    move/from16 v19, v10

    and-int v0, v0, v18

    int-to-long v10, v0

    const/4 v0, 0x1

    invoke-virtual {v4, v0}, Lcom/google/protobuf/f;->x(I)V

    iget-object v0, v4, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/google/protobuf/CodedInputStream;->readDouble()D

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-static {v10, v11, v7, v0}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v3, v7}, Lcom/google/protobuf/e0;->P(IILjava/lang/Object;)V
    :try_end_314
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_153 .. :try_end_314} :catch_170
    .catchall {:try_start_153 .. :try_end_314} :catchall_16c

    goto/16 :goto_166

    :pswitch_316
    move/from16 v19, v10

    :try_start_318
    invoke-virtual {v1, v3}, Lcom/google/protobuf/e0;->o(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v6, p2

    move-object v2, v7

    invoke-virtual/range {v1 .. v6}, Lcom/google/protobuf/e0;->v(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/protobuf/ExtensionRegistryLite;Lcom/google/protobuf/f;)V
    :try_end_322
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_318 .. :try_end_322} :catch_32f
    .catchall {:try_start_318 .. :try_end_322} :catchall_32a

    move-object/from16 v2, p1

    move-object/from16 v10, p2

    move-object v7, v1

    :goto_327
    move-object v13, v12

    goto/16 :goto_83a

    :catchall_32a
    move-exception v0

    move-object/from16 v2, p1

    goto/16 :goto_d5

    :catch_32f
    move-object/from16 v2, p1

    move-object/from16 v10, p2

    move-object v7, v1

    :catch_334
    :goto_334
    move-object v13, v12

    :catch_335
    :goto_335
    move-object v6, v15

    goto/16 :goto_851

    :pswitch_338
    move v6, v3

    move/from16 v19, v10

    and-int v0, v0, v18

    int-to-long v3, v0

    :try_start_33e
    invoke-virtual {v1, v6}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v6
    :try_end_342
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_33e .. :try_end_342} :catch_32f
    .catchall {:try_start_33e .. :try_end_342} :catchall_358

    move-object/from16 v2, p1

    move-object/from16 v5, p2

    move-object/from16 v7, p3

    :try_start_348
    invoke-virtual/range {v1 .. v7}, Lcom/google/protobuf/e0;->J(Ljava/lang/Object;JLcom/google/protobuf/f;Lcom/google/protobuf/r0;Lcom/google/protobuf/ExtensionRegistryLite;)V
    :try_end_34b
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_348 .. :try_end_34b} :catch_355
    .catchall {:try_start_348 .. :try_end_34b} :catchall_350

    move-object v7, v1

    move-object v1, v2

    move-object v10, v5

    :goto_34e
    move-object v2, v1

    goto :goto_327

    :catchall_350
    move-exception v0

    move-object v7, v1

    move-object v1, v2

    goto/16 :goto_d5

    :catch_355
    move-object v7, v1

    move-object v10, v5

    goto :goto_334

    :catchall_358
    move-exception v0

    move-object v7, v1

    move-object/from16 v1, p1

    :goto_35c
    move-object v2, v1

    goto/16 :goto_d5

    :pswitch_35f
    move-object/from16 v19, v7

    move-object v7, v1

    move-object/from16 v1, v19

    move/from16 v19, v10

    move-object v10, v4

    and-int v0, v0, v18

    int-to-long v2, v0

    :try_start_36a
    invoke-virtual {v11, v1, v2, v3}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/google/protobuf/f;->s(Ljava/util/List;)V

    goto :goto_34e

    :catchall_372
    move-exception v0

    goto :goto_35c

    :catch_374
    move-object v2, v1

    goto :goto_334

    :pswitch_376
    move-object/from16 v19, v7

    move-object v7, v1

    move-object/from16 v1, v19

    move/from16 v19, v10

    move-object v10, v4

    and-int v0, v0, v18

    int-to-long v2, v0

    invoke-virtual {v11, v1, v2, v3}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/google/protobuf/f;->r(Ljava/util/List;)V

    goto :goto_34e

    :pswitch_389
    move-object/from16 v19, v7

    move-object v7, v1

    move-object/from16 v1, v19

    move/from16 v19, v10

    move-object v10, v4

    and-int v0, v0, v18

    int-to-long v2, v0

    invoke-virtual {v11, v1, v2, v3}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/google/protobuf/f;->q(Ljava/util/List;)V

    goto :goto_34e

    :pswitch_39c
    move-object/from16 v19, v7

    move-object v7, v1

    move-object/from16 v1, v19

    move/from16 v19, v10

    move-object v10, v4

    and-int v0, v0, v18

    int-to-long v2, v0

    invoke-virtual {v11, v1, v2, v3}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/google/protobuf/f;->p(Ljava/util/List;)V

    goto :goto_34e

    :pswitch_3af
    move-object v6, v7

    move-object v7, v1

    move-object v1, v6

    move v6, v3

    move/from16 v19, v10

    move-object v10, v4

    and-int v0, v0, v18

    int-to-long v3, v0

    invoke-virtual {v11, v1, v3, v4}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v10, v3}, Lcom/google/protobuf/f;->h(Ljava/util/List;)V

    invoke-virtual {v7, v6}, Lcom/google/protobuf/e0;->n(I)Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v4
    :try_end_3c4
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_36a .. :try_end_3c4} :catch_374
    .catchall {:try_start_36a .. :try_end_3c4} :catchall_372

    move-object v6, v14

    move-object v5, v15

    :try_start_3c6
    invoke-static/range {v1 .. v6}, Lcom/google/protobuf/s0;->k(Ljava/lang/Object;ILjava/util/List;Lcom/google/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Lcom/google/protobuf/v0;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3ca
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_3c6 .. :try_end_3ca} :catch_3d7
    .catchall {:try_start_3c6 .. :try_end_3ca} :catchall_3d1

    move-object v2, v1

    move-object v5, v6

    move-object v6, v0

    move-object v14, v5

    :goto_3ce
    move-object v13, v12

    goto/16 :goto_83b

    :catchall_3d1
    move-exception v0

    move-object v2, v1

    move-object v15, v5

    move-object v5, v6

    goto/16 :goto_9d

    :catch_3d7
    move-object v15, v5

    move-object v2, v1

    move-object v14, v6

    goto/16 :goto_334

    :pswitch_3dc
    move-object v2, v7

    move/from16 v19, v10

    move-object v5, v14

    move-object v7, v1

    move-object v10, v4

    and-int v0, v0, v18

    int-to-long v0, v0

    :try_start_3e5
    invoke-virtual {v11, v2, v0, v1}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/google/protobuf/f;->u(Ljava/util/List;)V

    :goto_3ec
    move-object v14, v5

    goto/16 :goto_327

    :catchall_3ef
    move-exception v0

    goto/16 :goto_9d

    :catch_3f2
    move-object v14, v5

    goto/16 :goto_334

    :pswitch_3f5
    move-object v2, v7

    move/from16 v19, v10

    move-object v5, v14

    move-object v7, v1

    move-object v10, v4

    and-int v0, v0, v18

    int-to-long v0, v0

    invoke-virtual {v11, v2, v0, v1}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/google/protobuf/f;->d(Ljava/util/List;)V

    goto :goto_3ec

    :pswitch_406
    move-object v2, v7

    move/from16 v19, v10

    move-object v5, v14

    move-object v7, v1

    move-object v10, v4

    and-int v0, v0, v18

    int-to-long v0, v0

    invoke-virtual {v11, v2, v0, v1}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/google/protobuf/f;->j(Ljava/util/List;)V

    goto :goto_3ec

    :pswitch_417
    move-object v2, v7

    move/from16 v19, v10

    move-object v5, v14

    move-object v7, v1

    move-object v10, v4

    and-int v0, v0, v18

    int-to-long v0, v0

    invoke-virtual {v11, v2, v0, v1}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/google/protobuf/f;->k(Ljava/util/List;)V

    goto :goto_3ec

    :pswitch_428
    move-object v2, v7

    move/from16 v19, v10

    move-object v5, v14

    move-object v7, v1

    move-object v10, v4

    invoke-static {v0}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v0

    invoke-virtual {v11, v2, v0, v1}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/google/protobuf/f;->m(Ljava/util/List;)V

    goto :goto_3ec

    :pswitch_43a
    move-object v2, v7

    move/from16 v19, v10

    move-object v5, v14

    move-object v7, v1

    move-object v10, v4

    invoke-static {v0}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v0

    invoke-virtual {v11, v2, v0, v1}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/google/protobuf/f;->v(Ljava/util/List;)V

    goto :goto_3ec

    :pswitch_44c
    move-object v2, v7

    move/from16 v19, v10

    move-object v5, v14

    move-object v7, v1

    move-object v10, v4

    invoke-static {v0}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v0

    invoke-virtual {v11, v2, v0, v1}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/google/protobuf/f;->n(Ljava/util/List;)V

    goto :goto_3ec

    :pswitch_45e
    move-object v2, v7

    move/from16 v19, v10

    move-object v5, v14

    move-object v7, v1

    move-object v10, v4

    invoke-static {v0}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v0

    invoke-virtual {v11, v2, v0, v1}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/google/protobuf/f;->l(Ljava/util/List;)V

    goto/16 :goto_3ec

    :pswitch_471
    move-object v2, v7

    move/from16 v19, v10

    move-object v5, v14

    move-object v7, v1

    move-object v10, v4

    invoke-static {v0}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v0

    invoke-virtual {v11, v2, v0, v1}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/google/protobuf/f;->g(Ljava/util/List;)V

    goto/16 :goto_3ec

    :pswitch_484
    move-object v2, v7

    move/from16 v19, v10

    move-object v5, v14

    move-object v7, v1

    move-object v10, v4

    invoke-static {v0}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v0

    invoke-virtual {v11, v2, v0, v1}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/google/protobuf/f;->s(Ljava/util/List;)V

    goto/16 :goto_3ec

    :pswitch_497
    move-object v2, v7

    move/from16 v19, v10

    move-object v5, v14

    move-object v7, v1

    move-object v10, v4

    invoke-static {v0}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v0

    invoke-virtual {v11, v2, v0, v1}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/google/protobuf/f;->r(Ljava/util/List;)V

    goto/16 :goto_3ec

    :pswitch_4aa
    move-object v2, v7

    move/from16 v19, v10

    move-object v5, v14

    move-object v7, v1

    move-object v10, v4

    invoke-static {v0}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v0

    invoke-virtual {v11, v2, v0, v1}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/google/protobuf/f;->q(Ljava/util/List;)V

    goto/16 :goto_3ec

    :pswitch_4bd
    move-object v2, v7

    move/from16 v19, v10

    move-object v5, v14

    move-object v7, v1

    move-object v10, v4

    invoke-static {v0}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v0

    invoke-virtual {v11, v2, v0, v1}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/google/protobuf/f;->p(Ljava/util/List;)V
    :try_end_4ce
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_3e5 .. :try_end_4ce} :catch_3f2
    .catchall {:try_start_3e5 .. :try_end_4ce} :catchall_3ef

    goto/16 :goto_3ec

    :pswitch_4d0
    move-object v5, v7

    move-object v7, v1

    move v1, v2

    move-object v2, v5

    move v6, v3

    move/from16 v19, v10

    move-object v5, v14

    move-object v10, v4

    :try_start_4d9
    invoke-static {v0}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3

    invoke-virtual {v11, v2, v3, v4}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v10, v3}, Lcom/google/protobuf/f;->h(Ljava/util/List;)V

    invoke-virtual {v7, v6}, Lcom/google/protobuf/e0;->n(I)Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v4
    :try_end_4e8
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_4d9 .. :try_end_4e8} :catch_3f2
    .catchall {:try_start_4d9 .. :try_end_4e8} :catchall_4fc

    move-object v6, v2

    move v2, v1

    move-object v1, v6

    move-object v6, v5

    move-object v5, v15

    :try_start_4ed
    invoke-static/range {v1 .. v6}, Lcom/google/protobuf/s0;->k(Ljava/lang/Object;ILjava/util/List;Lcom/google/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Lcom/google/protobuf/v0;)Ljava/lang/Object;

    move-result-object v0
    :try_end_4f1
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_4ed .. :try_end_4f1} :catch_3d7
    .catchall {:try_start_4ed .. :try_end_4f1} :catchall_4f6

    move-object v2, v1

    move-object v14, v6

    move-object v6, v0

    goto/16 :goto_3ce

    :catchall_4f6
    move-exception v0

    move-object v2, v1

    move-object v15, v5

    move-object v14, v6

    goto/16 :goto_d5

    :catchall_4fc
    move-exception v0

    move-object v14, v5

    goto/16 :goto_9d

    :pswitch_500
    move-object v2, v7

    move/from16 v19, v10

    move-object v7, v1

    move-object v10, v4

    :try_start_505
    invoke-static {v0}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v0

    invoke-virtual {v11, v2, v0, v1}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/google/protobuf/f;->u(Ljava/util/List;)V

    goto/16 :goto_327

    :catchall_512
    move-exception v0

    goto/16 :goto_d5

    :pswitch_515
    move-object v2, v7

    move/from16 v19, v10

    move-object v7, v1

    move-object v10, v4

    invoke-static {v0}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v0

    invoke-virtual {v11, v2, v0, v1}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/google/protobuf/f;->f(Ljava/util/List;)V
    :try_end_525
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_505 .. :try_end_525} :catch_334
    .catchall {:try_start_505 .. :try_end_525} :catchall_512

    goto/16 :goto_327

    :pswitch_527
    move v6, v3

    move-object v2, v7

    move/from16 v19, v10

    move-object v7, v1

    move-object v10, v4

    :try_start_52d
    invoke-virtual {v7, v6}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v5
    :try_end_531
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_52d .. :try_end_531} :catch_545
    .catchall {:try_start_52d .. :try_end_531} :catchall_512

    move-object/from16 v6, p3

    move v3, v0

    :try_start_534
    invoke-virtual/range {v1 .. v6}, Lcom/google/protobuf/e0;->K(Ljava/lang/Object;ILcom/google/protobuf/f;Lcom/google/protobuf/r0;Lcom/google/protobuf/ExtensionRegistryLite;)V
    :try_end_537
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_534 .. :try_end_537} :catch_540
    .catchall {:try_start_534 .. :try_end_537} :catchall_53c

    move-object v7, v1

    move-object v10, v4

    move-object v0, v6

    goto/16 :goto_327

    :catchall_53c
    move-exception v0

    :goto_53d
    move-object v7, v1

    goto/16 :goto_d5

    :catch_540
    move-object v7, v1

    move-object v10, v4

    move-object v0, v6

    goto/16 :goto_334

    :catch_545
    move-object/from16 v0, p3

    goto/16 :goto_334

    :pswitch_549
    move v3, v0

    move-object v0, v5

    move-object v2, v7

    move/from16 v19, v10

    move-object v7, v1

    move-object v10, v4

    :try_start_550
    invoke-virtual {v7, v2, v3, v10}, Lcom/google/protobuf/e0;->M(Ljava/lang/Object;ILcom/google/protobuf/f;)V

    goto/16 :goto_327

    :pswitch_555
    move v3, v0

    move-object v0, v5

    move-object v2, v7

    move/from16 v19, v10

    move-object v7, v1

    move-object v10, v4

    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3

    invoke-virtual {v11, v2, v3, v4}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v10, v1}, Lcom/google/protobuf/f;->d(Ljava/util/List;)V

    goto/16 :goto_327

    :pswitch_569
    move v3, v0

    move-object v0, v5

    move-object v2, v7

    move/from16 v19, v10

    move-object v7, v1

    move-object v10, v4

    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3

    invoke-virtual {v11, v2, v3, v4}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v10, v1}, Lcom/google/protobuf/f;->j(Ljava/util/List;)V

    goto/16 :goto_327

    :pswitch_57d
    move v3, v0

    move-object v0, v5

    move-object v2, v7

    move/from16 v19, v10

    move-object v7, v1

    move-object v10, v4

    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3

    invoke-virtual {v11, v2, v3, v4}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v10, v1}, Lcom/google/protobuf/f;->k(Ljava/util/List;)V

    goto/16 :goto_327

    :pswitch_591
    move v3, v0

    move-object v0, v5

    move-object v2, v7

    move/from16 v19, v10

    move-object v7, v1

    move-object v10, v4

    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3

    invoke-virtual {v11, v2, v3, v4}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v10, v1}, Lcom/google/protobuf/f;->m(Ljava/util/List;)V

    goto/16 :goto_327

    :pswitch_5a5
    move v3, v0

    move-object v0, v5

    move-object v2, v7

    move/from16 v19, v10

    move-object v7, v1

    move-object v10, v4

    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3

    invoke-virtual {v11, v2, v3, v4}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v10, v1}, Lcom/google/protobuf/f;->v(Ljava/util/List;)V

    goto/16 :goto_327

    :pswitch_5b9
    move v3, v0

    move-object v0, v5

    move-object v2, v7

    move/from16 v19, v10

    move-object v7, v1

    move-object v10, v4

    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3

    invoke-virtual {v11, v2, v3, v4}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v10, v1}, Lcom/google/protobuf/f;->n(Ljava/util/List;)V

    goto/16 :goto_327

    :pswitch_5cd
    move v3, v0

    move-object v0, v5

    move-object v2, v7

    move/from16 v19, v10

    move-object v7, v1

    move-object v10, v4

    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3

    invoke-virtual {v11, v2, v3, v4}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v10, v1}, Lcom/google/protobuf/f;->l(Ljava/util/List;)V

    goto/16 :goto_327

    :pswitch_5e1
    move v3, v0

    move-object v0, v5

    move-object v2, v7

    move/from16 v19, v10

    move-object v7, v1

    move-object v10, v4

    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3

    invoke-virtual {v11, v2, v3, v4}, Lcom/google/protobuf/v;->c(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v10, v1}, Lcom/google/protobuf/f;->g(Ljava/util/List;)V

    goto/16 :goto_327

    :pswitch_5f5
    move v6, v3

    move-object v0, v5

    move-object v2, v7

    move/from16 v19, v10

    move-object v7, v1

    move-object v10, v4

    invoke-virtual {v7, v6, v2}, Lcom/google/protobuf/e0;->y(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/protobuf/MessageLite;

    invoke-virtual {v7, v6}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v3

    const/4 v11, 0x3

    invoke-virtual {v10, v11}, Lcom/google/protobuf/f;->x(I)V

    invoke-virtual {v10, v1, v3, v0}, Lcom/google/protobuf/f;->b(Ljava/lang/Object;Lcom/google/protobuf/r0;Lcom/google/protobuf/ExtensionRegistryLite;)V

    invoke-virtual {v7, v6, v2, v1}, Lcom/google/protobuf/e0;->R(ILjava/lang/Object;Ljava/lang/Object;)V
    :try_end_610
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_550 .. :try_end_610} :catch_334
    .catchall {:try_start_550 .. :try_end_610} :catchall_512

    goto/16 :goto_327

    :pswitch_612
    move v6, v3

    move-object v2, v7

    move/from16 v19, v10

    move v3, v0

    move-object v7, v1

    move-object v10, v4

    move-object v0, v5

    :try_start_61a
    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3
    :try_end_61e
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_61a .. :try_end_61e} :catch_334
    .catchall {:try_start_61a .. :try_end_61e} :catchall_63a

    :try_start_61e
    invoke-virtual {v10, v13}, Lcom/google/protobuf/f;->x(I)V

    iget-object v1, v10, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;
    :try_end_623
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_61e .. :try_end_623} :catch_638
    .catchall {:try_start_61e .. :try_end_623} :catchall_63a

    move-object v11, v14

    :try_start_624
    invoke-virtual {v1}, Lcom/google/protobuf/CodedInputStream;->readSInt64()J

    move-result-wide v13

    invoke-static {v2, v3, v4, v13, v14}, Lcom/google/protobuf/x0;->r(Ljava/lang/Object;JJ)V

    invoke-virtual {v7, v6, v2}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    :goto_62e
    move-object v14, v11

    goto/16 :goto_327

    :catchall_631
    move-exception v0

    :goto_632
    move-object v5, v11

    goto/16 :goto_9d

    :catch_635
    :goto_635
    move-object v14, v11

    goto/16 :goto_334

    :catch_638
    move-object v11, v14

    goto :goto_635

    :catchall_63a
    move-exception v0

    move-object v11, v14

    goto :goto_632

    :pswitch_63d
    move v6, v3

    move-object v2, v7

    move/from16 v19, v10

    move-object v11, v14

    move v3, v0

    move-object v7, v1

    move-object v10, v4

    move-object v0, v5

    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3

    const/4 v1, 0x0

    invoke-virtual {v10, v1}, Lcom/google/protobuf/f;->x(I)V

    iget-object v1, v10, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/google/protobuf/CodedInputStream;->readSInt32()I

    move-result v1

    invoke-static {v2, v3, v4, v1}, Lcom/google/protobuf/x0;->q(Ljava/lang/Object;JI)V

    invoke-virtual {v7, v6, v2}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto :goto_62e

    :pswitch_65b
    move v6, v3

    move-object v2, v7

    move/from16 v19, v10

    move-object v11, v14

    move v3, v0

    move-object v7, v1

    move-object v10, v4

    move-object v0, v5

    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3

    const/4 v1, 0x1

    invoke-virtual {v10, v1}, Lcom/google/protobuf/f;->x(I)V

    iget-object v1, v10, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/google/protobuf/CodedInputStream;->readSFixed64()J

    move-result-wide v13

    invoke-static {v2, v3, v4, v13, v14}, Lcom/google/protobuf/x0;->r(Ljava/lang/Object;JJ)V

    invoke-virtual {v7, v6, v2}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto :goto_62e

    :pswitch_679
    move v6, v3

    move-object v2, v7

    move/from16 v19, v10

    move-object v11, v14

    move v3, v0

    move-object v7, v1

    move-object v10, v4

    move-object v0, v5

    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3

    const/4 v1, 0x5

    invoke-virtual {v10, v1}, Lcom/google/protobuf/f;->x(I)V

    iget-object v1, v10, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/google/protobuf/CodedInputStream;->readSFixed32()I

    move-result v1

    invoke-static {v2, v3, v4, v1}, Lcom/google/protobuf/x0;->q(Ljava/lang/Object;JI)V

    invoke-virtual {v7, v6, v2}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V
    :try_end_696
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_624 .. :try_end_696} :catch_635
    .catchall {:try_start_624 .. :try_end_696} :catchall_631

    goto :goto_62e

    :pswitch_697
    move-object v6, v7

    move-object v7, v1

    move v1, v2

    move-object v2, v6

    move v6, v3

    move/from16 v19, v10

    move-object v11, v14

    move v3, v0

    move-object v10, v4

    move-object v0, v5

    const/4 v4, 0x0

    :try_start_6a3
    invoke-virtual {v10, v4}, Lcom/google/protobuf/f;->x(I)V

    iget-object v4, v10, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v4}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v4
    :try_end_6ac
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_6a3 .. :try_end_6ac} :catch_6d2
    .catchall {:try_start_6a3 .. :try_end_6ac} :catchall_6c2

    :try_start_6ac
    invoke-virtual {v7, v6}, Lcom/google/protobuf/e0;->n(I)Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v5

    if-eqz v5, :cond_6b8

    invoke-interface {v5, v4}, Lcom/google/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v5
    :try_end_6b6
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_6ac .. :try_end_6b6} :catch_635
    .catchall {:try_start_6ac .. :try_end_6b6} :catchall_6c2

    if-eqz v5, :cond_6bb

    :cond_6b8
    move-object v14, v11

    move-object v13, v12

    goto :goto_6c6

    :cond_6bb
    move-object v14, v11

    :try_start_6bc
    invoke-static {v2, v1, v4, v15, v14}, Lcom/google/protobuf/s0;->m(Ljava/lang/Object;IILjava/lang/Object;Lcom/google/protobuf/v0;)Ljava/lang/Object;

    move-result-object v6
    :try_end_6c0
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_6bc .. :try_end_6c0} :catch_334
    .catchall {:try_start_6bc .. :try_end_6c0} :catchall_512

    goto/16 :goto_3ce

    :catchall_6c2
    move-exception v0

    move-object v14, v11

    goto/16 :goto_d5

    :goto_6c6
    :try_start_6c6
    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v11

    invoke-static {v2, v11, v12, v4}, Lcom/google/protobuf/x0;->q(Ljava/lang/Object;JI)V

    invoke-virtual {v7, v6, v2}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto/16 :goto_83a

    :catch_6d2
    move-object v14, v11

    goto/16 :goto_334

    :pswitch_6d5
    move v6, v3

    move-object v2, v7

    move/from16 v19, v10

    move-object v13, v12

    move v3, v0

    move-object v7, v1

    move-object v10, v4

    move-object v0, v5

    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3

    const/4 v1, 0x0

    invoke-virtual {v10, v1}, Lcom/google/protobuf/f;->x(I)V

    iget-object v1, v10, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v1

    invoke-static {v2, v3, v4, v1}, Lcom/google/protobuf/x0;->q(Ljava/lang/Object;JI)V

    invoke-virtual {v7, v6, v2}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto/16 :goto_83a

    :pswitch_6f4
    move v6, v3

    move-object v2, v7

    move/from16 v19, v10

    move-object v13, v12

    move v3, v0

    move-object v7, v1

    move-object v10, v4

    move-object v0, v5

    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3

    invoke-virtual {v10}, Lcom/google/protobuf/f;->e()Lcom/google/protobuf/ByteString;

    move-result-object v1

    invoke-static {v3, v4, v2, v1}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v7, v6, v2}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto/16 :goto_83a

    :pswitch_70d
    move v6, v3

    move-object v0, v5

    move-object v2, v7

    move/from16 v19, v10

    move-object v13, v12

    move-object v7, v1

    move-object v10, v4

    invoke-virtual {v7, v6, v2}, Lcom/google/protobuf/e0;->y(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/protobuf/MessageLite;

    invoke-virtual {v7, v6}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v3

    const/4 v4, 0x2

    invoke-virtual {v10, v4}, Lcom/google/protobuf/f;->x(I)V

    invoke-virtual {v10, v1, v3, v0}, Lcom/google/protobuf/f;->c(Ljava/lang/Object;Lcom/google/protobuf/r0;Lcom/google/protobuf/ExtensionRegistryLite;)V

    invoke-virtual {v7, v6, v2, v1}, Lcom/google/protobuf/e0;->R(ILjava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_83a

    :pswitch_72b
    move v6, v3

    move-object v2, v7

    move/from16 v19, v10

    move-object v13, v12

    move v3, v0

    move-object v7, v1

    move-object v10, v4

    move-object v0, v5

    invoke-virtual {v7, v2, v3, v10}, Lcom/google/protobuf/e0;->L(Ljava/lang/Object;ILcom/google/protobuf/f;)V

    invoke-virtual {v7, v6, v2}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto/16 :goto_83a

    :pswitch_73c
    move v6, v3

    move-object v2, v7

    move/from16 v19, v10

    move-object v13, v12

    move v3, v0

    move-object v7, v1

    move-object v10, v4

    move-object v0, v5

    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3

    const/4 v1, 0x0

    invoke-virtual {v10, v1}, Lcom/google/protobuf/f;->x(I)V

    iget-object v1, v10, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/google/protobuf/CodedInputStream;->readBool()Z

    move-result v1

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, v2, v3, v4, v1}, Lcom/google/protobuf/x0$e;->o(Ljava/lang/Object;JZ)V

    invoke-virtual {v7, v6, v2}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto/16 :goto_83a

    :pswitch_75d
    move v6, v3

    move-object v2, v7

    move/from16 v19, v10

    move-object v13, v12

    move v3, v0

    move-object v7, v1

    move-object v10, v4

    move-object v0, v5

    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3

    const/4 v1, 0x5

    invoke-virtual {v10, v1}, Lcom/google/protobuf/f;->x(I)V

    iget-object v1, v10, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/google/protobuf/CodedInputStream;->readFixed32()I

    move-result v1

    invoke-static {v2, v3, v4, v1}, Lcom/google/protobuf/x0;->q(Ljava/lang/Object;JI)V

    invoke-virtual {v7, v6, v2}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto/16 :goto_83a

    :pswitch_77c
    move v6, v3

    move-object v2, v7

    move/from16 v19, v10

    move-object v13, v12

    move v3, v0

    move-object v7, v1

    move-object v10, v4

    move-object v0, v5

    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3

    const/4 v1, 0x1

    invoke-virtual {v10, v1}, Lcom/google/protobuf/f;->x(I)V

    iget-object v1, v10, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/google/protobuf/CodedInputStream;->readFixed64()J

    move-result-wide v11

    invoke-static {v2, v3, v4, v11, v12}, Lcom/google/protobuf/x0;->r(Ljava/lang/Object;JJ)V

    invoke-virtual {v7, v6, v2}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto/16 :goto_83a

    :pswitch_79b
    move v6, v3

    move-object v2, v7

    move/from16 v19, v10

    move-object v13, v12

    move v3, v0

    move-object v7, v1

    move-object v10, v4

    move-object v0, v5

    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3

    const/4 v1, 0x0

    invoke-virtual {v10, v1}, Lcom/google/protobuf/f;->x(I)V

    iget-object v1, v10, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/google/protobuf/CodedInputStream;->readInt32()I

    move-result v1

    invoke-static {v2, v3, v4, v1}, Lcom/google/protobuf/x0;->q(Ljava/lang/Object;JI)V

    invoke-virtual {v7, v6, v2}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto/16 :goto_83a

    :pswitch_7ba
    move v6, v3

    move-object v2, v7

    move/from16 v19, v10

    move-object v13, v12

    move v3, v0

    move-object v7, v1

    move-object v10, v4

    move-object v0, v5

    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3

    const/4 v1, 0x0

    invoke-virtual {v10, v1}, Lcom/google/protobuf/f;->x(I)V

    iget-object v1, v10, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/google/protobuf/CodedInputStream;->readUInt64()J

    move-result-wide v11

    invoke-static {v2, v3, v4, v11, v12}, Lcom/google/protobuf/x0;->r(Ljava/lang/Object;JJ)V

    invoke-virtual {v7, v6, v2}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto/16 :goto_83a

    :pswitch_7d9
    move v6, v3

    move-object v2, v7

    move/from16 v19, v10

    move-object v13, v12

    move v3, v0

    move-object v7, v1

    move-object v10, v4

    move-object v0, v5

    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3

    const/4 v1, 0x0

    invoke-virtual {v10, v1}, Lcom/google/protobuf/f;->x(I)V

    iget-object v1, v10, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/google/protobuf/CodedInputStream;->readInt64()J

    move-result-wide v11

    invoke-static {v2, v3, v4, v11, v12}, Lcom/google/protobuf/x0;->r(Ljava/lang/Object;JJ)V

    invoke-virtual {v7, v6, v2}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto :goto_83a

    :pswitch_7f7
    move v6, v3

    move-object v2, v7

    move/from16 v19, v10

    move-object v13, v12

    move v3, v0

    move-object v7, v1

    move-object v10, v4

    move-object v0, v5

    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3

    const/4 v1, 0x5

    invoke-virtual {v10, v1}, Lcom/google/protobuf/f;->x(I)V

    iget-object v1, v10, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/google/protobuf/CodedInputStream;->readFloat()F

    move-result v1

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, v2, v3, v4, v1}, Lcom/google/protobuf/x0$e;->s(Ljava/lang/Object;JF)V

    invoke-virtual {v7, v6, v2}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    goto :goto_83a

    :pswitch_817
    move v6, v3

    move-object v2, v7

    move/from16 v19, v10

    move-object v13, v12

    move v3, v0

    move-object v7, v1

    move-object v10, v4

    move-object v0, v5

    invoke-static {v3}, Lcom/google/protobuf/e0;->C(I)J

    move-result-wide v3

    const/4 v1, 0x1

    invoke-virtual {v10, v1}, Lcom/google/protobuf/f;->x(I)V

    iget-object v1, v10, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/google/protobuf/CodedInputStream;->readDouble()D

    move-result-wide v11

    sget-object v0, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;
    :try_end_830
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_6c6 .. :try_end_830} :catch_335
    .catchall {:try_start_6c6 .. :try_end_830} :catchall_512

    move-object v1, v2

    move-wide v2, v3

    move-wide v4, v11

    :try_start_833
    invoke-virtual/range {v0 .. v5}, Lcom/google/protobuf/x0$e;->r(Ljava/lang/Object;JD)V
    :try_end_836
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_833 .. :try_end_836} :catch_840
    .catchall {:try_start_833 .. :try_end_836} :catchall_83d

    move-object v2, v1

    :try_start_837
    invoke-virtual {v7, v6, v2}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V
    :try_end_83a
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_837 .. :try_end_83a} :catch_335
    .catchall {:try_start_837 .. :try_end_83a} :catchall_512

    :goto_83a
    move-object v6, v15

    :cond_83b
    :goto_83b
    move-object v5, v14

    goto :goto_881

    :catchall_83d
    move-exception v0

    goto/16 :goto_35c

    :catch_840
    move-object v2, v1

    goto/16 :goto_335

    :catchall_843
    move-exception v0

    move-object v2, v7

    move/from16 v19, v10

    goto/16 :goto_53d

    :catch_849
    move-object v2, v7

    move/from16 v19, v10

    move-object v13, v12

    move-object v7, v1

    move-object v10, v4

    goto/16 :goto_335

    :goto_851
    :try_start_851
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v6, :cond_85b

    invoke-virtual {v14, v2}, Lcom/google/protobuf/v0;->f(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    move-object v6, v0

    :cond_85b
    const/4 v1, 0x0

    goto :goto_860

    :catchall_85d
    move-exception v0

    goto/16 :goto_cc

    :goto_860
    invoke-virtual {v14, v6, v10, v1}, Lcom/google/protobuf/v0;->l(Ljava/lang/Object;Lcom/google/protobuf/p0;I)Z

    move-result v0
    :try_end_864
    .catchall {:try_start_851 .. :try_end_864} :catchall_85d

    if-nez v0, :cond_83b

    move-object v4, v6

    move/from16 v10, v19

    :goto_869
    if-ge v10, v9, :cond_87a

    aget v3, v8, v10

    move-object/from16 v6, p1

    move-object v1, v7

    move-object v5, v14

    invoke-virtual/range {v1 .. v6}, Lcom/google/protobuf/e0;->m(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/protobuf/v0;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v7, p0

    goto :goto_869

    :cond_87a
    move-object v5, v14

    if-eqz v4, :cond_880

    invoke-virtual {v5, v2, v4}, Lcom/google/protobuf/v0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_880
    :goto_880
    return-void

    :goto_881
    move-object/from16 v1, p0

    move-object/from16 v4, p3

    move-object v12, v13

    move/from16 v10, v19

    goto/16 :goto_14

    :catchall_88a
    move-exception v0

    goto/16 :goto_27

    :catchall_88d
    move-exception v0

    move-object/from16 v2, p1

    move-object v15, v6

    goto/16 :goto_74

    :goto_893
    move-object v4, v6

    move/from16 v10, v19

    :goto_896
    if-ge v10, v9, :cond_8a5

    aget v3, v8, v10

    move-object/from16 v6, p1

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/google/protobuf/e0;->m(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/protobuf/v0;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v10, v10, 0x1

    goto :goto_896

    :cond_8a5
    if-eqz v4, :cond_8aa

    invoke-virtual {v5, v2, v4}, Lcom/google/protobuf/v0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_8aa
    throw v0

    nop

    :pswitch_data_8ac
    .packed-switch 0x0
        :pswitch_817
        :pswitch_7f7
        :pswitch_7d9
        :pswitch_7ba
        :pswitch_79b
        :pswitch_77c
        :pswitch_75d
        :pswitch_73c
        :pswitch_72b
        :pswitch_70d
        :pswitch_6f4
        :pswitch_6d5
        :pswitch_697
        :pswitch_679
        :pswitch_65b
        :pswitch_63d
        :pswitch_612
        :pswitch_5f5
        :pswitch_5e1
        :pswitch_5cd
        :pswitch_5b9
        :pswitch_5a5
        :pswitch_591
        :pswitch_57d
        :pswitch_569
        :pswitch_555
        :pswitch_549
        :pswitch_527
        :pswitch_515
        :pswitch_500
        :pswitch_4d0
        :pswitch_4bd
        :pswitch_4aa
        :pswitch_497
        :pswitch_484
        :pswitch_471
        :pswitch_45e
        :pswitch_44c
        :pswitch_43a
        :pswitch_428
        :pswitch_417
        :pswitch_406
        :pswitch_3f5
        :pswitch_3dc
        :pswitch_3af
        :pswitch_39c
        :pswitch_389
        :pswitch_376
        :pswitch_35f
        :pswitch_338
        :pswitch_316
        :pswitch_2fb
        :pswitch_2e0
        :pswitch_2c6
        :pswitch_2ac
        :pswitch_292
        :pswitch_277
        :pswitch_25c
        :pswitch_242
        :pswitch_238
        :pswitch_220
        :pswitch_20f
        :pswitch_1f5
        :pswitch_1c4
        :pswitch_1aa
        :pswitch_190
        :pswitch_177
        :pswitch_14e
        :pswitch_132
    .end packed-switch
.end method

.method public final g(Ljava/lang/Object;[BIILcom/google/protobuf/c$b;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;[BII",
            "Lcom/google/protobuf/c$b;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/google/protobuf/e0;->G(Ljava/lang/Object;[BIIILcom/google/protobuf/c$b;)I

    return-void
.end method

.method public final h(Lcom/google/protobuf/GeneratedMessageLite;)I
    .registers 11

    iget-object v0, p0, Lcom/google/protobuf/e0;->a:[I

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    if-ge v2, v1, :cond_275

    invoke-virtual {p0, v2}, Lcom/google/protobuf/e0;->U(I)I

    move-result v4

    aget v5, v0, v2

    const v6, 0xfffff

    and-int/2addr v6, v4

    int-to-long v6, v6

    invoke-static {v4}, Lcom/google/protobuf/e0;->T(I)I

    move-result v4

    const/16 v8, 0x25

    packed-switch v4, :pswitch_data_298

    goto/16 :goto_271

    :pswitch_1d
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_271

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    mul-int/lit8 v3, v3, 0x35

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    :goto_2f
    add-int/2addr v4, v3

    move v3, v4

    goto/16 :goto_271

    :pswitch_33
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_271

    mul-int/lit8 v3, v3, 0x35

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/e0;->E(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/protobuf/Internal;->hashLong(J)I

    move-result v4

    goto :goto_2f

    :pswitch_44
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_271

    mul-int/lit8 v3, v3, 0x35

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/e0;->D(Ljava/lang/Object;J)I

    move-result v4

    goto :goto_2f

    :pswitch_51
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_271

    mul-int/lit8 v3, v3, 0x35

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/e0;->E(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/protobuf/Internal;->hashLong(J)I

    move-result v4

    goto :goto_2f

    :pswitch_62
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_271

    mul-int/lit8 v3, v3, 0x35

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/e0;->D(Ljava/lang/Object;J)I

    move-result v4

    goto :goto_2f

    :pswitch_6f
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_271

    mul-int/lit8 v3, v3, 0x35

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/e0;->D(Ljava/lang/Object;J)I

    move-result v4

    goto :goto_2f

    :pswitch_7c
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_271

    mul-int/lit8 v3, v3, 0x35

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/e0;->D(Ljava/lang/Object;J)I

    move-result v4

    goto :goto_2f

    :pswitch_89
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_271

    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    goto :goto_2f

    :pswitch_9c
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_271

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    mul-int/lit8 v3, v3, 0x35

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    goto :goto_2f

    :pswitch_af
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_271

    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v4

    goto/16 :goto_2f

    :pswitch_c5
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_271

    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-static {v4}, Lcom/google/protobuf/Internal;->hashBoolean(Z)I

    move-result v4

    goto/16 :goto_2f

    :pswitch_df
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_271

    mul-int/lit8 v3, v3, 0x35

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/e0;->D(Ljava/lang/Object;J)I

    move-result v4

    goto/16 :goto_2f

    :pswitch_ed
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_271

    mul-int/lit8 v3, v3, 0x35

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/e0;->E(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/protobuf/Internal;->hashLong(J)I

    move-result v4

    goto/16 :goto_2f

    :pswitch_ff
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_271

    mul-int/lit8 v3, v3, 0x35

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/e0;->D(Ljava/lang/Object;J)I

    move-result v4

    goto/16 :goto_2f

    :pswitch_10d
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_271

    mul-int/lit8 v3, v3, 0x35

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/e0;->E(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/protobuf/Internal;->hashLong(J)I

    move-result v4

    goto/16 :goto_2f

    :pswitch_11f
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_271

    mul-int/lit8 v3, v3, 0x35

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/e0;->E(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/protobuf/Internal;->hashLong(J)I

    move-result v4

    goto/16 :goto_2f

    :pswitch_131
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_271

    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v4

    goto/16 :goto_2f

    :pswitch_14b
    invoke-virtual {p0, v5, v2, p1}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_271

    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Double;

    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/protobuf/Internal;->hashLong(J)I

    move-result v4

    goto/16 :goto_2f

    :pswitch_169
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    goto/16 :goto_2f

    :pswitch_177
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    goto/16 :goto_2f

    :pswitch_185
    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_191

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v8

    :cond_191
    :goto_191
    mul-int/lit8 v3, v3, 0x35

    add-int/2addr v3, v8

    goto/16 :goto_271

    :pswitch_196
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/protobuf/Internal;->hashLong(J)I

    move-result v4

    goto/16 :goto_2f

    :pswitch_1a4
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v4

    goto/16 :goto_2f

    :pswitch_1ae
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/protobuf/Internal;->hashLong(J)I

    move-result v4

    goto/16 :goto_2f

    :pswitch_1bc
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v4

    goto/16 :goto_2f

    :pswitch_1c6
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v4

    goto/16 :goto_2f

    :pswitch_1d0
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v4

    goto/16 :goto_2f

    :pswitch_1da
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    goto/16 :goto_2f

    :pswitch_1e8
    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_191

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v8

    goto :goto_191

    :pswitch_1f5
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v4

    goto/16 :goto_2f

    :pswitch_205
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->e(Ljava/lang/Object;J)Z

    move-result v4

    invoke-static {v4}, Lcom/google/protobuf/Internal;->hashBoolean(Z)I

    move-result v4

    goto/16 :goto_2f

    :pswitch_213
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v4

    goto/16 :goto_2f

    :pswitch_21d
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/protobuf/Internal;->hashLong(J)I

    move-result v4

    goto/16 :goto_2f

    :pswitch_22b
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v4

    goto/16 :goto_2f

    :pswitch_235
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/protobuf/Internal;->hashLong(J)I

    move-result v4

    goto/16 :goto_2f

    :pswitch_243
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/protobuf/Internal;->hashLong(J)I

    move-result v4

    goto/16 :goto_2f

    :pswitch_251
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->i(Ljava/lang/Object;J)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v4

    goto/16 :goto_2f

    :pswitch_25f
    mul-int/lit8 v3, v3, 0x35

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v6, v7}, Lcom/google/protobuf/x0$e;->h(Ljava/lang/Object;J)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/google/protobuf/Internal;->hashLong(J)I

    move-result v4

    goto/16 :goto_2f

    :cond_271
    :goto_271
    add-int/lit8 v2, v2, 0x3

    goto/16 :goto_5

    :cond_275
    mul-int/lit8 v3, v3, 0x35

    iget-object v0, p0, Lcom/google/protobuf/e0;->n:Lcom/google/protobuf/v0;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/v0;->g(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/protobuf/UnknownFieldSetLite;->hashCode()I

    move-result v0

    add-int/2addr v0, v3

    iget-boolean v1, p0, Lcom/google/protobuf/e0;->f:Z

    if-eqz v1, :cond_296

    mul-int/lit8 v0, v0, 0x35

    iget-object v1, p0, Lcom/google/protobuf/e0;->o:Lcom/google/protobuf/j;

    invoke-virtual {v1, p1}, Lcom/google/protobuf/j;->c(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object p1

    iget-object p1, p1, Lcom/google/protobuf/FieldSet;->a:Lcom/google/protobuf/t0;

    invoke-virtual {p1}, Lcom/google/protobuf/u0;->hashCode()I

    move-result p1

    add-int/2addr p1, v0

    return p1

    :cond_296
    return v0

    nop

    :pswitch_data_298
    .packed-switch 0x0
        :pswitch_25f
        :pswitch_251
        :pswitch_243
        :pswitch_235
        :pswitch_22b
        :pswitch_21d
        :pswitch_213
        :pswitch_205
        :pswitch_1f5
        :pswitch_1e8
        :pswitch_1da
        :pswitch_1d0
        :pswitch_1c6
        :pswitch_1bc
        :pswitch_1ae
        :pswitch_1a4
        :pswitch_196
        :pswitch_185
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_177
        :pswitch_169
        :pswitch_14b
        :pswitch_131
        :pswitch_11f
        :pswitch_10d
        :pswitch_ff
        :pswitch_ed
        :pswitch_df
        :pswitch_c5
        :pswitch_af
        :pswitch_9c
        :pswitch_89
        :pswitch_7c
        :pswitch_6f
        :pswitch_62
        :pswitch_51
        :pswitch_44
        :pswitch_33
        :pswitch_1d
    .end packed-switch
.end method

.method public final i(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;)Z
    .registers 14

    iget-object v0, p0, Lcom/google/protobuf/e0;->a:[I

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    const/4 v4, 0x1

    if-ge v3, v1, :cond_1f5

    invoke-virtual {p0, v3}, Lcom/google/protobuf/e0;->U(I)I

    move-result v5

    const v6, 0xfffff

    and-int v7, v5, v6

    int-to-long v7, v7

    invoke-static {v5}, Lcom/google/protobuf/e0;->T(I)I

    move-result v5

    packed-switch v5, :pswitch_data_21a

    goto/16 :goto_1ee

    :pswitch_1b
    add-int/lit8 v5, v3, 0x2

    aget v5, v0, v5

    and-int/2addr v5, v6

    int-to-long v5, v5

    sget-object v9, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v9, p1, v5, v6}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v10

    invoke-virtual {v9, p2, v5, v6}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v5

    if-ne v10, v5, :cond_3d

    invoke-virtual {v9, p1, v7, v8}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v9, p2, v7, v8}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/google/protobuf/s0;->l(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3d

    goto/16 :goto_1ee

    :cond_3d
    const/4 v4, 0x0

    goto/16 :goto_1ee

    :pswitch_40
    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v7, v8}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, p2, v7, v8}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/google/protobuf/s0;->l(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    goto/16 :goto_1ee

    :pswitch_50
    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, p1, v7, v8}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, p2, v7, v8}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/google/protobuf/s0;->l(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    goto/16 :goto_1ee

    :pswitch_60
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/protobuf/e0;->j(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;I)Z

    move-result v5

    if-eqz v5, :cond_3d

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v6, v5}, Lcom/google/protobuf/s0;->l(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3d

    goto/16 :goto_1ee

    :pswitch_78
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/protobuf/e0;->j(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;I)Z

    move-result v5

    if-eqz v5, :cond_3d

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v9

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v5

    cmp-long v7, v9, v5

    if-nez v7, :cond_3d

    goto/16 :goto_1ee

    :pswitch_8e
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/protobuf/e0;->j(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;I)Z

    move-result v5

    if-eqz v5, :cond_3d

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v6

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v5

    if-ne v6, v5, :cond_3d

    goto/16 :goto_1ee

    :pswitch_a2
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/protobuf/e0;->j(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;I)Z

    move-result v5

    if-eqz v5, :cond_3d

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v9

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v5

    cmp-long v7, v9, v5

    if-nez v7, :cond_3d

    goto/16 :goto_1ee

    :pswitch_b8
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/protobuf/e0;->j(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;I)Z

    move-result v5

    if-eqz v5, :cond_3d

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v6

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v5

    if-ne v6, v5, :cond_3d

    goto/16 :goto_1ee

    :pswitch_cc
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/protobuf/e0;->j(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;I)Z

    move-result v5

    if-eqz v5, :cond_3d

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v6

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v5

    if-ne v6, v5, :cond_3d

    goto/16 :goto_1ee

    :pswitch_e0
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/protobuf/e0;->j(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;I)Z

    move-result v5

    if-eqz v5, :cond_3d

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v6

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v5

    if-ne v6, v5, :cond_3d

    goto/16 :goto_1ee

    :pswitch_f4
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/protobuf/e0;->j(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;I)Z

    move-result v5

    if-eqz v5, :cond_3d

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v6, v5}, Lcom/google/protobuf/s0;->l(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3d

    goto/16 :goto_1ee

    :pswitch_10c
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/protobuf/e0;->j(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;I)Z

    move-result v5

    if-eqz v5, :cond_3d

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v6, v5}, Lcom/google/protobuf/s0;->l(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3d

    goto/16 :goto_1ee

    :pswitch_124
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/protobuf/e0;->j(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;I)Z

    move-result v5

    if-eqz v5, :cond_3d

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v6, v5}, Lcom/google/protobuf/s0;->l(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3d

    goto/16 :goto_1ee

    :pswitch_13c
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/protobuf/e0;->j(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;I)Z

    move-result v5

    if-eqz v5, :cond_3d

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/protobuf/x0$e;->e(Ljava/lang/Object;J)Z

    move-result v6

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/protobuf/x0$e;->e(Ljava/lang/Object;J)Z

    move-result v5

    if-ne v6, v5, :cond_3d

    goto/16 :goto_1ee

    :pswitch_150
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/protobuf/e0;->j(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;I)Z

    move-result v5

    if-eqz v5, :cond_3d

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v6

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v5

    if-ne v6, v5, :cond_3d

    goto/16 :goto_1ee

    :pswitch_164
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/protobuf/e0;->j(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;I)Z

    move-result v5

    if-eqz v5, :cond_3d

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v9

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v5

    cmp-long v7, v9, v5

    if-nez v7, :cond_3d

    goto/16 :goto_1ee

    :pswitch_17a
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/protobuf/e0;->j(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;I)Z

    move-result v5

    if-eqz v5, :cond_3d

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v6

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result v5

    if-ne v6, v5, :cond_3d

    goto :goto_1ee

    :pswitch_18d
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/protobuf/e0;->j(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;I)Z

    move-result v5

    if-eqz v5, :cond_3d

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v9

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v5

    cmp-long v7, v9, v5

    if-nez v7, :cond_3d

    goto :goto_1ee

    :pswitch_1a2
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/protobuf/e0;->j(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;I)Z

    move-result v5

    if-eqz v5, :cond_3d

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v9

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v5

    cmp-long v7, v9, v5

    if-nez v7, :cond_3d

    goto :goto_1ee

    :pswitch_1b7
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/protobuf/e0;->j(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;I)Z

    move-result v5

    if-eqz v5, :cond_3d

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/protobuf/x0$e;->i(Ljava/lang/Object;J)F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v6

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/protobuf/x0$e;->i(Ljava/lang/Object;J)F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v5

    if-ne v6, v5, :cond_3d

    goto :goto_1ee

    :pswitch_1d2
    invoke-virtual {p0, p1, p2, v3}, Lcom/google/protobuf/e0;->j(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;I)Z

    move-result v5

    if-eqz v5, :cond_3d

    sget-object v5, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v5, p1, v7, v8}, Lcom/google/protobuf/x0$e;->h(Ljava/lang/Object;J)D

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v9

    invoke-virtual {v5, p2, v7, v8}, Lcom/google/protobuf/x0$e;->h(Ljava/lang/Object;J)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v5

    cmp-long v7, v9, v5

    if-nez v7, :cond_3d

    :goto_1ee
    if-nez v4, :cond_1f1

    goto :goto_205

    :cond_1f1
    add-int/lit8 v3, v3, 0x3

    goto/16 :goto_5

    :cond_1f5
    iget-object v0, p0, Lcom/google/protobuf/e0;->n:Lcom/google/protobuf/v0;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/v0;->g(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v1

    invoke-virtual {v0, p2}, Lcom/google/protobuf/v0;->g(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/google/protobuf/UnknownFieldSetLite;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_206

    :goto_205
    return v2

    :cond_206
    iget-boolean v0, p0, Lcom/google/protobuf/e0;->f:Z

    if-eqz v0, :cond_219

    iget-object v0, p0, Lcom/google/protobuf/e0;->o:Lcom/google/protobuf/j;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/j;->c(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object p1

    invoke-virtual {v0, p2}, Lcom/google/protobuf/j;->c(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/google/protobuf/FieldSet;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_219
    return v4

    :pswitch_data_21a
    .packed-switch 0x0
        :pswitch_1d2
        :pswitch_1b7
        :pswitch_1a2
        :pswitch_18d
        :pswitch_17a
        :pswitch_164
        :pswitch_150
        :pswitch_13c
        :pswitch_124
        :pswitch_10c
        :pswitch_f4
        :pswitch_e0
        :pswitch_cc
        :pswitch_b8
        :pswitch_a2
        :pswitch_8e
        :pswitch_78
        :pswitch_60
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_40
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
        :pswitch_1b
    .end packed-switch
.end method

.method public final j(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;I)Z
    .registers 4

    invoke-virtual {p0, p3, p1}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p3, p2}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result p2

    if-ne p1, p2, :cond_c

    const/4 p1, 0x1

    return p1

    :cond_c
    const/4 p1, 0x0

    return p1
.end method

.method public final m(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/protobuf/v0;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<UT:",
            "Ljava/lang/Object;",
            "UB:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "ITUB;",
            "Lcom/google/protobuf/v0<",
            "TUT;TUB;>;",
            "Ljava/lang/Object;",
            ")TUB;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/protobuf/e0;->a:[I

    aget v0, v0, p2

    invoke-virtual {p0, p2}, Lcom/google/protobuf/e0;->U(I)I

    move-result v1

    const v2, 0xfffff

    and-int/2addr v1, v2

    int-to-long v1, v1

    sget-object v3, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v3, p1, v1, v2}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_16

    goto :goto_1c

    :cond_16
    invoke-virtual {p0, p2}, Lcom/google/protobuf/e0;->n(I)Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v1

    if-nez v1, :cond_1d

    :goto_1c
    return-object p3

    :cond_1d
    iget-object v2, p0, Lcom/google/protobuf/e0;->p:Lcom/google/protobuf/y;

    invoke-interface {v2, p1}, Lcom/google/protobuf/y;->c(Ljava/lang/Object;)Lcom/google/protobuf/MapFieldLite;

    move-result-object p1

    invoke-virtual {p0, p2}, Lcom/google/protobuf/e0;->o(I)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {v2, p2}, Lcom/google/protobuf/y;->b(Ljava/lang/Object;)Lcom/google/protobuf/MapEntryLite$b;

    move-result-object p2

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_33
    :goto_33
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v1, v3}, Lcom/google/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v3

    if-nez v3, :cond_33

    if-nez p3, :cond_55

    invoke-virtual {p4, p5}, Lcom/google/protobuf/v0;->f(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object p3

    :cond_55
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {p2, v3, v4}, Lcom/google/protobuf/MapEntryLite;->computeSerializedSize(Lcom/google/protobuf/MapEntryLite$b;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v3

    invoke-static {v3}, Lcom/google/protobuf/ByteString;->newCodedBuilder(I)Lcom/google/protobuf/ByteString$g;

    move-result-object v3

    iget-object v4, v3, Lcom/google/protobuf/ByteString$g;->a:Lcom/google/protobuf/CodedOutputStream;

    :try_start_67
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4, p2, v5, v2}, Lcom/google/protobuf/MapEntryLite;->writeTo(Lcom/google/protobuf/CodedOutputStream;Lcom/google/protobuf/MapEntryLite$b;Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_72
    .catch Ljava/io/IOException; {:try_start_67 .. :try_end_72} :catch_85

    iget-object v2, v3, Lcom/google/protobuf/ByteString$g;->a:Lcom/google/protobuf/CodedOutputStream;

    invoke-virtual {v2}, Lcom/google/protobuf/CodedOutputStream;->checkNoSpaceLeft()V

    new-instance v2, Lcom/google/protobuf/ByteString$i;

    iget-object v3, v3, Lcom/google/protobuf/ByteString$g;->b:[B

    invoke-direct {v2, v3}, Lcom/google/protobuf/ByteString$i;-><init>([B)V

    invoke-virtual {p4, p3, v0, v2}, Lcom/google/protobuf/v0;->d(Ljava/lang/Object;ILcom/google/protobuf/ByteString;)V

    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_33

    :catch_85
    move-exception p1

    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :cond_8c
    return-object p3
.end method

.method public final n(I)Lcom/google/protobuf/Internal$EnumVerifier;
    .registers 3

    div-int/lit8 p1, p1, 0x3

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x1

    iget-object v0, p0, Lcom/google/protobuf/e0;->b:[Ljava/lang/Object;

    aget-object p1, v0, p1

    check-cast p1, Lcom/google/protobuf/Internal$EnumVerifier;

    return-object p1
.end method

.method public final newInstance()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/protobuf/e0;->l:Lcom/google/protobuf/g0;

    iget-object v1, p0, Lcom/google/protobuf/e0;->e:Lcom/google/protobuf/MessageLite;

    invoke-interface {v0, v1}, Lcom/google/protobuf/g0;->a(Ljava/lang/Object;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    return-object v0
.end method

.method public final o(I)Ljava/lang/Object;
    .registers 3

    div-int/lit8 p1, p1, 0x3

    mul-int/lit8 p1, p1, 0x2

    iget-object v0, p0, Lcom/google/protobuf/e0;->b:[Ljava/lang/Object;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final p(I)Lcom/google/protobuf/r0;
    .registers 5

    div-int/lit8 p1, p1, 0x3

    mul-int/lit8 p1, p1, 0x2

    iget-object v0, p0, Lcom/google/protobuf/e0;->b:[Ljava/lang/Object;

    aget-object v1, v0, p1

    check-cast v1, Lcom/google/protobuf/r0;

    if-eqz v1, :cond_d

    return-object v1

    :cond_d
    sget-object v1, Lcom/google/protobuf/m0;->c:Lcom/google/protobuf/m0;

    add-int/lit8 v2, p1, 0x1

    aget-object v2, v0, v2

    check-cast v2, Ljava/lang/Class;

    invoke-virtual {v1, v2}, Lcom/google/protobuf/m0;->a(Ljava/lang/Class;)Lcom/google/protobuf/r0;

    move-result-object v1

    aput-object v1, v0, p1

    return-object v1
.end method

.method public final r(ILjava/lang/Object;)Z
    .registers 11

    add-int/lit8 v0, p1, 0x2

    iget-object v1, p0, Lcom/google/protobuf/e0;->a:[I

    aget v0, v1, v0

    const v1, 0xfffff

    and-int v2, v0, v1

    int-to-long v2, v2

    const-wide/32 v4, 0xfffff

    const/4 v6, 0x1

    cmp-long v7, v2, v4

    if-nez v7, :cond_106

    invoke-virtual {p0, p1}, Lcom/google/protobuf/e0;->U(I)I

    move-result p1

    and-int v0, p1, v1

    int-to-long v0, v0

    invoke-static {p1}, Lcom/google/protobuf/e0;->T(I)I

    move-result p1

    const-wide/16 v2, 0x0

    packed-switch p1, :pswitch_data_116

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :pswitch_2a
    sget-object p1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_114

    goto/16 :goto_113

    :pswitch_34
    sget-object p1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide p1

    cmp-long v0, p1, v2

    if-eqz v0, :cond_114

    goto/16 :goto_113

    :pswitch_40
    sget-object p1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_114

    goto/16 :goto_113

    :pswitch_4a
    sget-object p1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide p1

    cmp-long v0, p1, v2

    if-eqz v0, :cond_114

    goto/16 :goto_113

    :pswitch_56
    sget-object p1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_114

    goto/16 :goto_113

    :pswitch_60
    sget-object p1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_114

    goto/16 :goto_113

    :pswitch_6a
    sget-object p1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_114

    goto/16 :goto_113

    :pswitch_74
    sget-object p1, Lcom/google/protobuf/ByteString;->EMPTY:Lcom/google/protobuf/ByteString;

    sget-object v2, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v2, p2, v0, v1}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/google/protobuf/ByteString;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v6

    return p1

    :pswitch_82
    sget-object p1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_114

    goto/16 :goto_113

    :pswitch_8c
    sget-object p1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    instance-of p2, p1, Ljava/lang/String;

    if-eqz p2, :cond_9e

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    xor-int/2addr p1, v6

    return p1

    :cond_9e
    instance-of p2, p1, Lcom/google/protobuf/ByteString;

    if-eqz p2, :cond_aa

    sget-object p2, Lcom/google/protobuf/ByteString;->EMPTY:Lcom/google/protobuf/ByteString;

    invoke-virtual {p2, p1}, Lcom/google/protobuf/ByteString;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v6

    return p1

    :cond_aa
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :pswitch_b0
    sget-object p1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/protobuf/x0$e;->e(Ljava/lang/Object;J)Z

    move-result p1

    return p1

    :pswitch_b7
    sget-object p1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_114

    goto :goto_113

    :pswitch_c0
    sget-object p1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide p1

    cmp-long v0, p1, v2

    if-eqz v0, :cond_114

    goto :goto_113

    :pswitch_cb
    sget-object p1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_114

    goto :goto_113

    :pswitch_d4
    sget-object p1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide p1

    cmp-long v0, p1, v2

    if-eqz v0, :cond_114

    goto :goto_113

    :pswitch_df
    sget-object p1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide p1

    cmp-long v0, p1, v2

    if-eqz v0, :cond_114

    goto :goto_113

    :pswitch_ea
    sget-object p1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/protobuf/x0$e;->i(Ljava/lang/Object;J)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    if-eqz p1, :cond_114

    goto :goto_113

    :pswitch_f7
    sget-object p1, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {p1, p2, v0, v1}, Lcom/google/protobuf/x0$e;->h(Ljava/lang/Object;J)D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide p1

    cmp-long v0, p1, v2

    if-eqz v0, :cond_114

    goto :goto_113

    :cond_106
    ushr-int/lit8 p1, v0, 0x14

    shl-int p1, v6, p1

    sget-object v0, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v0, p2, v2, v3}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result p2

    and-int/2addr p1, p2

    if-eqz p1, :cond_114

    :goto_113
    return v6

    :cond_114
    const/4 p1, 0x0

    return p1

    :pswitch_data_116
    .packed-switch 0x0
        :pswitch_f7
        :pswitch_ea
        :pswitch_df
        :pswitch_d4
        :pswitch_cb
        :pswitch_c0
        :pswitch_b7
        :pswitch_b0
        :pswitch_8c
        :pswitch_82
        :pswitch_74
        :pswitch_6a
        :pswitch_60
        :pswitch_56
        :pswitch_4a
        :pswitch_40
        :pswitch_34
        :pswitch_2a
    .end packed-switch
.end method

.method public final s(Ljava/lang/Object;IIII)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;IIII)Z"
        }
    .end annotation

    const v0, 0xfffff

    if-ne p3, v0, :cond_a

    invoke-virtual {p0, p2, p1}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result p1

    return p1

    :cond_a
    and-int p1, p4, p5

    if-eqz p1, :cond_10

    const/4 p1, 0x1

    return p1

    :cond_10
    const/4 p1, 0x0

    return p1
.end method

.method public final u(IILjava/lang/Object;)Z
    .registers 6

    add-int/lit8 p2, p2, 0x2

    iget-object v0, p0, Lcom/google/protobuf/e0;->a:[I

    aget p2, v0, p2

    const v0, 0xfffff

    and-int/2addr p2, v0

    int-to-long v0, p2

    sget-object p2, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {p2, p3, v0, v1}, Lcom/google/protobuf/x0$e;->j(Ljava/lang/Object;J)I

    move-result p2

    if-ne p2, p1, :cond_15

    const/4 p1, 0x1

    return p1

    :cond_15
    const/4 p1, 0x0

    return p1
.end method

.method public final v(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/protobuf/ExtensionRegistryLite;Lcom/google/protobuf/f;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p2}, Lcom/google/protobuf/e0;->U(I)I

    move-result p2

    const v0, 0xfffff

    and-int/2addr p2, v0

    int-to-long v0, p2

    sget-object p2, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {p2, p1, v0, v1}, Lcom/google/protobuf/x0$e;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    iget-object v2, p0, Lcom/google/protobuf/e0;->p:Lcom/google/protobuf/y;

    if-nez p2, :cond_1b

    invoke-interface {v2}, Lcom/google/protobuf/y;->f()Lcom/google/protobuf/MapFieldLite;

    move-result-object p2

    invoke-static {v0, v1, p1, p2}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_2c

    :cond_1b
    invoke-interface {v2, p2}, Lcom/google/protobuf/y;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    invoke-interface {v2}, Lcom/google/protobuf/y;->f()Lcom/google/protobuf/MapFieldLite;

    move-result-object v3

    invoke-interface {v2, v3, p2}, Lcom/google/protobuf/y;->a(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/protobuf/MapFieldLite;

    invoke-static {v0, v1, p1, v3}, Lcom/google/protobuf/x0;->s(JLjava/lang/Object;Ljava/lang/Object;)V

    move-object p2, v3

    :cond_2c
    :goto_2c
    invoke-interface {v2, p2}, Lcom/google/protobuf/y;->c(Ljava/lang/Object;)Lcom/google/protobuf/MapFieldLite;

    move-result-object p1

    invoke-interface {v2, p3}, Lcom/google/protobuf/y;->b(Ljava/lang/Object;)Lcom/google/protobuf/MapEntryLite$b;

    move-result-object p2

    const/4 p3, 0x2

    invoke-virtual {p5, p3}, Lcom/google/protobuf/f;->x(I)V

    iget-object v0, p5, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/google/protobuf/CodedInputStream;->pushLimit(I)I

    move-result v1

    iget-object v2, p2, Lcom/google/protobuf/MapEntryLite$b;->b:Ljava/lang/Object;

    iget-object v3, p2, Lcom/google/protobuf/MapEntryLite$b;->d:Ljava/lang/Object;

    move-object v4, v3

    :goto_47
    :try_start_47
    invoke-virtual {p5}, Lcom/google/protobuf/f;->a()I

    move-result v5

    const v6, 0x7fffffff

    if-eq v5, v6, :cond_8d

    invoke-virtual {v0}, Lcom/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v6
    :try_end_54
    .catchall {:try_start_47 .. :try_end_54} :catchall_6b

    if-eqz v6, :cond_57

    goto :goto_8d

    :cond_57
    const/4 v6, 0x1

    const-string v7, "Unable to parse map entry."

    if-eq v5, v6, :cond_78

    if-eq v5, p3, :cond_6d

    :try_start_5e
    invoke-virtual {p5}, Lcom/google/protobuf/f;->y()Z

    move-result v5

    if-eqz v5, :cond_65

    goto :goto_47

    :cond_65
    new-instance v5, Lcom/google/protobuf/InvalidProtocolBufferException;

    invoke-direct {v5, v7}, Lcom/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    throw v5

    :catchall_6b
    move-exception p1

    goto :goto_94

    :cond_6d
    iget-object v5, p2, Lcom/google/protobuf/MapEntryLite$b;->c:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {p5, v5, v6, p4}, Lcom/google/protobuf/f;->i(Lcom/google/protobuf/WireFormat$FieldType;Ljava/lang/Class;Lcom/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v4

    goto :goto_47

    :cond_78
    iget-object v5, p2, Lcom/google/protobuf/MapEntryLite$b;->a:Lcom/google/protobuf/WireFormat$FieldType;

    const/4 v6, 0x0

    invoke-virtual {p5, v5, v6, v6}, Lcom/google/protobuf/f;->i(Lcom/google/protobuf/WireFormat$FieldType;Ljava/lang/Class;Lcom/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v2
    :try_end_7f
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_5e .. :try_end_7f} :catch_80
    .catchall {:try_start_5e .. :try_end_7f} :catchall_6b

    goto :goto_47

    :catch_80
    :try_start_80
    invoke-virtual {p5}, Lcom/google/protobuf/f;->y()Z

    move-result v5

    if-eqz v5, :cond_87

    goto :goto_47

    :cond_87
    new-instance p1, Lcom/google/protobuf/InvalidProtocolBufferException;

    invoke-direct {p1, v7}, Lcom/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8d
    :goto_8d
    invoke-interface {p1, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_90
    .catchall {:try_start_80 .. :try_end_90} :catchall_6b

    invoke-virtual {v0, v1}, Lcom/google/protobuf/CodedInputStream;->popLimit(I)V

    return-void

    :goto_94
    invoke-virtual {v0, v1}, Lcom/google/protobuf/CodedInputStream;->popLimit(I)V

    throw p1
.end method

.method public final w(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 9

    invoke-virtual {p0, p1, p3}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-virtual {p0, p1}, Lcom/google/protobuf/e0;->U(I)I

    move-result v0

    const v1, 0xfffff

    and-int/2addr v0, v1

    int-to-long v0, v0

    sget-object v2, Lcom/google/protobuf/e0;->r:Lsun/misc/Unsafe;

    invoke-virtual {v2, p3, v0, v1}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_53

    invoke-virtual {p0, p1}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object p3

    invoke-virtual {p0, p1, p2}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3a

    invoke-static {v3}, Lcom/google/protobuf/e0;->t(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2c

    invoke-virtual {v2, p2, v0, v1, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_36

    :cond_2c
    invoke-interface {p3}, Lcom/google/protobuf/r0;->newInstance()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {p3, v4, v3}, Lcom/google/protobuf/r0;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, p2, v0, v1, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :goto_36
    invoke-virtual {p0, p1, p2}, Lcom/google/protobuf/e0;->O(ILjava/lang/Object;)V

    return-void

    :cond_3a
    invoke-virtual {v2, p2, v0, v1}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/google/protobuf/e0;->t(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4f

    invoke-interface {p3}, Lcom/google/protobuf/r0;->newInstance()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {p3, v4, p1}, Lcom/google/protobuf/r0;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, p2, v0, v1, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object p1, v4

    :cond_4f
    invoke-interface {p3, p1, v3}, Lcom/google/protobuf/r0;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_53
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Source subfield "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/google/protobuf/e0;->a:[I

    aget p1, v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is present but null: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final x(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 10

    iget-object v0, p0, Lcom/google/protobuf/e0;->a:[I

    aget v1, v0, p1

    invoke-virtual {p0, v1, p1, p3}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    return-void

    :cond_b
    invoke-virtual {p0, p1}, Lcom/google/protobuf/e0;->U(I)I

    move-result v2

    const v3, 0xfffff

    and-int/2addr v2, v3

    int-to-long v2, v2

    sget-object v4, Lcom/google/protobuf/e0;->r:Lsun/misc/Unsafe;

    invoke-virtual {v4, p3, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_57

    invoke-virtual {p0, p1}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object p3

    invoke-virtual {p0, v1, p1, p2}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3e

    invoke-static {v5}, Lcom/google/protobuf/e0;->t(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30

    invoke-virtual {v4, p2, v2, v3, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_3a

    :cond_30
    invoke-interface {p3}, Lcom/google/protobuf/r0;->newInstance()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p3, v0, v5}, Lcom/google/protobuf/r0;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, p2, v2, v3, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :goto_3a
    invoke-virtual {p0, v1, p1, p2}, Lcom/google/protobuf/e0;->P(IILjava/lang/Object;)V

    return-void

    :cond_3e
    invoke-virtual {v4, p2, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/google/protobuf/e0;->t(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_53

    invoke-interface {p3}, Lcom/google/protobuf/r0;->newInstance()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p3, v0, p1}, Lcom/google/protobuf/r0;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, p2, v2, v3, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object p1, v0

    :cond_53
    invoke-interface {p3, p1, v5}, Lcom/google/protobuf/r0;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_57
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Source subfield "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget p1, v0, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is present but null: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final y(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 6

    invoke-virtual {p0, p1}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v0

    invoke-virtual {p0, p1}, Lcom/google/protobuf/e0;->U(I)I

    move-result v1

    const v2, 0xfffff

    and-int/2addr v1, v2

    int-to-long v1, v1

    invoke-virtual {p0, p1, p2}, Lcom/google/protobuf/e0;->r(ILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_18

    invoke-interface {v0}, Lcom/google/protobuf/r0;->newInstance()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_18
    sget-object p1, Lcom/google/protobuf/e0;->r:Lsun/misc/Unsafe;

    invoke-virtual {p1, p2, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/google/protobuf/e0;->t(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_25

    return-object p1

    :cond_25
    invoke-interface {v0}, Lcom/google/protobuf/r0;->newInstance()Ljava/lang/Object;

    move-result-object p2

    if-eqz p1, :cond_2e

    invoke-interface {v0, p2, p1}, Lcom/google/protobuf/r0;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_2e
    return-object p2
.end method

.method public final z(IILjava/lang/Object;)Ljava/lang/Object;
    .registers 7

    invoke-virtual {p0, p2}, Lcom/google/protobuf/e0;->p(I)Lcom/google/protobuf/r0;

    move-result-object v0

    invoke-virtual {p0, p1, p2, p3}, Lcom/google/protobuf/e0;->u(IILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f

    invoke-interface {v0}, Lcom/google/protobuf/r0;->newInstance()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_f
    sget-object p1, Lcom/google/protobuf/e0;->r:Lsun/misc/Unsafe;

    invoke-virtual {p0, p2}, Lcom/google/protobuf/e0;->U(I)I

    move-result p2

    const v1, 0xfffff

    and-int/2addr p2, v1

    int-to-long v1, p2

    invoke-virtual {p1, p3, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/google/protobuf/e0;->t(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_25

    return-object p1

    :cond_25
    invoke-interface {v0}, Lcom/google/protobuf/r0;->newInstance()Ljava/lang/Object;

    move-result-object p2

    if-eqz p1, :cond_2e

    invoke-interface {v0, p2, p1}, Lcom/google/protobuf/r0;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_2e
    return-object p2
.end method

###### Class com.google.protobuf.e0.a (com.google.protobuf.e0$a)
.class public final synthetic Lcom/google/protobuf/e0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation


# static fields
.field public static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lcom/google/protobuf/WireFormat$FieldType;->values()[Lcom/google/protobuf/WireFormat$FieldType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/google/protobuf/e0$a;->a:[I

    :try_start_9
    sget-object v1, Lcom/google/protobuf/WireFormat$FieldType;->BOOL:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/google/protobuf/e0$a;->a:[I

    sget-object v1, Lcom/google/protobuf/WireFormat$FieldType;->BYTES:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/google/protobuf/e0$a;->a:[I

    sget-object v1, Lcom/google/protobuf/WireFormat$FieldType;->DOUBLE:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/google/protobuf/e0$a;->a:[I

    sget-object v1, Lcom/google/protobuf/WireFormat$FieldType;->FIXED32:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Lcom/google/protobuf/e0$a;->a:[I

    sget-object v1, Lcom/google/protobuf/WireFormat$FieldType;->SFIXED32:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    :try_start_3e
    sget-object v0, Lcom/google/protobuf/e0$a;->a:[I

    sget-object v1, Lcom/google/protobuf/WireFormat$FieldType;->FIXED64:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_49
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3e .. :try_end_49} :catch_49

    :catch_49
    :try_start_49
    sget-object v0, Lcom/google/protobuf/e0$a;->a:[I

    sget-object v1, Lcom/google/protobuf/WireFormat$FieldType;->SFIXED64:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_54
    .catch Ljava/lang/NoSuchFieldError; {:try_start_49 .. :try_end_54} :catch_54

    :catch_54
    :try_start_54
    sget-object v0, Lcom/google/protobuf/e0$a;->a:[I

    sget-object v1, Lcom/google/protobuf/WireFormat$FieldType;->FLOAT:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_60
    .catch Ljava/lang/NoSuchFieldError; {:try_start_54 .. :try_end_60} :catch_60

    :catch_60
    :try_start_60
    sget-object v0, Lcom/google/protobuf/e0$a;->a:[I

    sget-object v1, Lcom/google/protobuf/WireFormat$FieldType;->ENUM:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_6c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_60 .. :try_end_6c} :catch_6c

    :catch_6c
    :try_start_6c
    sget-object v0, Lcom/google/protobuf/e0$a;->a:[I

    sget-object v1, Lcom/google/protobuf/WireFormat$FieldType;->INT32:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_78
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6c .. :try_end_78} :catch_78

    :catch_78
    :try_start_78
    sget-object v0, Lcom/google/protobuf/e0$a;->a:[I

    sget-object v1, Lcom/google/protobuf/WireFormat$FieldType;->UINT32:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0xb

    aput v2, v0, v1
    :try_end_84
    .catch Ljava/lang/NoSuchFieldError; {:try_start_78 .. :try_end_84} :catch_84

    :catch_84
    :try_start_84
    sget-object v0, Lcom/google/protobuf/e0$a;->a:[I

    sget-object v1, Lcom/google/protobuf/WireFormat$FieldType;->INT64:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0xc

    aput v2, v0, v1
    :try_end_90
    .catch Ljava/lang/NoSuchFieldError; {:try_start_84 .. :try_end_90} :catch_90

    :catch_90
    :try_start_90
    sget-object v0, Lcom/google/protobuf/e0$a;->a:[I

    sget-object v1, Lcom/google/protobuf/WireFormat$FieldType;->UINT64:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0xd

    aput v2, v0, v1
    :try_end_9c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_90 .. :try_end_9c} :catch_9c

    :catch_9c
    :try_start_9c
    sget-object v0, Lcom/google/protobuf/e0$a;->a:[I

    sget-object v1, Lcom/google/protobuf/WireFormat$FieldType;->MESSAGE:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0xe

    aput v2, v0, v1
    :try_end_a8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9c .. :try_end_a8} :catch_a8

    :catch_a8
    :try_start_a8
    sget-object v0, Lcom/google/protobuf/e0$a;->a:[I

    sget-object v1, Lcom/google/protobuf/WireFormat$FieldType;->SINT32:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0xf

    aput v2, v0, v1
    :try_end_b4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a8 .. :try_end_b4} :catch_b4

    :catch_b4
    :try_start_b4
    sget-object v0, Lcom/google/protobuf/e0$a;->a:[I

    sget-object v1, Lcom/google/protobuf/WireFormat$FieldType;->SINT64:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0x10

    aput v2, v0, v1
    :try_end_c0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b4 .. :try_end_c0} :catch_c0

    :catch_c0
    :try_start_c0
    sget-object v0, Lcom/google/protobuf/e0$a;->a:[I

    sget-object v1, Lcom/google/protobuf/WireFormat$FieldType;->STRING:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0x11

    aput v2, v0, v1
    :try_end_cc
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c0 .. :try_end_cc} :catch_cc

    :catch_cc
    return-void
.end method
