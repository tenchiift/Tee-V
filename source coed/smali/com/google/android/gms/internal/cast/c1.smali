###### Class com.google.android.gms.internal.cast.c1 (com.google.android.gms.internal.cast.c1)
.class public final Lcom/google/android/gms/internal/cast/c1;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcom/google/android/gms/internal/cast/c1;

.field public static final b:Lcom/google/android/gms/internal/cast/c1;

.field public static final c:Lcom/google/android/gms/internal/cast/c1;


# direct methods
.method static synthetic constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/google/android/gms/internal/cast/c1;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/cast/c1;->a:Lcom/google/android/gms/internal/cast/c1;

    new-instance v0, Lcom/google/android/gms/internal/cast/c1;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/cast/c1;->b:Lcom/google/android/gms/internal/cast/c1;

    new-instance v0, Lcom/google/android/gms/internal/cast/c1;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/cast/c1;->c:Lcom/google/android/gms/internal/cast/c1;

    return-void
.end method

.method public static a(I[B)Z
    .registers 11

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    if-ge v1, p0, :cond_b

    aget-byte v2, p1, v1

    if-ltz v2, :cond_b

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_b
    if-lt v1, p0, :cond_10

    :goto_d
    const/4 v3, 0x0

    goto/16 :goto_79

    :cond_10
    :goto_10
    if-lt v1, p0, :cond_13

    goto :goto_d

    :cond_13
    add-int/lit8 v2, v1, 0x1

    aget-byte v3, p1, v1

    if-gez v3, :cond_7e

    const/16 v4, -0x20

    const/16 v5, -0x41

    const/4 v6, -0x1

    if-ge v3, v4, :cond_2e

    if-ge v2, p0, :cond_79

    const/16 v4, -0x3e

    if-lt v3, v4, :cond_2c

    add-int/lit8 v1, v1, 0x2

    aget-byte v2, p1, v2

    if-le v2, v5, :cond_10

    :cond_2c
    :goto_2c
    const/4 v3, -0x1

    goto :goto_79

    :cond_2e
    const/16 v7, -0x10

    if-ge v3, v7, :cond_54

    add-int/lit8 v7, p0, -0x1

    if-lt v2, v7, :cond_3b

    invoke-static {v2, p1, p0}, Lcom/google/android/gms/internal/cast/r8;->a(I[BI)I

    move-result v3

    goto :goto_79

    :cond_3b
    add-int/lit8 v7, v1, 0x2

    aget-byte v2, p1, v2

    if-gt v2, v5, :cond_2c

    const/16 v8, -0x60

    if-ne v3, v4, :cond_47

    if-lt v2, v8, :cond_2c

    :cond_47
    const/16 v4, -0x13

    if-ne v3, v4, :cond_4d

    if-ge v2, v8, :cond_2c

    :cond_4d
    add-int/lit8 v1, v1, 0x3

    aget-byte v2, p1, v7

    if-le v2, v5, :cond_10

    goto :goto_2c

    :cond_54
    add-int/lit8 v4, p0, -0x2

    if-lt v2, v4, :cond_5d

    invoke-static {v2, p1, p0}, Lcom/google/android/gms/internal/cast/r8;->a(I[BI)I

    move-result v3

    goto :goto_79

    :cond_5d
    add-int/lit8 v4, v1, 0x2

    aget-byte v2, p1, v2

    if-gt v2, v5, :cond_2c

    shl-int/lit8 v3, v3, 0x1c

    add-int/lit8 v2, v2, 0x70

    add-int/2addr v2, v3

    shr-int/lit8 v2, v2, 0x1e

    if-nez v2, :cond_2c

    add-int/lit8 v2, v1, 0x3

    aget-byte v3, p1, v4

    if-gt v3, v5, :cond_2c

    add-int/lit8 v1, v1, 0x4

    aget-byte v2, p1, v2

    if-le v2, v5, :cond_10

    goto :goto_2c

    :cond_79
    :goto_79
    if-nez v3, :cond_7d

    const/4 p0, 0x1

    return p0

    :cond_7d
    return v0

    :cond_7e
    move v1, v2

    goto :goto_10
.end method
