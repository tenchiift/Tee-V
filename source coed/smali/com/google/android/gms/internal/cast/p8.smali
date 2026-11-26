###### Class com.google.android.gms.internal.cast.p8 (com.google.android.gms.internal.cast.p8)
.class public final Lcom/google/android/gms/internal/cast/p8;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lsun/misc/Unsafe;

.field public static final b:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field public static final c:Lcom/google/android/gms/internal/cast/o8;

.field public static final d:Z

.field public static final e:Z

.field public static final f:J

.field public static final g:Z


# direct methods
.method static constructor <clinit>()V
    .registers 17

    const-class v1, Ljava/lang/Class;

    invoke-static {}, Lcom/google/android/gms/internal/cast/p8;->f()Lsun/misc/Unsafe;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/cast/p8;->a:Lsun/misc/Unsafe;

    invoke-static {}, Lcom/google/android/gms/internal/cast/p5;->a()Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Lcom/google/android/gms/internal/cast/p8;->b:Ljava/lang/Class;

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {v2}, Lcom/google/android/gms/internal/cast/p8;->k(Ljava/lang/Class;)Z

    move-result v3

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/p8;->k(Ljava/lang/Class;)Z

    move-result v5

    const/4 v6, 0x0

    if-nez v0, :cond_1e

    goto :goto_2d

    :cond_1e
    if-eqz v3, :cond_26

    new-instance v6, Lcom/google/android/gms/internal/cast/n8;

    invoke-direct {v6, v0}, Lcom/google/android/gms/internal/cast/o8;-><init>(Lsun/misc/Unsafe;)V

    goto :goto_2d

    :cond_26
    if-eqz v5, :cond_2d

    new-instance v6, Lcom/google/android/gms/internal/cast/m8;

    invoke-direct {v6, v0}, Lcom/google/android/gms/internal/cast/o8;-><init>(Lsun/misc/Unsafe;)V

    :cond_2d
    :goto_2d
    sput-object v6, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    const/4 v3, 0x2

    const-string v5, "platform method missing - proto runtime falling back to safer methods: "

    const-string v7, "logMissingMethod"

    const-string v8, "com.google.protobuf.UnsafeUtil"

    const-class v9, Lcom/google/android/gms/internal/cast/p8;

    const-string v10, "getLong"

    const-string v11, "objectFieldOffset"

    const-class v12, Ljava/lang/reflect/Field;

    const/4 v13, 0x1

    const-class v14, Ljava/lang/Object;

    const/4 v15, 0x0

    if-nez v6, :cond_47

    :goto_44
    const/16 v16, 0x0

    goto :goto_82

    :cond_47
    iget-object v0, v6, Lcom/google/android/gms/internal/cast/o8;->a:Lsun/misc/Unsafe;

    if-nez v0, :cond_4c

    goto :goto_44

    :cond_4c
    :try_start_4c
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    new-array v6, v13, [Ljava/lang/Class;

    aput-object v12, v6, v15

    invoke-virtual {v0, v11, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    new-array v6, v3, [Ljava/lang/Class;

    aput-object v14, v6, v15

    aput-object v2, v6, v13

    invoke-virtual {v0, v10, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    invoke-static {}, Lcom/google/android/gms/internal/cast/p8;->b()Ljava/lang/reflect/Field;

    move-result-object v0
    :try_end_64
    .catchall {:try_start_4c .. :try_end_64} :catchall_69

    if-nez v0, :cond_67

    goto :goto_44

    :cond_67
    const/4 v15, 0x1

    goto :goto_44

    :catchall_69
    move-exception v0

    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v6

    const/16 v16, 0x0

    sget-object v15, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v15, v8, v7, v0}, Ljava/util/logging/Logger;->logp(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v15, 0x0

    :goto_82
    sput-boolean v15, Lcom/google/android/gms/internal/cast/p8;->d:Z

    sget-object v0, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    if-nez v0, :cond_8b

    :goto_88
    const/4 v0, 0x0

    goto/16 :goto_10e

    :cond_8b
    iget-object v0, v0, Lcom/google/android/gms/internal/cast/o8;->a:Lsun/misc/Unsafe;

    if-nez v0, :cond_90

    goto :goto_88

    :cond_90
    :try_start_90
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    new-array v6, v13, [Ljava/lang/Class;

    aput-object v12, v6, v16

    invoke-virtual {v0, v11, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    new-array v6, v13, [Ljava/lang/Class;

    aput-object v1, v6, v16

    const-string v11, "arrayBaseOffset"

    invoke-virtual {v0, v11, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    new-array v6, v13, [Ljava/lang/Class;

    aput-object v1, v6, v16

    const-string v1, "arrayIndexScale"

    invoke-virtual {v0, v1, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    new-array v1, v3, [Ljava/lang/Class;

    aput-object v14, v1, v16

    aput-object v2, v1, v13

    const-string v6, "getInt"

    invoke-virtual {v0, v6, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    const/4 v1, 0x3

    new-array v6, v1, [Ljava/lang/Class;

    aput-object v14, v6, v16

    aput-object v2, v6, v13

    aput-object v4, v6, v3

    const-string v4, "putInt"

    invoke-virtual {v0, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    new-array v4, v3, [Ljava/lang/Class;

    aput-object v14, v4, v16

    aput-object v2, v4, v13

    invoke-virtual {v0, v10, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    new-array v4, v1, [Ljava/lang/Class;

    aput-object v14, v4, v16

    aput-object v2, v4, v13

    aput-object v2, v4, v3

    const-string v6, "putLong"

    invoke-virtual {v0, v6, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    new-array v4, v3, [Ljava/lang/Class;

    aput-object v14, v4, v16

    aput-object v2, v4, v13

    const-string v6, "getObject"

    invoke-virtual {v0, v6, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    new-array v1, v1, [Ljava/lang/Class;

    aput-object v14, v1, v16

    aput-object v2, v1, v13

    aput-object v14, v1, v3

    const-string v2, "putObject"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_f4
    .catchall {:try_start_90 .. :try_end_f4} :catchall_f6

    const/4 v0, 0x1

    goto :goto_10e

    :catchall_f6
    move-exception v0

    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v1

    sget-object v2, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v8, v7, v0}, Ljava/util/logging/Logger;->logp(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_88

    :goto_10e
    sput-boolean v0, Lcom/google/android/gms/internal/cast/p8;->e:Z

    const-class v0, [B

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/p8;->l(Ljava/lang/Class;)I

    move-result v0

    int-to-long v0, v0

    sput-wide v0, Lcom/google/android/gms/internal/cast/p8;->f:J

    const-class v0, [Z

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/p8;->l(Ljava/lang/Class;)I

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/p8;->a(Ljava/lang/Class;)V

    const-class v0, [I

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/p8;->l(Ljava/lang/Class;)I

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/p8;->a(Ljava/lang/Class;)V

    const-class v0, [J

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/p8;->l(Ljava/lang/Class;)I

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/p8;->a(Ljava/lang/Class;)V

    const-class v0, [F

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/p8;->l(Ljava/lang/Class;)I

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/p8;->a(Ljava/lang/Class;)V

    const-class v0, [D

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/p8;->l(Ljava/lang/Class;)I

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/p8;->a(Ljava/lang/Class;)V

    const-class v0, [Ljava/lang/Object;

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/p8;->l(Ljava/lang/Class;)I

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/p8;->a(Ljava/lang/Class;)V

    invoke-static {}, Lcom/google/android/gms/internal/cast/p8;->b()Ljava/lang/reflect/Field;

    move-result-object v0

    if-eqz v0, :cond_156

    sget-object v1, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    if-eqz v1, :cond_156

    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/cast/o8;->l(Ljava/lang/reflect/Field;)V

    :cond_156
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v0, v1, :cond_15f

    goto :goto_160

    :cond_15f
    const/4 v13, 0x0

    :goto_160
    sput-boolean v13, Lcom/google/android/gms/internal/cast/p8;->g:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/lang/Class;)V
    .registers 2

    sget-boolean v0, Lcom/google/android/gms/internal/cast/p8;->e:Z

    if-eqz v0, :cond_9

    sget-object v0, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v0, p0}, Lcom/google/android/gms/internal/cast/o8;->i(Ljava/lang/Class;)I

    :cond_9
    return-void
.end method

.method public static b()Ljava/lang/reflect/Field;
    .registers 4

    sget v0, Lcom/google/android/gms/internal/cast/p5;->a:I

    const-class v0, Ljava/nio/Buffer;

    const-string v1, "effectiveDirectAddress"

    const/4 v2, 0x0

    :try_start_7
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1
    :try_end_b
    .catchall {:try_start_7 .. :try_end_b} :catchall_c

    goto :goto_e

    :catchall_c
    nop

    move-object v1, v2

    :goto_e
    if-nez v1, :cond_25

    const-string v1, "address"

    :try_start_12
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0
    :try_end_16
    .catchall {:try_start_12 .. :try_end_16} :catchall_17

    goto :goto_19

    :catchall_17
    nop

    move-object v0, v2

    :goto_19
    if-eqz v0, :cond_24

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v1

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v1, v3, :cond_24

    return-object v0

    :cond_24
    return-object v2

    :cond_25
    return-object v1
.end method

.method public static c(Ljava/lang/Object;JB)V
    .registers 9

    const-wide/16 v0, -0x4

    and-long/2addr v0, p1

    sget-object v2, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v2, p0, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v3

    long-to-int p2, p1

    not-int p1, p2

    and-int/lit8 p1, p1, 0x3

    shl-int/lit8 p1, p1, 0x3

    const/16 p2, 0xff

    shl-int v4, p2, p1

    not-int v4, v4

    and-int/2addr v3, v4

    and-int/2addr p2, p3

    shl-int p1, p2, p1

    or-int/2addr p1, v3

    invoke-virtual {v2, p0, v0, v1, p1}, Lcom/google/android/gms/internal/cast/o8;->n(Ljava/lang/Object;JI)V

    return-void
.end method

.method public static d(Ljava/lang/Object;JB)V
    .registers 9

    const-wide/16 v0, -0x4

    and-long/2addr v0, p1

    sget-object v2, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v2, p0, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result v3

    long-to-int p2, p1

    and-int/lit8 p1, p2, 0x3

    shl-int/lit8 p1, p1, 0x3

    const/16 p2, 0xff

    shl-int v4, p2, p1

    not-int v4, v4

    and-int/2addr v3, v4

    and-int/2addr p2, p3

    shl-int p1, p2, p1

    or-int/2addr p1, v3

    invoke-virtual {v2, p0, v0, v1, p1}, Lcom/google/android/gms/internal/cast/o8;->n(Ljava/lang/Object;JI)V

    return-void
.end method

.method public static e(Ljava/lang/Class;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    :try_start_0
    sget-object v0, Lcom/google/android/gms/internal/cast/p8;->a:Lsun/misc/Unsafe;

    invoke-virtual {v0, p0}, Lsun/misc/Unsafe;->allocateInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0
    :try_end_6
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_6} :catch_7

    return-object p0

    :catch_7
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static f()Lsun/misc/Unsafe;
    .registers 1

    :try_start_0
    new-instance v0, Lcom/google/android/gms/internal/cast/l8;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedExceptionAction;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lsun/misc/Unsafe;
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    return-object v0

    :catchall_c
    const/4 v0, 0x0

    return-object v0
.end method

.method public static g(Ljava/lang/Object;JI)V
    .registers 5

    sget-object v0, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/google/android/gms/internal/cast/o8;->n(Ljava/lang/Object;JI)V

    return-void
.end method

.method public static h(JLjava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    sget-object v0, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/google/android/gms/internal/cast/o8;->p(JLjava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic i(Ljava/lang/Object;J)Z
    .registers 6

    const-wide/16 v0, -0x4

    and-long/2addr v0, p1

    sget-object v2, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v2, p0, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result p0

    not-long p1, p1

    const-wide/16 v0, 0x3

    and-long/2addr p1, v0

    const/4 v0, 0x3

    shl-long/2addr p1, v0

    long-to-int p2, p1

    ushr-int/2addr p0, p2

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    if-eqz p0, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic j(Ljava/lang/Object;J)Z
    .registers 6

    const-wide/16 v0, -0x4

    and-long/2addr v0, p1

    sget-object v2, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v2, p0, v0, v1}, Lcom/google/android/gms/internal/cast/o8;->j(Ljava/lang/Object;J)I

    move-result p0

    const-wide/16 v0, 0x3

    and-long/2addr p1, v0

    const/4 v0, 0x3

    shl-long/2addr p1, v0

    long-to-int p2, p1

    ushr-int/2addr p0, p2

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    if-eqz p0, :cond_17

    const/4 p0, 0x1

    return p0

    :cond_17
    const/4 p0, 0x0

    return p0
.end method

.method public static k(Ljava/lang/Class;)Z
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    const-class v0, [B

    sget v1, Lcom/google/android/gms/internal/cast/p5;->a:I

    const/4 v1, 0x0

    :try_start_5
    sget-object v2, Lcom/google/android/gms/internal/cast/p8;->b:Ljava/lang/Class;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Class;

    aput-object p0, v5, v1

    const/4 v6, 0x1

    aput-object v3, v5, v6

    const-string v7, "peekLong"

    invoke-virtual {v2, v7, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    const/4 v5, 0x3

    new-array v7, v5, [Ljava/lang/Class;

    aput-object p0, v7, v1

    sget-object v8, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v6

    aput-object v3, v7, v4

    const-string v8, "pokeLong"

    invoke-virtual {v2, v8, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    new-array v8, v5, [Ljava/lang/Class;

    aput-object p0, v8, v1

    aput-object v7, v8, v6

    aput-object v3, v8, v4

    const-string v9, "pokeInt"

    invoke-virtual {v2, v9, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    new-array v8, v4, [Ljava/lang/Class;

    aput-object p0, v8, v1

    aput-object v3, v8, v6

    const-string v3, "peekInt"

    invoke-virtual {v2, v3, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    new-array v3, v4, [Ljava/lang/Class;

    aput-object p0, v3, v1

    sget-object v8, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    aput-object v8, v3, v6

    const-string v8, "pokeByte"

    invoke-virtual {v2, v8, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    new-array v3, v6, [Ljava/lang/Class;

    aput-object p0, v3, v1

    const-string v8, "peekByte"

    invoke-virtual {v2, v8, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    const/4 v3, 0x4

    new-array v8, v3, [Ljava/lang/Class;

    aput-object p0, v8, v1

    aput-object v0, v8, v6

    aput-object v7, v8, v4

    aput-object v7, v8, v5

    const-string v9, "pokeByteArray"

    invoke-virtual {v2, v9, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    new-array v3, v3, [Ljava/lang/Class;

    aput-object p0, v3, v1

    aput-object v0, v3, v6

    aput-object v7, v3, v4

    aput-object v7, v3, v5

    const-string p0, "peekByteArray"

    invoke-virtual {v2, p0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_75
    .catchall {:try_start_5 .. :try_end_75} :catchall_76

    return v6

    :catchall_76
    return v1
.end method

.method public static l(Ljava/lang/Class;)I
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)I"
        }
    .end annotation

    sget-boolean v0, Lcom/google/android/gms/internal/cast/p8;->e:Z

    if-eqz v0, :cond_b

    sget-object v0, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v0, p0}, Lcom/google/android/gms/internal/cast/o8;->h(Ljava/lang/Class;)I

    move-result p0

    return p0

    :cond_b
    const/4 p0, -0x1

    return p0
.end method
