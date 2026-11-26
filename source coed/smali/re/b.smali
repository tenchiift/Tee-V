###### Class re.b (re.b)
.class public final Lre/b;
.super Lre/c;


# static fields
.field public static final d:[[J


# instance fields
.field public c:J


# direct methods
.method static constructor <clinit>()V
    .registers 14

    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v1, 0x1

    const/16 v2, 0x100

    aput v2, v0, v1

    const/4 v3, 0x0

    const/4 v4, 0x4

    aput v4, v0, v3

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[J

    sput-object v0, Lre/b;->d:[[J

    const/4 v0, 0x0

    :goto_17
    if-ge v0, v4, :cond_4e

    const/4 v5, 0x0

    :goto_1a
    if-ge v5, v2, :cond_4b

    if-nez v0, :cond_20

    int-to-long v6, v5

    goto :goto_29

    :cond_20
    sget-object v6, Lre/b;->d:[[J

    add-int/lit8 v7, v0, -0x1

    aget-object v6, v6, v7

    aget-wide v7, v6, v5

    move-wide v6, v7

    :goto_29
    const/4 v8, 0x0

    :goto_2a
    const/16 v9, 0x8

    if-ge v8, v9, :cond_42

    const-wide/16 v9, 0x1

    and-long v11, v6, v9

    cmp-long v13, v11, v9

    if-nez v13, :cond_3e

    ushr-long/2addr v6, v1

    const-wide v9, -0x3693a86a2878f0beL    # -5.0564049839430436E45

    xor-long/2addr v6, v9

    goto :goto_3f

    :cond_3e
    ushr-long/2addr v6, v1

    :goto_3f
    add-int/lit8 v8, v8, 0x1

    goto :goto_2a

    :cond_42
    sget-object v8, Lre/b;->d:[[J

    aget-object v8, v8, v0

    aput-wide v6, v8, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1a

    :cond_4b
    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    :cond_4e
    return-void
.end method


# virtual methods
.method public final a()[B
    .registers 7

    const/16 v0, 0x8

    new-array v1, v0, [B

    iget-wide v2, p0, Lre/b;->c:J

    not-long v2, v2

    long-to-int v4, v2

    int-to-byte v4, v4

    const/4 v5, 0x0

    aput-byte v4, v1, v5

    ushr-long v4, v2, v0

    long-to-int v0, v4

    int-to-byte v0, v0

    const/4 v4, 0x1

    aput-byte v0, v1, v4

    const/16 v0, 0x10

    ushr-long v4, v2, v0

    long-to-int v0, v4

    int-to-byte v0, v0

    const/4 v4, 0x2

    aput-byte v0, v1, v4

    const/16 v0, 0x18

    ushr-long v4, v2, v0

    long-to-int v0, v4

    int-to-byte v0, v0

    const/4 v4, 0x3

    aput-byte v0, v1, v4

    const/16 v0, 0x20

    ushr-long v4, v2, v0

    long-to-int v0, v4

    int-to-byte v0, v0

    const/4 v4, 0x4

    aput-byte v0, v1, v4

    const/16 v0, 0x28

    ushr-long v4, v2, v0

    long-to-int v0, v4

    int-to-byte v0, v0

    const/4 v4, 0x5

    aput-byte v0, v1, v4

    const/16 v0, 0x30

    ushr-long v4, v2, v0

    long-to-int v0, v4

    int-to-byte v0, v0

    const/4 v4, 0x6

    aput-byte v0, v1, v4

    const/16 v0, 0x38

    ushr-long/2addr v2, v0

    long-to-int v0, v2

    int-to-byte v0, v0

    const/4 v2, 0x7

    aput-byte v0, v1, v2

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lre/b;->c:J

    return-object v1
.end method

.method public final c([BII)V
    .registers 15

    add-int/2addr p3, p2

    add-int/lit8 v0, p3, -0x3

    :goto_3
    const/4 v1, 0x0

    sget-object v2, Lre/b;->d:[[J

    if-ge p2, v0, :cond_53

    iget-wide v3, p0, Lre/b;->c:J

    long-to-int v5, v3

    const/4 v6, 0x3

    aget-object v6, v2, v6

    and-int/lit16 v7, v5, 0xff

    aget-byte v8, p1, p2

    and-int/lit16 v8, v8, 0xff

    xor-int/2addr v7, v8

    aget-wide v7, v6, v7

    const/4 v6, 0x2

    aget-object v6, v2, v6

    ushr-int/lit8 v9, v5, 0x8

    and-int/lit16 v9, v9, 0xff

    add-int/lit8 v10, p2, 0x1

    aget-byte v10, p1, v10

    and-int/lit16 v10, v10, 0xff

    xor-int/2addr v9, v10

    aget-wide v9, v6, v9

    xor-long/2addr v7, v9

    const/16 v6, 0x20

    ushr-long/2addr v3, v6

    xor-long/2addr v3, v7

    const/4 v6, 0x1

    aget-object v6, v2, v6

    ushr-int/lit8 v7, v5, 0x10

    and-int/lit16 v7, v7, 0xff

    add-int/lit8 v8, p2, 0x2

    aget-byte v8, p1, v8

    and-int/lit16 v8, v8, 0xff

    xor-int/2addr v7, v8

    aget-wide v7, v6, v7

    xor-long/2addr v3, v7

    aget-object v1, v2, v1

    ushr-int/lit8 v2, v5, 0x18

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v5, p2, 0x3

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    xor-int/2addr v2, v5

    aget-wide v5, v1, v2

    xor-long v1, v3, v5

    iput-wide v1, p0, Lre/b;->c:J

    add-int/lit8 p2, p2, 0x4

    goto :goto_3

    :cond_53
    :goto_53
    if-ge p2, p3, :cond_6d

    aget-object v0, v2, v1

    add-int/lit8 v3, p2, 0x1

    aget-byte p2, p1, p2

    and-int/lit16 p2, p2, 0xff

    iget-wide v4, p0, Lre/b;->c:J

    long-to-int v6, v4

    and-int/lit16 v6, v6, 0xff

    xor-int/2addr p2, v6

    aget-wide v6, v0, p2

    const/16 p2, 0x8

    ushr-long/2addr v4, p2

    xor-long/2addr v4, v6

    iput-wide v4, p0, Lre/b;->c:J

    move p2, v3

    goto :goto_53

    :cond_6d
    return-void
.end method
