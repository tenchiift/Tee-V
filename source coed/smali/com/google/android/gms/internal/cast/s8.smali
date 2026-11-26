###### Class com.google.android.gms.internal.cast.s8 (com.google.android.gms.internal.cast.s8)
.class public final enum Lcom/google/android/gms/internal/cast/s8;
.super Ljava/lang/Enum;


# static fields
.field public static final synthetic b:[Lcom/google/android/gms/internal/cast/s8;


# instance fields
.field public final a:Lcom/google/android/gms/internal/cast/t8;


# direct methods
.method static constructor <clinit>()V
    .registers 38

    new-instance v0, Lcom/google/android/gms/internal/cast/s8;

    sget-object v1, Lcom/google/android/gms/internal/cast/t8;->e:Lcom/google/android/gms/internal/cast/t8;

    const-string v2, "DOUBLE"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/google/android/gms/internal/cast/s8;-><init>(Ljava/lang/String;ILcom/google/android/gms/internal/cast/t8;)V

    new-instance v1, Lcom/google/android/gms/internal/cast/s8;

    sget-object v2, Lcom/google/android/gms/internal/cast/t8;->d:Lcom/google/android/gms/internal/cast/t8;

    const-string v4, "FLOAT"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/google/android/gms/internal/cast/s8;-><init>(Ljava/lang/String;ILcom/google/android/gms/internal/cast/t8;)V

    new-instance v2, Lcom/google/android/gms/internal/cast/s8;

    sget-object v4, Lcom/google/android/gms/internal/cast/t8;->c:Lcom/google/android/gms/internal/cast/t8;

    const-string v6, "INT64"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lcom/google/android/gms/internal/cast/s8;-><init>(Ljava/lang/String;ILcom/google/android/gms/internal/cast/t8;)V

    new-instance v6, Lcom/google/android/gms/internal/cast/s8;

    const-string v8, "UINT64"

    const/4 v9, 0x3

    invoke-direct {v6, v8, v9, v4}, Lcom/google/android/gms/internal/cast/s8;-><init>(Ljava/lang/String;ILcom/google/android/gms/internal/cast/t8;)V

    new-instance v8, Lcom/google/android/gms/internal/cast/s8;

    sget-object v10, Lcom/google/android/gms/internal/cast/t8;->b:Lcom/google/android/gms/internal/cast/t8;

    const-string v11, "INT32"

    const/4 v12, 0x4

    invoke-direct {v8, v11, v12, v10}, Lcom/google/android/gms/internal/cast/s8;-><init>(Ljava/lang/String;ILcom/google/android/gms/internal/cast/t8;)V

    new-instance v11, Lcom/google/android/gms/internal/cast/s8;

    const-string v13, "FIXED64"

    const/4 v14, 0x5

    invoke-direct {v11, v13, v14, v4}, Lcom/google/android/gms/internal/cast/s8;-><init>(Ljava/lang/String;ILcom/google/android/gms/internal/cast/t8;)V

    new-instance v13, Lcom/google/android/gms/internal/cast/s8;

    const-string v15, "FIXED32"

    const/16 v16, 0x0

    const/4 v3, 0x6

    invoke-direct {v13, v15, v3, v10}, Lcom/google/android/gms/internal/cast/s8;-><init>(Ljava/lang/String;ILcom/google/android/gms/internal/cast/t8;)V

    new-instance v15, Lcom/google/android/gms/internal/cast/s8;

    const/16 v17, 0x6

    sget-object v3, Lcom/google/android/gms/internal/cast/t8;->f:Lcom/google/android/gms/internal/cast/t8;

    const/16 v18, 0x1

    const-string v5, "BOOL"

    const/16 v19, 0x2

    const/4 v7, 0x7

    invoke-direct {v15, v5, v7, v3}, Lcom/google/android/gms/internal/cast/s8;-><init>(Ljava/lang/String;ILcom/google/android/gms/internal/cast/t8;)V

    new-instance v3, Lcom/google/android/gms/internal/cast/s8;

    sget-object v5, Lcom/google/android/gms/internal/cast/t8;->g:Lcom/google/android/gms/internal/cast/t8;

    const/16 v20, 0x7

    const-string v7, "STRING"

    const/16 v21, 0x3

    const/16 v9, 0x8

    invoke-direct {v3, v7, v9, v5}, Lcom/google/android/gms/internal/cast/s8;-><init>(Ljava/lang/String;ILcom/google/android/gms/internal/cast/t8;)V

    new-instance v5, Lcom/google/android/gms/internal/cast/s8;

    sget-object v7, Lcom/google/android/gms/internal/cast/t8;->j:Lcom/google/android/gms/internal/cast/t8;

    const/16 v22, 0x8

    const-string v9, "GROUP"

    const/16 v23, 0x4

    const/16 v12, 0x9

    invoke-direct {v5, v9, v12, v7}, Lcom/google/android/gms/internal/cast/s8;-><init>(Ljava/lang/String;ILcom/google/android/gms/internal/cast/t8;)V

    new-instance v9, Lcom/google/android/gms/internal/cast/s8;

    const/16 v24, 0x9

    const-string v12, "MESSAGE"

    const/16 v25, 0x5

    const/16 v14, 0xa

    invoke-direct {v9, v12, v14, v7}, Lcom/google/android/gms/internal/cast/s8;-><init>(Ljava/lang/String;ILcom/google/android/gms/internal/cast/t8;)V

    new-instance v7, Lcom/google/android/gms/internal/cast/s8;

    sget-object v12, Lcom/google/android/gms/internal/cast/t8;->h:Lcom/google/android/gms/internal/cast/t8;

    const/16 v26, 0xa

    const-string v14, "BYTES"

    move-object/from16 v27, v0

    const/16 v0, 0xb

    invoke-direct {v7, v14, v0, v12}, Lcom/google/android/gms/internal/cast/s8;-><init>(Ljava/lang/String;ILcom/google/android/gms/internal/cast/t8;)V

    new-instance v12, Lcom/google/android/gms/internal/cast/s8;

    const-string v14, "UINT32"

    const/16 v28, 0xb

    const/16 v0, 0xc

    invoke-direct {v12, v14, v0, v10}, Lcom/google/android/gms/internal/cast/s8;-><init>(Ljava/lang/String;ILcom/google/android/gms/internal/cast/t8;)V

    new-instance v14, Lcom/google/android/gms/internal/cast/s8;

    const/16 v29, 0xc

    sget-object v0, Lcom/google/android/gms/internal/cast/t8;->i:Lcom/google/android/gms/internal/cast/t8;

    move-object/from16 v30, v1

    const-string v1, "ENUM"

    move-object/from16 v31, v2

    const/16 v2, 0xd

    invoke-direct {v14, v1, v2, v0}, Lcom/google/android/gms/internal/cast/s8;-><init>(Ljava/lang/String;ILcom/google/android/gms/internal/cast/t8;)V

    new-instance v0, Lcom/google/android/gms/internal/cast/s8;

    const-string v1, "SFIXED32"

    const/16 v32, 0xd

    const/16 v2, 0xe

    invoke-direct {v0, v1, v2, v10}, Lcom/google/android/gms/internal/cast/s8;-><init>(Ljava/lang/String;ILcom/google/android/gms/internal/cast/t8;)V

    new-instance v1, Lcom/google/android/gms/internal/cast/s8;

    const/16 v33, 0xe

    const-string v2, "SFIXED64"

    move-object/from16 v34, v0

    const/16 v0, 0xf

    invoke-direct {v1, v2, v0, v4}, Lcom/google/android/gms/internal/cast/s8;-><init>(Ljava/lang/String;ILcom/google/android/gms/internal/cast/t8;)V

    new-instance v2, Lcom/google/android/gms/internal/cast/s8;

    const/16 v35, 0xf

    const-string v0, "SINT32"

    move-object/from16 v36, v1

    const/16 v1, 0x10

    invoke-direct {v2, v0, v1, v10}, Lcom/google/android/gms/internal/cast/s8;-><init>(Ljava/lang/String;ILcom/google/android/gms/internal/cast/t8;)V

    new-instance v0, Lcom/google/android/gms/internal/cast/s8;

    const-string v10, "SINT64"

    const/16 v37, 0x10

    const/16 v1, 0x11

    invoke-direct {v0, v10, v1, v4}, Lcom/google/android/gms/internal/cast/s8;-><init>(Ljava/lang/String;ILcom/google/android/gms/internal/cast/t8;)V

    const/16 v4, 0x12

    new-array v4, v4, [Lcom/google/android/gms/internal/cast/s8;

    aput-object v27, v4, v16

    aput-object v30, v4, v18

    aput-object v31, v4, v19

    aput-object v6, v4, v21

    aput-object v8, v4, v23

    aput-object v11, v4, v25

    aput-object v13, v4, v17

    aput-object v15, v4, v20

    aput-object v3, v4, v22

    aput-object v5, v4, v24

    aput-object v9, v4, v26

    aput-object v7, v4, v28

    aput-object v12, v4, v29

    aput-object v14, v4, v32

    aput-object v34, v4, v33

    aput-object v36, v4, v35

    aput-object v2, v4, v37

    aput-object v0, v4, v1

    sput-object v4, Lcom/google/android/gms/internal/cast/s8;->b:[Lcom/google/android/gms/internal/cast/s8;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILcom/google/android/gms/internal/cast/t8;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/google/android/gms/internal/cast/s8;->a:Lcom/google/android/gms/internal/cast/t8;

    return-void
.end method

.method public static values()[Lcom/google/android/gms/internal/cast/s8;
    .registers 1

    sget-object v0, Lcom/google/android/gms/internal/cast/s8;->b:[Lcom/google/android/gms/internal/cast/s8;

    invoke-virtual {v0}, [Lcom/google/android/gms/internal/cast/s8;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/gms/internal/cast/s8;

    return-object v0
.end method
