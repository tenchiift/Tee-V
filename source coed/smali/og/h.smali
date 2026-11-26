###### Class og.h (og.h)
.class public final Log/h;
.super Ljava/lang/Object;


# static fields
.field public static d:Lah/n1;

.field public static final e:Lkg/w1;

.field public static f:Ljg/b;

.field public static g:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lag/a0;",
            ">;"
        }
    .end annotation
.end field

.field public static h:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lag/a0;",
            ">;"
        }
    .end annotation
.end field

.field public static i:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static j:Lah/r4;

.field public static final k:Lcg/z;

.field public static final l:Lcg/z;


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:I

.field public final c:Z


# direct methods
.method static constructor <clinit>()V
    .registers 13

    new-instance v0, Lkg/w1;

    const/16 v1, 0x1b

    invoke-direct {v0, v1}, Lkg/w1;-><init>(I)V

    sput-object v0, Log/h;->e:Lkg/w1;

    new-instance v0, Lah/l;

    const/16 v1, 0xb

    invoke-direct {v0, v1}, Lah/l;-><init>(I)V

    sput-object v0, Log/h;->g:Lpc/a;

    new-instance v0, Lah/m0;

    const/16 v1, 0xf

    invoke-direct {v0, v1}, Lah/m0;-><init>(I)V

    sput-object v0, Log/h;->h:Lpc/a;

    const-wide v0, 0x609d00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Log/h;->i:Ljava/util/List;

    new-instance v3, Lcg/z;

    const-wide v0, 0x60a400000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v10, 0x0

    const/16 v11, 0xdf6

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v3 .. v11}, Lcg/z;-><init>(Ljava/lang/String;ZLpc/a;ZLpc/a;ZLpc/a;I)V

    sput-object v3, Log/h;->k:Lcg/z;

    new-instance v4, Lcg/z;

    const-wide v0, 0x60b200000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v7, Lah/q0;

    const/16 v0, 0xd

    invoke-direct {v7, v0}, Lah/q0;-><init>(I)V

    const/4 v11, 0x0

    const/16 v12, 0xdf2

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v4 .. v12}, Lcg/z;-><init>(Ljava/lang/String;ZLpc/a;ZLpc/a;ZLpc/a;I)V

    sput-object v4, Log/h;->l:Lcg/z;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;I)V
    .registers 7

    and-int/lit8 p2, p2, 0x4

    const/4 v0, 0x1

    if-eqz p2, :cond_7

    const/4 p2, 0x0

    goto :goto_8

    :cond_7
    const/4 p2, 0x1

    :goto_8
    const-wide v1, 0x5f9d00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/h;->a:Landroid/app/Activity;

    iput v0, p0, Log/h;->b:I

    iput-boolean p2, p0, Log/h;->c:Z

    sget-object p1, Log/h;->d:Lah/n1;

    if-eqz p1, :cond_26

    sget-object p1, Log/h;->f:Ljg/b;

    if-eqz p1, :cond_26

    invoke-virtual {p0}, Log/h;->d()V

    :cond_26
    return-void
.end method

