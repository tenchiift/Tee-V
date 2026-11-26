###### Class cd.q0 (cd.q0)
.class public Lcd/q0;
.super Ljava/lang/Object;


# static fields
.field public static b:J


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Lcd/q0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)I
    .registers 10

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, p1, v0, v1}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result v0

    const/4 v3, -0x1

    if-ne v0, v3, :cond_14

    goto :goto_38

    :cond_14
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x17

    if-lt v0, v4, :cond_1f

    invoke-static {p1}, Lh0/g;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_20

    :cond_1f
    const/4 p1, 0x0

    :goto_20
    const/4 v5, 0x0

    if-nez p1, :cond_25

    goto/16 :goto_89

    :cond_25
    if-nez v2, :cond_39

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_38

    array-length v6, v2

    if-gtz v6, :cond_35

    goto :goto_38

    :cond_35
    aget-object v2, v2, v5

    goto :goto_39

    :cond_38
    :goto_38
    return v3

    :cond_39
    :goto_39
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v3

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    if-ne v3, v1, :cond_7a

    invoke-static {v6, v2}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7a

    const/16 v3, 0x1d

    if-lt v0, v3, :cond_6d

    invoke-static {p0}, Lh0/h;->b(Landroid/content/Context;)Landroid/app/AppOpsManager;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    if-nez v0, :cond_5a

    const/4 v2, 0x1

    goto :goto_5e

    :cond_5a
    invoke-virtual {v0, p1, v3, v2}, Landroid/app/AppOpsManager;->checkOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result v2

    :goto_5e
    if-eqz v2, :cond_61

    goto :goto_87

    :cond_61
    invoke-static {p0}, Lh0/h;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    if-nez v0, :cond_68

    goto :goto_86

    :cond_68
    invoke-virtual {v0, p1, v1, p0}, Landroid/app/AppOpsManager;->checkOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result v7

    goto :goto_86

    :cond_6d
    if-lt v0, v4, :cond_86

    invoke-static {p0}, Lh0/g;->a(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/AppOpsManager;

    invoke-static {p0, p1, v2}, Lh0/g;->b(Landroid/app/AppOpsManager;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    goto :goto_86

    :cond_7a
    if-lt v0, v4, :cond_86

    invoke-static {p0}, Lh0/g;->a(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/AppOpsManager;

    invoke-static {p0, p1, v2}, Lh0/g;->b(Landroid/app/AppOpsManager;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    :cond_86
    :goto_86
    move v2, v7

    :goto_87
    if-nez v2, :cond_8a

    :goto_89
    return v5

    :cond_8a
    const/4 p0, -0x2

    return p0
.end method

.method public static b()Lld/m;
    .registers 6

    new-instance v0, Lld/m;

    const/4 v1, 0x0

    :try_start_3
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v2
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_8

    goto :goto_a

    :catchall_8
    nop

    move-object v2, v1

    :goto_a
    if-eqz v2, :cond_10

    invoke-static {v2}, Ljava/util/Collections;->list(Ljava/util/Enumeration;)Ljava/util/ArrayList;

    move-result-object v1

    :cond_10
    if-eqz v1, :cond_13

    goto :goto_15

    :cond_13
    sget-object v1, Ldc/u;->a:Ldc/u;

    :goto_15
    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_20
    :goto_20
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_43

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/net/NetworkInterface;

    invoke-static {v4}, Lsd/b;->c(Ljava/net/NetworkInterface;)Z

    move-result v5

    if-eqz v5, :cond_20

    invoke-static {v4}, Lsd/b;->a(Ljava/net/NetworkInterface;)Z

    move-result v5

    if-nez v5, :cond_3f

    invoke-static {v4}, Lsd/b;->b(Ljava/net/NetworkInterface;)Z

    move-result v4

    if-eqz v4, :cond_20

    :cond_3f
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_20

    :cond_43
    new-instance v1, Lff/e;

    const/4 v3, 0x0

    invoke-direct {v1, v3}, Lff/e;-><init>(Lkd/s;)V

    invoke-direct {v0, v2, v1}, Lld/m;-><init>(Ljava/lang/Iterable;Lff/e;)V

    return-object v0
.end method

.method public static c(I[B)I
    .registers 4

    aget-byte v0, p1, p0

    shl-int/lit8 v0, v0, 0x18

    add-int/lit8 v1, p0, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 v1, p0, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 p0, p0, 0x3

    aget-byte p0, p1, p0

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0
.end method

.method public static d(I[B)I
    .registers 4

    aget-byte v0, p1, p0

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p0, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p0, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p0, p0, 0x3

    aget-byte p0, p1, p0

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method public static e([BIIII)I
    .registers 7

    add-int/2addr p4, p1

    add-int/2addr p3, p1

    :goto_2
    if-ge p3, p4, :cond_f

    aget-byte v0, p0, p3

    sub-int v1, p3, p2

    aget-byte v1, p0, v1

    if-ne v0, v1, :cond_f

    add-int/lit8 p3, p3, 0x1

    goto :goto_2

    :cond_f
    sub-int/2addr p3, p1

    return p3
.end method

.method public static f(Ljava/util/Set;Ljava/util/Random;)Ljava/lang/Object;
    .registers 4

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/util/Random;->nextInt(I)I

    move-result p1

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_d
    if-ge v0, p1, :cond_1c

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_16

    goto :goto_1c

    :cond_16
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    :cond_1c
    :goto_1c
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static g(Landroid/media/MediaFormat;Ljava/lang/String;I)V
    .registers 4

    const/4 v0, -0x1

    if-eq p2, v0, :cond_6

    invoke-virtual {p0, p1, p2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    :cond_6
    return-void
.end method

.method public static h(Landroid/media/MediaFormat;Ljava/util/List;)V
    .registers 5

    const/4 v0, 0x0

    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1d

    const-string v1, "csd-"

    invoke-static {v0, v1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1d
    return-void
.end method

.method public static i(I[BI)V
    .registers 5

    ushr-int/lit8 v0, p2, 0x18

    int-to-byte v0, v0

    aput-byte v0, p1, p0

    add-int/lit8 v0, p0, 0x1

    ushr-int/lit8 v1, p2, 0x10

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    add-int/lit8 v0, p0, 0x2

    ushr-int/lit8 v1, p2, 0x8

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    add-int/lit8 p0, p0, 0x3

    int-to-byte p2, p2

    aput-byte p2, p1, p0

    return-void
.end method

.method public static j(I[BI)V
    .registers 5

    int-to-byte v0, p2

    aput-byte v0, p1, p0

    add-int/lit8 v0, p0, 0x1

    ushr-int/lit8 v1, p2, 0x8

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    add-int/lit8 v0, p0, 0x2

    ushr-int/lit8 v1, p2, 0x10

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    add-int/lit8 p0, p0, 0x3

    ushr-int/lit8 p2, p2, 0x18

    int-to-byte p2, p2

    aput-byte p2, p1, p0

    return-void
.end method

.method public static k(Landroidx/fragment/app/FragmentActivity;ILoh/e2;Lpc/a;)V
    .registers 10

    sget-object v0, Lag/g0;->c:Lcc/n;

    sget-wide v0, Lcd/q0;->b:J

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v2

    add-long/2addr v2, v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v0, v4

    cmp-long v4, v2, v0

    if-gez v4, :cond_6b

    sget-boolean v0, Lkg/a;->g:Z

    if-eqz v0, :cond_6b

    sget-object v0, Lkg/f3;->O:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->a()Z

    move-result v0

    if-nez v0, :cond_6b

    sget-object v0, Lkg/f3;->N:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_2f

    goto :goto_42

    :cond_2f
    const-string v2, ","

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    invoke-static {v0, v2, v1, v3}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    :goto_42
    if-eqz v1, :cond_45

    goto :goto_6b

    :cond_45
    if-eqz p2, :cond_54

    invoke-virtual {p2}, Loh/e2;->invoke()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-nez p2, :cond_54

    goto :goto_6b

    :cond_54
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    sput-wide v0, Lcd/q0;->b:J

    invoke-interface {p3}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    new-instance p3, Lsh/e3;

    invoke-direct {p3, p1, p2}, Lsh/e3;-><init>(ILjava/lang/String;)V

    invoke-virtual {p3, p0}, Lsh/e3;->m(Landroid/app/Activity;)V

    :cond_6b
    :goto_6b
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    iget v0, p0, Lcd/q0;->a:I

    packed-switch v0, :pswitch_data_e

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_a
    const-string v0, "SharingStarted.Eagerly"

    return-object v0

    nop

    :pswitch_data_e
    .packed-switch 0x0
        :pswitch_a
    .end packed-switch
.end method
