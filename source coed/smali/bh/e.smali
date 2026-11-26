###### Class bh.e (bh.e)
.class public final Lbh/e;
.super Lbh/a;


# instance fields
.field public final e:[B


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lbh/a;-><init>()V

    const/16 v0, 0x8

    new-array v0, v0, [B

    fill-array-data v0, :array_e

    iput-object v0, p0, Lbh/e;->e:[B

    return-void

    nop

    :array_e
    .array-data 1
        -0x22t
        -0x53t
        -0x36t
        -0x2t
        -0x42t
        -0x11t
        -0x46t
        -0x42t
    .end array-data
.end method

.method public static c(Leg/d;Ljava/io/File;)V
    .registers 14

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/io/File;

    const-wide v2, 0x153400000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1d

    goto :goto_1e

    :cond_1d
    move-object v1, v3

    :goto_1e
    if-eqz v1, :cond_35

    invoke-static {v1}, Lbh/e;->f(Ljava/io/File;)[B

    move-result-object v2

    if-eqz v2, :cond_35

    const-wide v5, 0x154200000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5, v2}, Lbh/e;->g(Leg/d;Ljava/lang/String;[B)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_35
    new-instance v1, Ljava/io/File;

    const-wide v5, 0x154c00000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_4a

    goto :goto_4b

    :cond_4a
    move-object v1, v3

    :goto_4b
    if-eqz v1, :cond_62

    invoke-static {v1}, Lbh/e;->f(Ljava/io/File;)[B

    move-result-object v2

    if-eqz v2, :cond_62

    const-wide v5, 0x155a00000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5, v2}, Lbh/e;->g(Leg/d;Ljava/lang/String;[B)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_62
    new-instance v1, Ljava/io/File;

    const-wide v5, 0x156700000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_77

    goto :goto_78

    :cond_77
    move-object v1, v3

    :goto_78
    if-eqz v1, :cond_8f

    invoke-static {v1}, Lbh/e;->f(Ljava/io/File;)[B

    move-result-object v2

    if-eqz v2, :cond_8f

    const-wide v5, 0x157100000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5, v2}, Lbh/e;->g(Leg/d;Ljava/lang/String;[B)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8f
    new-instance v1, Ljava/io/File;

    const-wide v5, 0x157e00000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_a4

    goto :goto_a5

    :cond_a4
    move-object v1, v3

    :goto_a5
    if-eqz v1, :cond_bc

    invoke-static {v1}, Lbh/e;->f(Ljava/io/File;)[B

    move-result-object v2

    if-eqz v2, :cond_bc

    const-wide v5, 0x158900000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5, v2}, Lbh/e;->g(Leg/d;Ljava/lang/String;[B)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_bc
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    const/4 v1, 0x0

    if-eqz p1, :cond_165

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    array-length v5, p1

    const/4 v6, 0x0

    :goto_ca
    if-ge v6, v5, :cond_10a

    aget-object v7, p1, v6

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    const-wide v9, 0x159700000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v9, 0x15a400000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_107

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    const-wide v9, 0x15ad00000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v9, 0x15ba00000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9, v1}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_107

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_107
    add-int/lit8 v6, v6, 0x1

    goto :goto_ca

    :cond_10a
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v5, 0x0

    :cond_10f
    :goto_10f
    if-ge v5, p1, :cond_165

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-wide v8, 0x15c000000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v8, 0x15cd00000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lxc/n;->R(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-wide v8, 0x15d600000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lxc/n;->S(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6}, Lbh/e;->f(Ljava/io/File;)[B

    move-result-object v8

    if-eqz v8, :cond_10f

    array-length v9, v8

    const/4 v10, 0x1

    add-int/2addr v9, v10

    new-array v9, v9, [B

    aput-byte v10, v9, v1

    array-length v11, v8

    invoke-static {v8, v1, v9, v10, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "fs/knch/"

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7, v9, v3}, Leg/d;->j(Ljava/lang/String;[BLjava/lang/Long;)V

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_10f

    :cond_165
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    :goto_169
    if-ge v1, p0, :cond_177

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    add-int/lit8 v1, v1, 0x1

    check-cast p1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    goto :goto_169

    :cond_177
    return-void
.end method

.method public static f(Ljava/io/File;)[B
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/io/BufferedInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_b} :catch_23

    :try_start_b
    invoke-static {v1}, Lag/w;->w(Ljava/io/BufferedInputStream;)Ljava/io/InputStream;

    move-result-object p0

    if-eqz p0, :cond_18

    invoke-static {p0}, Landroidx/lifecycle/s;->n(Ljava/io/InputStream;)[B

    move-result-object p0
    :try_end_15
    .catchall {:try_start_b .. :try_end_15} :catchall_16

    goto :goto_19

    :catchall_16
    move-exception p0

    goto :goto_1d

    :cond_18
    move-object p0, v0

    :goto_19
    :try_start_19
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->close()V
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_1c} :catch_23

    return-object p0

    :goto_1d
    :try_start_1d
    throw p0
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_1e

    :catchall_1e
    move-exception v2

    :try_start_1f
    invoke-static {v1, p0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_23} :catch_23

    :catch_23
    return-object v0
.end method

.method public static g(Leg/d;Ljava/lang/String;[B)V
    .registers 6

    new-instance v0, Lcg/w;

    new-instance v1, Lcg/s;

    invoke-direct {v1, p2}, Lcg/s;-><init>([B)V

    const/4 p2, 0x7

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2, v1, p2}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {v0}, Lcg/w;->a()[B

    move-result-object p2

    if-nez p2, :cond_13

    return-void

    :cond_13
    invoke-virtual {p0, p1, p2, v2}, Leg/d;->j(Ljava/lang/String;[BLjava/lang/Long;)V

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 9

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    new-instance v1, Leg/d;

    new-instance v2, Ljava/io/File;

    const-wide v3, 0x152100000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Leg/d;-><init>(Ljava/io/File;Z)V

    iget-object v2, v1, Leg/d;->d:Ljava/util/concurrent/locks/ReentrantLock;

    const/4 v3, 0x0

    :try_start_23
    invoke-static {v1, v0}, Lbh/e;->c(Leg/d;Ljava/io/File;)V

    invoke-virtual {p0, v1, v0}, Lbh/e;->d(Leg/d;Ljava/io/File;)V
    :try_end_29
    .catchall {:try_start_23 .. :try_end_29} :catchall_84

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_2c
    iget-object v4, v1, Leg/d;->n:Ljava/io/RandomAccessFile;

    if-eqz v4, :cond_36

    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_33} :catch_36
    .catchall {:try_start_2c .. :try_end_33} :catchall_34

    goto :goto_36

    :catchall_34
    move-exception v0

    goto :goto_80

    :catch_36
    :cond_36
    :goto_36
    :try_start_36
    iput-object v3, v1, Leg/d;->n:Ljava/io/RandomAccessFile;
    :try_end_38
    .catchall {:try_start_36 .. :try_end_38} :catchall_34

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    new-instance v1, Ljava/io/File;

    const-wide v6, 0x152700000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_52

    invoke-static {v1}, Lnc/d;->w(Ljava/io/File;)Z

    :cond_52
    new-instance v1, Ljava/io/File;

    const-wide v6, 0x152c00000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_7f

    invoke-static {v1}, Lnc/d;->w(Ljava/io/File;)Z

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    const-wide v1, 0x153000000000L

    invoke-static {v1, v2, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v3}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7f
    return-void

    :goto_80
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0

    :catchall_84
    move-exception v0

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_88
    iget-object v4, v1, Leg/d;->n:Ljava/io/RandomAccessFile;

    if-eqz v4, :cond_92

    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V
    :try_end_8f
    .catch Ljava/lang/Exception; {:try_start_88 .. :try_end_8f} :catch_92
    .catchall {:try_start_88 .. :try_end_8f} :catchall_90

    goto :goto_92

    :catchall_90
    move-exception v0

    goto :goto_98

    :catch_92
    :cond_92
    :goto_92
    :try_start_92
    iput-object v3, v1, Leg/d;->n:Ljava/io/RandomAccessFile;
    :try_end_94
    .catchall {:try_start_92 .. :try_end_94} :catchall_90

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0

    :goto_98
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0
.end method

.method public final d(Leg/d;Ljava/io/File;)V
    .registers 7

    new-instance v0, Ljava/io/File;

    const-wide v1, 0x15dc00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p2

    if-nez p2, :cond_17

    goto :goto_64

    :cond_17
    new-instance p2, Lnc/b;

    sget-object v1, Lnc/c;->a:Lnc/c;

    invoke-direct {p2, v0, v1}, Lnc/b;-><init>(Ljava/io/File;Lnc/c;)V

    new-instance v0, Lah/z2;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lah/z2;-><init>(I)V

    invoke-static {p2, v0}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object p2

    new-instance v0, Lwc/f$a;

    invoke-direct {v0, p2}, Lwc/f$a;-><init>(Lwc/f;)V

    :cond_2d
    :goto_2d
    invoke-virtual {v0}, Lwc/f$a;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_64

    invoke-virtual {v0}, Lwc/f$a;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/io/File;

    :try_start_39
    invoke-virtual {p0, p2}, Lbh/e;->e(Ljava/io/File;)Ljava/util/LinkedHashMap;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_45
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2d

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v1, v3}, Leg/d;->j(Ljava/lang/String;[BLjava/lang/Long;)V
    :try_end_61
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_61} :catch_62

    goto :goto_45

    :catch_62
    nop

    goto :goto_2d

    :cond_64
    :goto_64
    return-void
.end method

.method public final e(Ljava/io/File;)Ljava/util/LinkedHashMap;
    .registers 12

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    :try_start_5
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_a} :catch_78

    :try_start_a
    invoke-static {v1}, Landroidx/lifecycle/s;->n(Ljava/io/InputStream;)[B

    move-result-object p1

    sget-object v2, Lag/v;->a:Lag/v;

    invoke-static {v2, p1}, Lag/w;->v(Lk7/c;[B)[B

    move-result-object p1
    :try_end_14
    .catchall {:try_start_a .. :try_end_14} :catchall_62

    if-nez p1, :cond_1a

    :try_start_16
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_19} :catch_78

    return-object v0

    :cond_1a
    :try_start_1a
    array-length v2, p1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1e
    if-ge v4, v2, :cond_32

    aget-byte v6, p1, v4

    add-int/lit8 v7, v5, 0x1

    iget-object v8, p0, Lbh/e;->e:[B

    rem-int/lit8 v9, v5, 0x8

    aget-byte v8, v8, v9

    xor-int/2addr v6, v8

    int-to-byte v6, v6

    aput-byte v6, p1, v5

    add-int/lit8 v4, v4, 0x1

    move v5, v7

    goto :goto_1e

    :cond_32
    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_37
    .catchall {:try_start_1a .. :try_end_37} :catchall_62

    :try_start_37
    invoke-static {v2}, Loe/g;->b(Ljava/io/InputStream;)Loe/m;

    move-result-object p1
    :try_end_3b
    .catchall {:try_start_37 .. :try_end_3b} :catchall_64

    :try_start_3b
    invoke-virtual {p1}, Loe/m;->r()I

    move-result v4

    :goto_3f
    if-ge v3, v4, :cond_56

    invoke-virtual {p1}, Loe/m;->G()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Loe/m;->s()I

    move-result v6

    new-array v6, v6, [B

    invoke-virtual {p1, v6}, Loe/m;->p([B)V

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_3f

    :catchall_54
    move-exception v3

    goto :goto_66

    :cond_56
    sget-object v3, Lcc/r;->a:Lcc/r;
    :try_end_58
    .catchall {:try_start_3b .. :try_end_58} :catchall_54

    :try_start_58
    invoke-virtual {p1}, Loe/m;->close()V
    :try_end_5b
    .catchall {:try_start_58 .. :try_end_5b} :catchall_64

    :try_start_5b
    invoke-virtual {v2}, Ljava/io/ByteArrayInputStream;->close()V
    :try_end_5e
    .catchall {:try_start_5b .. :try_end_5e} :catchall_62

    :try_start_5e
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_61
    .catch Ljava/lang/Exception; {:try_start_5e .. :try_end_61} :catch_78

    return-object v0

    :catchall_62
    move-exception p1

    goto :goto_72

    :catchall_64
    move-exception p1

    goto :goto_6c

    :goto_66
    :try_start_66
    throw v3
    :try_end_67
    .catchall {:try_start_66 .. :try_end_67} :catchall_67

    :catchall_67
    move-exception v4

    :try_start_68
    invoke-static {p1, v3}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4
    :try_end_6c
    .catchall {:try_start_68 .. :try_end_6c} :catchall_64

    :goto_6c
    :try_start_6c
    throw p1
    :try_end_6d
    .catchall {:try_start_6c .. :try_end_6d} :catchall_6d

    :catchall_6d
    move-exception v3

    :try_start_6e
    invoke-static {v2, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
    :try_end_72
    .catchall {:try_start_6e .. :try_end_72} :catchall_62

    :goto_72
    :try_start_72
    throw p1
    :try_end_73
    .catchall {:try_start_72 .. :try_end_73} :catchall_73

    :catchall_73
    move-exception v2

    :try_start_74
    invoke-static {v1, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_78
    .catch Ljava/lang/Exception; {:try_start_74 .. :try_end_78} :catch_78

    :catch_78
    return-object v0
.end method