.method public static a(Log/h;Landroid/content/Context;Ljava/io/File;)Z
    .registers 13

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    :try_start_9
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x40

    const/high16 v3, 0x8000000

    const/16 v4, 0x1c

    if-lt v1, v4, :cond_18

    invoke-virtual {p0, p1, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    goto :goto_1c

    :cond_18
    invoke-virtual {p0, p1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_1c} :catch_136

    :goto_1c
    sget-object v5, Ldc/u;->a:Ldc/u;

    const/4 v6, 0x0

    if-lt v1, v4, :cond_45

    if-eqz p1, :cond_43

    :try_start_23
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    if-eqz p1, :cond_43

    invoke-virtual {p1}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object p1

    if-eqz p1, :cond_43

    new-instance v1, Ljava/util/ArrayList;

    array-length v7, p1

    invoke-direct {v1, v7}, Ljava/util/ArrayList;-><init>(I)V

    array-length v7, p1

    const/4 v8, 0x0

    :goto_35
    if-ge v8, v7, :cond_61

    aget-object v9, p1, v8

    invoke-virtual {v9}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_35

    :cond_43
    move-object v1, v5

    goto :goto_61

    :cond_45
    if-eqz p1, :cond_43

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    if-eqz p1, :cond_43

    new-instance v1, Ljava/util/ArrayList;

    array-length v7, p1

    invoke-direct {v1, v7}, Ljava/util/ArrayList;-><init>(I)V

    array-length v7, p1

    const/4 v8, 0x0

    :goto_53
    if-ge v8, v7, :cond_61

    aget-object v9, p1, v8

    invoke-virtual {v9}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_5e} :catch_136

    add-int/lit8 v8, v8, 0x1

    goto :goto_53

    :cond_61
    :goto_61
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_69

    goto/16 :goto_136

    :cond_69
    :try_start_69
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v4, :cond_76

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, v3}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    goto :goto_7e

    :cond_76
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3, v2}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    :goto_7e
    if-eqz p0, :cond_8a

    iget-object v2, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v2, :cond_8a

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    :cond_8a
    if-eqz p0, :cond_96

    iget-object v2, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v2, :cond_96

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v2, Landroid/content/pm/ApplicationInfo;->publicSourceDir:Ljava/lang/String;

    :cond_96
    if-lt p1, v4, :cond_b9

    if-eqz p0, :cond_d4

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    if-eqz p0, :cond_d4

    invoke-virtual {p0}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object p0

    if-eqz p0, :cond_d4

    new-instance v5, Ljava/util/ArrayList;

    array-length p1, p0

    invoke-direct {v5, p1}, Ljava/util/ArrayList;-><init>(I)V

    array-length p1, p0

    :goto_ab
    if-ge v6, p1, :cond_d4

    aget-object p2, p0, v6

    invoke-virtual {p2}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object p2

    invoke-virtual {v5, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_ab

    :cond_b9
    if-eqz p0, :cond_d4

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    if-eqz p0, :cond_d4

    new-instance v5, Ljava/util/ArrayList;

    array-length p1, p0

    invoke-direct {v5, p1}, Ljava/util/ArrayList;-><init>(I)V

    array-length p1, p0

    :goto_c6
    if-ge v6, p1, :cond_d4

    aget-object p2, p0, v6

    invoke-virtual {p2}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object p2

    invoke-virtual {v5, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_d1
    .catch Ljava/lang/Exception; {:try_start_69 .. :try_end_d1} :catch_136

    add-int/lit8 v6, v6, 0x1

    goto :goto_c6

    :cond_d4
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_db

    goto :goto_136

    :cond_db
    check-cast v1, Ljava/lang/Iterable;

    new-instance p0, Ljava/util/ArrayList;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_ea
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_fe

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [B

    invoke-static {p2}, Log/h;->b([B)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_ea

    :cond_fe
    invoke-static {p0}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p0

    check-cast v5, Ljava/lang/Iterable;

    new-instance p1, Ljava/util/ArrayList;

    invoke-static {v5}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_111
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_125

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-static {v1}, Log/h;->b([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_111

    :cond_125
    invoke-static {p1}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    invoke-static {p0}, Ldc/s;->z0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/Collection;->retainAll(Ljava/util/Collection;)Z

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    xor-int/2addr p0, v0

    return p0

    :catch_136
    :goto_136
    return v0
.end method

.method public static final b([B)Ljava/lang/String;
    .registers 4

    const-wide v0, 0x606c00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    const-wide v0, 0x607400000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x608000000000L    # 5.2421784020006E-310

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lkg/m2;

    const/16 v2, 0x17

    invoke-direct {v1, v2}, Lkg/m2;-><init>(I)V

    invoke-static {p0, v0, v1}, Ldc/k;->z([BLjava/lang/String;Lpc/l;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static c([B)Ljava/lang/Integer;
    .registers 12

    new-instance v0, Log/h$a;

    invoke-direct {v0, p0}, Log/h$a;-><init>([B)V

    :cond_5
    :goto_5
    iget-object p0, v0, Log/h$a;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/Buffer;->remaining()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_113

    invoke-virtual {p0}, Ljava/nio/Buffer;->position()I

    move-result v1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    packed-switch v3, :pswitch_data_116

    add-int/2addr v1, v4

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_5

    :pswitch_22
    add-int/lit8 v3, v1, 0x24

    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    iget-object v4, v0, Log/h$a;->b:Ljava/lang/Object;

    invoke-static {v3, v4}, Ldc/s;->e0(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iput-object v3, v0, Log/h$a;->c:Ljava/lang/String;

    add-int/lit8 v3, v1, 0x34

    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v3

    iput v3, v0, Log/h$a;->d:I

    add-int/lit8 v1, v1, 0x38

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget v1, v0, Log/h$a;->d:I

    const/4 v3, 0x0

    invoke-static {v3, v1}, Luc/j;->w(II)Luc/f;

    move-result-object v1

    new-instance v5, Ljava/util/ArrayList;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v1}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_59
    move-object v6, v1

    check-cast v6, Luc/e;

    iget-boolean v6, v6, Luc/e;->c:Z

    if-eqz v6, :cond_96

    move-object v6, v1

    check-cast v6, Luc/e;

    invoke-virtual {v6}, Luc/e;->nextInt()I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v6

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v7

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v8

    shr-int/lit8 v9, v8, 0x18

    and-int/lit16 v9, v9, 0xff

    const v10, 0xffffff

    and-int/2addr v8, v10

    invoke-static {v6, v4}, Ldc/s;->e0(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-ltz v7, :cond_8c

    invoke-static {v7, v4}, Ldc/s;->e0(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    goto :goto_8d

    :cond_8c
    move-object v7, v2

    :goto_8d
    new-instance v10, Log/h$a$a;

    invoke-direct {v10, v6, v7, v9, v8}, Log/h$a$a;-><init>(Ljava/lang/String;Ljava/lang/String;II)V

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_59

    :cond_96
    iput-object v5, v0, Log/h$a;->e:Ljava/lang/Object;

    sget-object p0, Log/h$a$b;->a:[Log/h$a$b;

    iget-object p0, v0, Log/h$a;->c:Ljava/lang/String;

    const-wide v4, 0x5fd500000000L

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    iget p0, v0, Log/h$a;->d:I

    :goto_af
    if-ge v3, p0, :cond_5

    iget-object v4, v0, Log/h$a;->e:Ljava/lang/Object;

    invoke-static {v3, v4}, Ldc/s;->e0(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Log/h$a$a;

    if-eqz v4, :cond_be

    iget-object v4, v4, Log/h$a$a;->a:Ljava/lang/String;

    goto :goto_bf

    :cond_be
    move-object v4, v2

    :goto_bf
    const-wide v5, 0x5fde00000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_10d

    iget-object p0, v0, Log/h$a;->e:Ljava/lang/Object;

    invoke-static {v3, p0}, Ldc/s;->e0(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Log/h$a$a;

    const/16 v1, 0xa

    if-eqz p0, :cond_e3

    iget v4, p0, Log/h$a$a;->c:I

    const/4 v5, 0x3

    if-eq v4, v5, :cond_ec

    const/16 v5, 0x10

    if-eq v4, v5, :cond_e5

    :cond_e3
    move-object p0, v2

    goto :goto_f4

    :cond_e5
    iget p0, p0, Log/h$a$a;->d:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_f4

    :cond_ec
    iget-object p0, p0, Log/h$a$a;->b:Ljava/lang/String;

    if-eqz p0, :cond_e3

    invoke-static {v1, p0}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    :goto_f4
    if-eqz p0, :cond_f7

    return-object p0

    :cond_f7
    iget-object p0, v0, Log/h$a;->e:Ljava/lang/Object;

    invoke-static {v3, p0}, Ldc/s;->e0(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Log/h$a$a;

    if-eqz p0, :cond_104

    iget-object p0, p0, Log/h$a$a;->b:Ljava/lang/String;

    goto :goto_105

    :cond_104
    move-object p0, v2

    :goto_105
    if-eqz p0, :cond_10c

    invoke-static {v1, p0}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_10c
    return-object v2

    :cond_10d
    add-int/lit8 v3, v3, 0x1

    goto :goto_af

    :pswitch_110
    sget-object p0, Log/h$a$b;->a:[Log/h$a$b;

    return-object v2

    :cond_113
    sget-object p0, Log/h$a$b;->a:[Log/h$a$b;

    return-object v2

    :pswitch_data_116
    .packed-switch 0x100101
        :pswitch_110
        :pswitch_22
    .end packed-switch
.end method


# virtual methods
.method public final d()V
    .registers 15

    iget-object v0, p0, Log/h;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_a

    goto/16 :goto_125

    :cond_a
    sget v0, Ljg/a;->b:I

    const/16 v1, 0x8

    and-int/2addr v0, v1

    const-wide/16 v3, 0x3e8

    if-ne v0, v1, :cond_126

    sget-object v0, Lkg/f3;->b:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v1

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    const-wide v6, 0x5fa600000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    goto/16 :goto_125

    :cond_2c
    iget-boolean v1, p0, Log/h;->c:Z

    const/16 v6, 0x3e8

    if-nez v1, :cond_80

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v0

    const-wide v7, 0x5faa00000000L

    invoke-static {v7, v8, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    goto :goto_80

    :cond_46
    sget-object v0, Lag/g0;->c:Lcc/n;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Log/h;->g:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lag/a0;

    iget-wide v0, v0, Lag/a0;->a:J

    const-wide v7, 0x19d4099f116L

    add-long/2addr v7, v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v9, Lag/g0;->a:J

    add-long/2addr v0, v9

    cmp-long v5, v7, v0

    if-gez v5, :cond_125

    sget-object v0, Log/h;->k:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->d()I

    move-result v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v9, Lag/g0;->a:J

    add-long/2addr v7, v9

    int-to-long v9, v6

    div-long/2addr v7, v9

    long-to-int v1, v7

    if-le v0, v1, :cond_80

    goto/16 :goto_125

    :cond_80
    :goto_80
    sget-object v0, Log/h;->d:Lah/n1;

    if-eqz v0, :cond_125

    invoke-virtual {v0}, Lah/n1;->invoke()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/lang/String;

    if-nez v7, :cond_8f

    goto/16 :goto_125

    :cond_8f
    iget-object v0, p0, Log/h;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    :try_start_95
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x0

    invoke-virtual {v0, v5, v8}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x1c

    if-lt v5, v8, :cond_bb

    iget-object v5, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v8

    long-to-int v0, v8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v8, Lcc/j;

    invoke-direct {v8, v5, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_cd

    :catch_b9
    move-exception v0

    goto :goto_c9

    :cond_bb
    iget-object v5, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    iget v0, v0, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v8, Lcc/j;

    invoke-direct {v8, v5, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_c8
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_95 .. :try_end_c8} :catch_b9

    goto :goto_cd

    :goto_c9
    const/4 v8, 0x0

    invoke-static {v0, v8}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_cd
    if-nez v8, :cond_d0

    goto :goto_125

    :cond_d0
    iget-object v0, v8, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v5, v8, Lcc/j;->b:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    iget v8, p0, Log/h;->b:I

    if-eqz v8, :cond_ea

    const/4 v9, 0x1

    if-eq v8, v9, :cond_e4

    goto :goto_125

    :cond_e4
    new-instance v8, Log/h$c;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    goto :goto_ef

    :cond_ea
    new-instance v8, Log/h$b;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    :goto_ef
    invoke-interface {v8}, Log/h$d;->a()Z

    move-result v9

    if-nez v9, :cond_f6

    goto :goto_125

    :cond_f6
    sget-object v9, Log/h;->k:Lcg/z;

    sget-object v10, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    sget-wide v12, Lag/g0;->a:J

    add-long/2addr v10, v12

    int-to-long v12, v6

    div-long/2addr v10, v12

    long-to-int v6, v10

    sget-object v10, Log/h;->h:Lpc/a;

    invoke-interface {v10}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lag/a0;

    iget-wide v10, v10, Lag/a0;->a:J

    div-long/2addr v10, v3

    long-to-int v3, v10

    add-int/2addr v6, v3

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v9, v3}, Lcg/z;->e(Ljava/lang/Object;)V

    move-object v3, v0

    new-instance v0, Log/f;

    move-object v2, p0

    move-object v4, v1

    move v1, v5

    move-object v5, v8

    invoke-direct/range {v0 .. v5}, Log/f;-><init>(ILog/h;Ljava/lang/String;Landroid/content/Context;Log/h$d;)V

    invoke-static {v7, v0}, Lbg/f;->d(Ljava/lang/String;Lpc/l;)V

    :cond_125
    :goto_125
    return-void

    :cond_126
    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, 0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    long-to-double v3, v3

    mul-double v0, v0, v3

    double-to-long v0, v0

    new-instance v3, Log/h$f;

    invoke-direct {v3, p0}, Log/h$f;-><init>(Log/h;)V

    const-wide/16 v4, 0x0

    cmp-long v6, v0, v4

    if-gtz v6, :cond_14c

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_14c
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

###### Class og.h.a (og.h$a)
.class public final Log/h$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Log/h$a$a;,
        Log/h$a$b;
    }
.end annotation


# instance fields
.field public final a:Ljava/nio/ByteBuffer;

.field public final b:Ljava/lang/Object;

.field public c:Ljava/lang/String;

.field public d:I

.field public e:Ljava/lang/Object;


# direct methods
.method public constructor <init>([B)V
    .registers 13

    const-wide v0, 0x217c00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Log/h$a;->a:Ljava/nio/ByteBuffer;

    sget-object v0, Ldc/u;->a:Ldc/u;

    iput-object v0, p0, Log/h$a;->b:Ljava/lang/Object;

    sget-object v1, Log/h$a$b;->a:[Log/h$a$b;

    iput-object v0, p0, Log/h$a;->e:Ljava/lang/Object;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result v1

    add-int/lit8 v1, v1, 0x4

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    new-array v2, v0, [I

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_3e
    if-ge v4, v0, :cond_49

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v5

    aput v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_3e

    :cond_49
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v5, 0x0

    :goto_4f
    if-ge v5, v0, :cond_7c

    aget v6, v2, v5

    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result v7

    add-int/2addr v6, v1

    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v6

    new-array v8, v6, [C

    const/4 v9, 0x0

    :goto_62
    if-ge v9, v6, :cond_6e

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v10

    int-to-char v10, v10

    aput-char v10, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_62

    :cond_6e
    invoke-virtual {p1, v7}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v8}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_4f

    :cond_7c
    iput-object v4, p0, Log/h$a;->b:Ljava/lang/Object;

    return-void
.end method

###### Class og.h.a.C0295a (og.h$a$a)
.class public final Log/h$a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:I

.field public final d:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;II)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/h$a$a;->a:Ljava/lang/String;

    iput-object p2, p0, Log/h$a$a;->b:Ljava/lang/String;

    iput p3, p0, Log/h$a$a;->c:I

    iput p4, p0, Log/h$a$a;->d:I

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Log/h$a$a;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Log/h$a$a;

    iget-object v1, p0, Log/h$a$a;->a:Ljava/lang/String;

    iget-object v3, p1, Log/h$a$a;->a:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Log/h$a$a;->b:Ljava/lang/String;

    iget-object v3, p1, Log/h$a$a;->b:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget v1, p0, Log/h$a$a;->c:I

    iget v3, p1, Log/h$a$a;->c:I

    if-eq v1, v3, :cond_29

    return v2

    :cond_29
    iget v1, p0, Log/h$a$a;->d:I

    iget p1, p1, Log/h$a$a;->d:I

    if-eq v1, p1, :cond_30

    return v2

    :cond_30
    return v0
.end method

.method public final hashCode()I
    .registers 4

    const/4 v0, 0x0

    iget-object v1, p0, Log/h$a$a;->a:Ljava/lang/String;

    if-nez v1, :cond_7

    const/4 v1, 0x0

    goto :goto_b

    :cond_7
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_b
    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Log/h$a$a;->b:Ljava/lang/String;

    if-nez v2, :cond_12

    goto :goto_16

    :cond_12
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_16
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget v0, p0, Log/h$a$a;->c:I

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget v0, p0, Log/h$a$a;->d:I

    add-int/2addr v1, v0

    return v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    const-string v0, ", value="

    const-string v1, ", type="

    const-string v2, "Attribute(name="

    iget-object v3, p0, Log/h$a$a;->a:Ljava/lang/String;

    iget-object v4, p0, Log/h$a$a;->b:Ljava/lang/String;

    invoke-static {v2, v3, v0, v4, v1}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Log/h$a$a;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", data="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Log/h$a$a;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class og.h.a.b (og.h$a$b)
.class public final enum Log/h$a$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Log/h$a$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final synthetic a:[Log/h$a$b;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    new-instance v0, Log/h$a$b;

    const-wide v1, 0x216000000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Log/h$a$b;

    const-wide v4, 0x216500000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v4, Log/h$a$b;

    const-wide v6, 0x216f00000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x2

    invoke-direct {v4, v3, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    const/4 v3, 0x3

    new-array v3, v3, [Log/h$a$b;

    aput-object v0, v3, v2

    aput-object v1, v3, v5

    aput-object v4, v3, v6

    sput-object v3, Log/h$a$b;->a:[Log/h$a$b;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Log/h$a$b;
    .registers 2

    const-class v0, Log/h$a$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Log/h$a$b;

    return-object p0
.end method

.method public static values()[Log/h$a$b;
    .registers 1

    sget-object v0, Log/h$a$b;->a:[Log/h$a$b;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Log/h$a$b;

    return-object v0
.end method

###### Class og.h.b (og.h$b)
.class public final Log/h$b;
.super Ljava/lang/Object;

# interfaces
.implements Log/h$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# virtual methods
.method public final a()Z
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const/4 v2, 0x1

    if-lt v0, v1, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    xor-int/2addr v0, v2

    return v0
.end method

.method public final b(Landroid/app/Activity;Ljava/io/File;)Z
    .registers 13

    const-wide v0, 0x20f000000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x20f400000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->getPackageInstaller()Landroid/content/pm/PackageInstaller;

    move-result-object v0

    const-wide v3, 0x20f900000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v1, Landroid/content/pm/PackageInstaller$SessionParams;

    const/4 v3, 0x1

    invoke-direct {v1, v3}, Landroid/content/pm/PackageInstaller$SessionParams;-><init>(I)V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/content/pm/PackageInstaller$SessionParams;->setAppPackageName(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageInstaller;->createSession(Landroid/content/pm/PackageInstaller$SessionParams;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageInstaller;->openSession(I)Landroid/content/pm/PackageInstaller$Session;

    move-result-object v4

    const-wide v5, 0x211200000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v5, 0x212300000000L    # 1.80008902947584E-310

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide/16 v6, 0x0

    const-wide/16 v8, -0x1

    invoke-virtual/range {v4 .. v9}, Landroid/content/pm/PackageInstaller$Session;->openWrite(Ljava/lang/String;JJ)Ljava/io/OutputStream;

    move-result-object v0

    const-wide v5, 0x212700000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_5d
    invoke-static {v5, v0}, Landroidx/lifecycle/s;->g(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_60
    .catchall {:try_start_5d .. :try_end_60} :catchall_8d

    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V

    invoke-virtual {v4, v0}, Landroid/content/pm/PackageInstaller$Session;->fsync(Ljava/io/OutputStream;)V

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1f

    if-lt p2, v0, :cond_72

    const/high16 p2, 0x4000000

    goto :goto_73

    :cond_72
    const/4 p2, 0x0

    :goto_73
    new-instance v0, Landroid/content/Intent;

    const-wide v5, 0x213600000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p1, v1, v0, p2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/content/pm/PackageInstaller$Session;->commit(Landroid/content/IntentSender;)V

    return v3

    :catchall_8d
    move-exception v0

    move-object p1, v0

    :try_start_8f
    throw p1
    :try_end_90
    .catchall {:try_start_8f .. :try_end_90} :catchall_90

    :catchall_90
    move-exception v0

    move-object p2, v0

    invoke-static {v5, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2
.end method

###### Class og.h.c (og.h$c)
.class public final Log/h$c;
.super Ljava/lang/Object;

# interfaces
.implements Log/h$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# virtual methods
.method public final a()Z
    .registers 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public final b(Landroid/app/Activity;Ljava/io/File;)Z
    .registers 8

    const-wide v0, 0x209900000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x209d00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_5f

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".provider"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroidx/core/content/FileProvider;->c(Landroid/content/Context;Ljava/lang/String;)Landroidx/core/content/FileProvider$a;

    move-result-object v0

    invoke-interface {v0, p2}, Landroidx/core/content/FileProvider$a;->a(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p2

    new-instance v0, Landroid/content/Intent;

    const-wide v3, 0x20a200000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v3, 0x20c800000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p2, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p2, 0x1

    invoke-virtual {v0, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return p2

    :cond_5f
    const/4 p1, 0x0

    return p1
.end method

###### Class og.h.d (og.h$d)
.class public interface abstract Log/h$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "d"
.end annotation


# virtual methods
.method public abstract a()Z
.end method

.method public abstract b(Landroid/app/Activity;Ljava/io/File;)Z
.end method

###### Class og.h.e (og.h$e)
.class public final Log/h$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:I

.field public final c:I

.field public final d:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;IIZ)V
    .registers 8

    const-wide v0, 0x23b900000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/h$e;->a:Ljava/lang/String;

    iput p2, p0, Log/h$e;->b:I

    iput p3, p0, Log/h$e;->c:I

    iput-boolean p4, p0, Log/h$e;->d:Z

    return-void
.end method

###### Class og.h.f (og.h$f)
.class public final Log/h$f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Log/h;


# direct methods
.method public constructor <init>(Log/h;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/h$f;->a:Log/h;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Log/h$f;->a:Log/h;

    invoke-virtual {v0}, Log/h;->d()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class og.h.g (og.h$g)
.class public final Log/h$g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Log/h$d;

.field public final synthetic c:Log/h;

.field public final synthetic d:Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Log/h$d;Log/h;Ljava/io/File;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/h$g;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Log/h$g;->b:Log/h$d;

    iput-object p3, p0, Log/h$g;->c:Log/h;

    iput-object p4, p0, Log/h$g;->d:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Log/h$g;->a:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_16

    :catch_13
    move-exception v0

    goto :goto_22

    :cond_15
    return-void

    :cond_16
    :goto_16
    iget-object v0, p0, Log/h$g;->b:Log/h$d;

    iget-object v1, p0, Log/h$g;->c:Log/h;

    iget-object v1, v1, Log/h;->a:Landroid/app/Activity;

    iget-object v2, p0, Log/h$g;->d:Ljava/io/File;

    invoke-interface {v0, v1, v2}, Log/h$d;->b(Landroid/app/Activity;Ljava/io/File;)Z
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_21} :catch_13

    return-void

    :goto_22
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class og.f (og.f)
.class public final synthetic Log/f;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Log/h;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Landroid/content/Context;

.field public final synthetic e:Log/h$d;


# direct methods
.method public synthetic constructor <init>(ILog/h;Ljava/lang/String;Landroid/content/Context;Log/h$d;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Log/f;->a:I

    iput-object p2, p0, Log/f;->b:Log/h;

    iput-object p3, p0, Log/f;->c:Ljava/lang/String;

    iput-object p4, p0, Log/f;->d:Landroid/content/Context;

    iput-object p5, p0, Log/f;->e:Log/h$d;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    check-cast p1, Lokhttp3/Response;

    const-wide v0, 0x602b00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Lokhttp3/Response;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_c5

    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    if-eqz p1, :cond_c2

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_c2

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_26

    goto/16 :goto_c2

    :cond_26
    sget-object v0, Log/h;->e:Lkg/w1;

    invoke-virtual {v0, p1}, Lkg/w1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Log/h$e;

    if-nez v4, :cond_34

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_34
    sget-object p1, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x603000000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    iget p1, v4, Log/h$e;->b:I

    iget v0, p0, Log/f;->a:I

    iget-object v5, p0, Log/f;->b:Log/h;

    const/4 v1, 0x0

    if-le p1, v0, :cond_89

    const-wide v6, 0x603700000000L

    invoke-static {v6, v7}, Lxa/k;->a(J)Ljava/lang/String;

    sget-object p1, Log/h;->f:Ljg/b;

    if-eqz p1, :cond_5a

    invoke-virtual {p1, v4}, Ljg/b;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    :cond_5a
    move-object v7, v1

    const-wide v0, 0x603e00000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    if-nez v7, :cond_68

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_68
    iget-boolean p1, v4, Log/h$e;->d:Z

    if-eqz p1, :cond_7a

    sget-object p1, Lkg/f3;->b:Lcg/z;

    const-wide v0, 0x604500000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcg/z;->e(Ljava/lang/Object;)V

    :cond_7a
    new-instance v3, Log/g;

    iget-object v6, p0, Log/f;->c:Ljava/lang/String;

    iget-object v8, p0, Log/f;->d:Landroid/content/Context;

    iget-object v9, p0, Log/f;->e:Log/h$d;

    invoke-direct/range {v3 .. v9}, Log/g;-><init>(Log/h$e;Log/h;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Log/h$d;)V

    invoke-static {v7, v3}, Lbg/f;->d(Ljava/lang/String;Lpc/l;)V

    goto :goto_c5

    :cond_89
    iget-boolean p1, v5, Log/h;->c:Z

    if-eqz p1, :cond_a9

    sget-boolean p1, Lvh/m1;->a:Z

    iget-object p1, v5, Log/h;->a:Landroid/app/Activity;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v3, 0x7f1303a3

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x604900000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :cond_a9
    sget-object p1, Lkg/f3;->b:Lcg/z;

    invoke-virtual {p1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x605800000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c5

    invoke-virtual {p1, v1}, Lcg/z;->e(Ljava/lang/Object;)V

    goto :goto_c5

    :cond_c2
    :goto_c2
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_c5
    :goto_c5
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class og.g (og.g)
.class public final synthetic Log/g;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Log/h$e;

.field public final synthetic b:Log/h;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Landroid/content/Context;

.field public final synthetic f:Log/h$d;


# direct methods
.method public synthetic constructor <init>(Log/h$e;Log/h;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Log/h$d;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/g;->a:Log/h$e;

    iput-object p2, p0, Log/g;->b:Log/h;

    iput-object p3, p0, Log/g;->c:Ljava/lang/String;

    iput-object p4, p0, Log/g;->d:Ljava/lang/String;

    iput-object p5, p0, Log/g;->e:Landroid/content/Context;

    iput-object p6, p0, Log/g;->f:Log/h$d;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 19

    move-object/from16 v1, p0

    iget-object v0, v1, Log/g;->a:Log/h$e;

    iget v2, v0, Log/h$e;->c:I

    iget-object v3, v1, Log/g;->b:Log/h;

    iget-object v4, v3, Log/h;->a:Landroid/app/Activity;

    iget-object v5, v1, Log/g;->d:Ljava/lang/String;

    move-object/from16 v6, p1

    check-cast v6, Lokhttp3/Response;

    const-wide v7, 0x5fec00000000L

    sget-object v9, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v7, v8, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v6}, Lokhttp3/Response;->isSuccessful()Z

    move-result v7

    if-eqz v7, :cond_249

    const-wide/16 v7, 0x3e8

    const/4 v10, 0x1

    if-lez v2, :cond_4c

    sget-object v11, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sget-wide v13, Lag/g0;->a:J

    add-long/2addr v11, v13

    const/16 v13, 0x3e8

    int-to-long v13, v13

    div-long/2addr v11, v13

    long-to-int v12, v11

    sub-int/2addr v12, v2

    invoke-static {v12}, Ljava/lang/Math;->abs(I)I

    move-result v2

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v11}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v11

    div-long/2addr v11, v7

    long-to-int v12, v11

    div-int/2addr v2, v12

    const-string v11, " "

    const-string v12, " days ago"

    invoke-static {v2, v11, v12}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_55

    :cond_4c
    const-wide v11, 0x5ff400000000L

    invoke-static {v11, v12, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_55
    sget-boolean v11, Lvh/m1;->a:Z

    sget-object v11, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v11

    const v12, 0x7f1301fd

    invoke-virtual {v11, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    const-wide v12, 0x5ff600000000L

    invoke-static {v12, v13, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v12, v0, Log/h$e;->a:Ljava/lang/String;

    iget v0, v0, Log/h$e;->b:I

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " v"

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v1, Log/g;->c:Ljava/lang/String;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " -> v"

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "("

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v11

    long-to-double v7, v7

    mul-double v11, v11, v7

    double-to-long v7, v11

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v4, v0, v2}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v7, 0x600500000000L

    invoke-static {v7, v8}, Lxa/k;->a(J)Ljava/lang/String;

    new-instance v2, Ljava/io/File;

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-wide v7, 0x600c00000000L

    invoke-static {v7, v8, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v2, v0, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    :try_start_d3
    invoke-virtual {v6}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    const/4 v6, -0x1

    if-eqz v0, :cond_15f

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v8
    :try_end_de
    .catchall {:try_start_d3 .. :try_end_de} :catchall_155

    if-eqz v8, :cond_15f

    :try_start_e0
    sget-object v0, Log/h;->j:Lah/r4;

    const/4 v11, 0x0

    if-eqz v0, :cond_f3

    invoke-virtual {v0, v5}, Lah/r4;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_f3

    const/4 v0, 0x1

    goto :goto_f8

    :cond_f3
    const/4 v0, 0x0

    goto :goto_f8

    :catchall_f5
    move-exception v0

    move-object v2, v0

    goto :goto_159

    :goto_f8
    const/high16 v5, 0x10000

    new-array v5, v5, [B

    :goto_fc
    invoke-virtual {v8, v5}, Ljava/io/InputStream;->read([B)I

    move-result v12

    if-eq v12, v6, :cond_14d

    if-eqz v0, :cond_146

    new-instance v13, Luc/f;

    const/16 v14, 0x64

    invoke-direct {v13, v10, v14, v10}, Luc/d;-><init>(III)V

    sget-object v14, Lsc/d;->a:Lsc/d$a;

    invoke-static {v14, v13}, Luc/j;->t(Lsc/d;Luc/f;)I

    move-result v13

    const/16 v14, 0x1e

    if-gt v14, v13, :cond_146

    const/16 v14, 0x3d

    if-ge v13, v14, :cond_146

    invoke-static {v11, v12}, Luc/j;->w(II)Luc/f;

    move-result-object v13

    const/16 v14, 0xc

    invoke-static {v13, v14}, Luc/j;->u(Luc/d;I)Luc/d;

    move-result-object v13

    iget v14, v13, Luc/d;->a:I

    iget v15, v13, Luc/d;->b:I

    iget v13, v13, Luc/d;->c:I

    if-lez v13, :cond_12d

    if-le v14, v15, :cond_131

    :cond_12d
    if-gez v13, :cond_146

    if-gt v15, v14, :cond_146

    :cond_131
    :goto_131
    sget-object v16, Lsc/d;->a:Lsc/d$a;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v16, Lsc/d;->b:Lsc/a;

    const/16 p1, -0x1

    invoke-virtual/range {v16 .. v16}, Lsc/a;->r()I

    move-result v6

    int-to-byte v6, v6

    aput-byte v6, v5, v14

    if-eq v14, v15, :cond_148

    add-int/2addr v14, v13

    const/4 v6, -0x1

    goto :goto_131

    :cond_146
    const/16 p1, -0x1

    :cond_148
    invoke-virtual {v7, v5, v11, v12}, Ljava/io/FileOutputStream;->write([BII)V

    const/4 v6, -0x1

    goto :goto_fc

    :cond_14d
    const/16 p1, -0x1

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_151
    .catchall {:try_start_e0 .. :try_end_151} :catchall_f5

    :try_start_151
    invoke-interface {v8}, Ljava/io/Closeable;->close()V
    :try_end_154
    .catchall {:try_start_151 .. :try_end_154} :catchall_155

    goto :goto_161

    :catchall_155
    move-exception v0

    move-object v2, v0

    goto/16 :goto_243

    :goto_159
    :try_start_159
    throw v2
    :try_end_15a
    .catchall {:try_start_159 .. :try_end_15a} :catchall_15a

    :catchall_15a
    move-exception v0

    :try_start_15b
    invoke-static {v8, v2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_15f
    .catchall {:try_start_15b .. :try_end_15f} :catchall_155

    :cond_15f
    const/16 p1, -0x1

    :goto_161
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_249

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v0, v5, v7

    if-lez v0, :cond_249

    invoke-virtual {v2}, Ljava/io/File;->deleteOnExit()V

    const/4 v5, 0x0

    :try_start_178
    new-instance v6, Ljava/util/zip/ZipFile;

    invoke-direct {v6, v2}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_17d
    .catch Ljava/lang/Exception; {:try_start_178 .. :try_end_17d} :catch_191

    const-wide v10, 0x5fad00000000L

    :try_start_182
    invoke-static {v10, v11, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v0
    :try_end_18a
    .catchall {:try_start_182 .. :try_end_18a} :catchall_1ab

    if-nez v0, :cond_193

    :try_start_18c
    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->close()V
    :try_end_18f
    .catch Ljava/lang/Exception; {:try_start_18c .. :try_end_18f} :catch_191

    :goto_18f
    move-object v0, v5

    goto :goto_1b7

    :catch_191
    move-exception v0

    goto :goto_1b3

    :cond_193
    :try_start_193
    invoke-virtual {v6, v0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v0

    const-wide v10, 0x5fc100000000L

    invoke-static {v10, v11, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v0}, Landroidx/lifecycle/s;->n(Ljava/io/InputStream;)[B

    move-result-object v0

    invoke-static {v0}, Log/h;->c([B)Ljava/lang/Integer;

    move-result-object v0
    :try_end_1a7
    .catchall {:try_start_193 .. :try_end_1a7} :catchall_1ab

    :try_start_1a7
    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->close()V
    :try_end_1aa
    .catch Ljava/lang/Exception; {:try_start_1a7 .. :try_end_1aa} :catch_191

    goto :goto_1b7

    :catchall_1ab
    move-exception v0

    move-object v10, v0

    :try_start_1ad
    throw v10
    :try_end_1ae
    .catchall {:try_start_1ad .. :try_end_1ae} :catchall_1ae

    :catchall_1ae
    move-exception v0

    :try_start_1af
    invoke-static {v6, v10}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_1b3
    .catch Ljava/lang/Exception; {:try_start_1af .. :try_end_1b3} :catch_191

    :goto_1b3
    invoke-static {v0, v5}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_18f

    :goto_1b7
    if-eqz v0, :cond_1be

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1c0

    :cond_1be
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    :goto_1c0
    new-instance v6, Lag/i;

    const/4 v10, 0x2

    iget-object v11, v1, Log/g;->e:Landroid/content/Context;

    invoke-direct {v6, v3, v11, v2, v10}, Lag/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    new-instance v10, Lcc/n;

    invoke-direct {v10, v6}, Lcc/n;-><init>(Lpc/a;)V

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    if-le v0, v6, :cond_1e2

    sget-object v0, Lag/g0;->c:Lcc/n;

    sget-object v0, Lkg/f3;->b:Lcg/z;

    const-wide v2, 0x601700000000L

    invoke-static {v2, v3, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcg/z;->e(Ljava/lang/Object;)V

    goto :goto_249

    :cond_1e2
    invoke-virtual {v10}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_211

    sget-object v0, Lag/g0;->c:Lcc/n;

    sget-boolean v0, Lvh/m1;->a:Z

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f130195

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0x601c00000000L

    invoke-static {v2, v3, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-string v2, ". You need to reinstall the app manually"

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0, v5}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    goto :goto_249

    :cond_211
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance v4, Log/h$g;

    iget-object v9, v1, Log/g;->f:Log/h$d;

    invoke-direct {v4, v0, v9, v3, v2}, Log/h$g;-><init>(Ljava/lang/ref/WeakReference;Log/h$d;Log/h;Ljava/io/File;)V

    cmp-long v0, v5, v7

    if-gtz v0, :cond_237

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_249

    :cond_237
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_249

    :goto_243
    :try_start_243
    throw v2
    :try_end_244
    .catchall {:try_start_243 .. :try_end_244} :catchall_244

    :catchall_244
    move-exception v0

    invoke-static {v7, v2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_249
    :goto_249
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
