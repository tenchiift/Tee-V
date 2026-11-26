###### Class com.google.android.gms.internal.cast.t8 (com.google.android.gms.internal.cast.t8)
.class public final enum Lcom/google/android/gms/internal/cast/t8;
.super Ljava/lang/Enum;


# static fields
.field public static final enum b:Lcom/google/android/gms/internal/cast/t8;

.field public static final enum c:Lcom/google/android/gms/internal/cast/t8;

.field public static final enum d:Lcom/google/android/gms/internal/cast/t8;

.field public static final enum e:Lcom/google/android/gms/internal/cast/t8;

.field public static final enum f:Lcom/google/android/gms/internal/cast/t8;

.field public static final enum g:Lcom/google/android/gms/internal/cast/t8;

.field public static final enum h:Lcom/google/android/gms/internal/cast/t8;

.field public static final enum i:Lcom/google/android/gms/internal/cast/t8;

.field public static final enum j:Lcom/google/android/gms/internal/cast/t8;

.field public static final synthetic k:[Lcom/google/android/gms/internal/cast/t8;


# instance fields
.field public final a:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 20

    new-instance v0, Lcom/google/android/gms/internal/cast/t8;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "INT"

    invoke-direct {v0, v3, v1, v2}, Lcom/google/android/gms/internal/cast/t8;-><init>(Ljava/lang/String;ILjava/io/Serializable;)V

    sput-object v0, Lcom/google/android/gms/internal/cast/t8;->b:Lcom/google/android/gms/internal/cast/t8;

    new-instance v2, Lcom/google/android/gms/internal/cast/t8;

    const-wide/16 v3, 0x0

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const-string v4, "LONG"

    const/4 v5, 0x1

    invoke-direct {v2, v4, v5, v3}, Lcom/google/android/gms/internal/cast/t8;-><init>(Ljava/lang/String;ILjava/io/Serializable;)V

    sput-object v2, Lcom/google/android/gms/internal/cast/t8;->c:Lcom/google/android/gms/internal/cast/t8;

    new-instance v3, Lcom/google/android/gms/internal/cast/t8;

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    const-string v6, "FLOAT"

    const/4 v7, 0x2

    invoke-direct {v3, v6, v7, v4}, Lcom/google/android/gms/internal/cast/t8;-><init>(Ljava/lang/String;ILjava/io/Serializable;)V

    sput-object v3, Lcom/google/android/gms/internal/cast/t8;->d:Lcom/google/android/gms/internal/cast/t8;

    new-instance v4, Lcom/google/android/gms/internal/cast/t8;

    const-wide/16 v8, 0x0

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    const-string v8, "DOUBLE"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lcom/google/android/gms/internal/cast/t8;-><init>(Ljava/lang/String;ILjava/io/Serializable;)V

    sput-object v4, Lcom/google/android/gms/internal/cast/t8;->e:Lcom/google/android/gms/internal/cast/t8;

    new-instance v6, Lcom/google/android/gms/internal/cast/t8;

    sget-object v8, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v10, "BOOLEAN"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Lcom/google/android/gms/internal/cast/t8;-><init>(Ljava/lang/String;ILjava/io/Serializable;)V

    sput-object v6, Lcom/google/android/gms/internal/cast/t8;->f:Lcom/google/android/gms/internal/cast/t8;

    new-instance v8, Lcom/google/android/gms/internal/cast/t8;

    const-string v10, ""

    const-string v12, "STRING"

    const/4 v13, 0x5

    invoke-direct {v8, v12, v13, v10}, Lcom/google/android/gms/internal/cast/t8;-><init>(Ljava/lang/String;ILjava/io/Serializable;)V

    sput-object v8, Lcom/google/android/gms/internal/cast/t8;->g:Lcom/google/android/gms/internal/cast/t8;

    new-instance v10, Lcom/google/android/gms/internal/cast/t8;

    sget-object v12, Lcom/google/android/gms/internal/cast/u5;->b:Lcom/google/android/gms/internal/cast/t5;

    const-string v14, "BYTE_STRING"

    const/4 v15, 0x6

    invoke-direct {v10, v14, v15, v12}, Lcom/google/android/gms/internal/cast/t8;-><init>(Ljava/lang/String;ILjava/io/Serializable;)V

    sput-object v10, Lcom/google/android/gms/internal/cast/t8;->h:Lcom/google/android/gms/internal/cast/t8;

    new-instance v12, Lcom/google/android/gms/internal/cast/t8;

    const-string v14, "ENUM"

    const/16 v16, 0x0

    const/4 v1, 0x7

    const/16 v17, 0x1

    const/4 v5, 0x0

    invoke-direct {v12, v14, v1, v5}, Lcom/google/android/gms/internal/cast/t8;-><init>(Ljava/lang/String;ILjava/io/Serializable;)V

    sput-object v12, Lcom/google/android/gms/internal/cast/t8;->i:Lcom/google/android/gms/internal/cast/t8;

    new-instance v14, Lcom/google/android/gms/internal/cast/t8;

    const/16 v18, 0x7

    const-string v1, "MESSAGE"

    const/16 v19, 0x2

    const/16 v7, 0x8

    invoke-direct {v14, v1, v7, v5}, Lcom/google/android/gms/internal/cast/t8;-><init>(Ljava/lang/String;ILjava/io/Serializable;)V

    sput-object v14, Lcom/google/android/gms/internal/cast/t8;->j:Lcom/google/android/gms/internal/cast/t8;

    const/16 v1, 0x9

    new-array v1, v1, [Lcom/google/android/gms/internal/cast/t8;

    aput-object v0, v1, v16

    aput-object v2, v1, v17

    aput-object v3, v1, v19

    aput-object v4, v1, v9

    aput-object v6, v1, v11

    aput-object v8, v1, v13

    aput-object v10, v1, v15

    aput-object v12, v1, v18

    aput-object v14, v1, v7

    sput-object v1, Lcom/google/android/gms/internal/cast/t8;->k:[Lcom/google/android/gms/internal/cast/t8;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/io/Serializable;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/google/android/gms/internal/cast/t8;->a:Ljava/lang/Object;

    return-void
.end method

.method public static values()[Lcom/google/android/gms/internal/cast/t8;
    .registers 1

    sget-object v0, Lcom/google/android/gms/internal/cast/t8;->k:[Lcom/google/android/gms/internal/cast/t8;

    invoke-virtual {v0}, [Lcom/google/android/gms/internal/cast/t8;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/gms/internal/cast/t8;

    return-object v0
.end method
