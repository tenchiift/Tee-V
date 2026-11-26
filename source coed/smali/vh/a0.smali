###### Class vh.a0 (vh.a0)
.class public final Lvh/a0;
.super Ljava/lang/Object;


# static fields
.field public static volatile a:Z


# direct methods
.method public static a()V
    .registers 5

    invoke-static {}, Lvh/a0;->d()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1c

    array-length v2, v1

    const/4 v3, 0x0

    :goto_12
    if-ge v3, v2, :cond_1c

    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    :cond_1c
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_1f
    return-void
.end method

.method public static b(Ljava/lang/String;Lpc/l;)V
    .registers 11

    const-string v0, "lm"

    const-string v1, "url"

    const/4 v2, 0x1

    const/4 v3, 0x0

    :try_start_6
    sput-boolean v2, Lvh/a0;->a:Z

    sget-object v4, Lcg/l;->x:Lcg/l;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4, v3}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v5

    if-eqz v5, :cond_1b

    iget-object v5, v5, Lcg/w;->c:Ljava/util/Map;

    if-nez v5, :cond_1d

    goto :goto_1b

    :catch_18
    move-exception p0

    goto/16 :goto_bc

    :cond_1b
    :goto_1b
    sget-object v5, Ldc/v;->a:Ldc/v;

    :cond_1d
    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v5, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v6, :cond_34

    invoke-virtual {v6, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_34

    invoke-static {}, Lvh/a0;->a()V

    :cond_34
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-static {v6, p0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4d

    if-eqz v5, :cond_4d

    invoke-static {v5}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_48

    goto :goto_4d

    :cond_48
    const-string v6, "If-Modified-Since"

    invoke-interface {v7, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4d
    :goto_4d
    sget-object v5, Lbg/f;->a:Lbg/f;

    invoke-interface {v7}, Ljava/util/Map;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_56

    move-object v7, v3

    :cond_56
    new-instance v5, Loh/v3;

    const/4 v6, 0x5

    invoke-direct {v5, v6}, Loh/v3;-><init>(I)V

    invoke-static {p0, v7, v5}, Lbg/f;->f(Ljava/lang/String;Ljava/util/LinkedHashMap;Lpc/l;)Lbg/f$a;

    move-result-object v5

    iget-object v6, v5, Lbg/f$a;->b:Lokhttp3/Headers;
    :try_end_62
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_62} :catch_18

    const-string v7, "Last-Modified"

    if-eqz v6, :cond_6b

    :try_start_66
    invoke-virtual {v6, v7}, Lokhttp3/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_6c

    :cond_6b
    move-object v6, v3

    :goto_6c
    iget v5, v5, Lbg/f$a;->a:I

    const/16 v8, 0x130

    if-ne v5, v8, :cond_8c

    invoke-static {}, Lvh/a0;->f()Z

    move-result v5

    if-nez v5, :cond_8c

    new-instance v5, Lsh/x1;

    invoke-direct {v5, v2}, Lsh/x1;-><init>(I)V

    invoke-static {p0, v3, v5}, Lbg/f;->f(Ljava/lang/String;Ljava/util/LinkedHashMap;Lpc/l;)Lbg/f$a;

    move-result-object v5

    iget-object v5, v5, Lbg/f$a;->b:Lokhttp3/Headers;

    if-eqz v5, :cond_8b

    invoke-virtual {v5, v7}, Lokhttp3/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object v6, v5

    goto :goto_8c

    :cond_8b
    move-object v6, v3

    :cond_8c
    :goto_8c
    new-instance v5, Lcc/j;

    invoke-direct {v5, v1, p0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array p0, v2, [Lcc/j;

    const/4 v1, 0x0

    aput-object v5, p0, v1

    invoke-static {p0}, Ldc/b0;->h([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object p0

    if-eqz v6, :cond_a6

    invoke-static {v6}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_a3

    goto :goto_a6

    :cond_a3
    invoke-interface {p0, v0, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a6
    :goto_a6
    new-instance v0, Lcg/w;

    const/16 v1, 0xb

    invoke-direct {v0, v3, p0, v3, v1}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {v4, v0}, Lcg/l;->a(Lcg/w;)V

    invoke-static {}, Lvh/a0;->f()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_bb
    .catch Ljava/lang/Exception; {:try_start_66 .. :try_end_bb} :catch_18

    return-void

    :goto_bc
    invoke-static {p0, v3}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static c(Ljava/io/InputStream;)V
    .registers 9

    invoke-static {}, Lvh/a0;->d()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    invoke-static {}, Lvh/a0;->a()V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    const/16 v1, 0x2000

    new-array v1, v1, [B

    new-instance v2, Ljava/util/zip/ZipInputStream;

    invoke-direct {v2, p0}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    const/4 p0, 0x0

    const/4 v3, 0x0

    :cond_18
    :goto_18
    :try_start_18
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v4

    if-nez v4, :cond_1f

    goto :goto_8a

    :cond_1f
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_18

    const/16 v5, 0x2710

    if-ge v3, v5, :cond_8a

    new-instance v5, Ljava/io/File;

    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_18

    const-string v5, ""

    const/16 v6, 0x2e

    invoke-static {v6, v4, v5}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lvg/z;->c:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_18

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_6d
    .catchall {:try_start_18 .. :try_end_6d} :catchall_82

    :goto_6d
    :try_start_6d
    invoke-virtual {v2, v1}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_7a

    invoke-virtual {v4, v1, p0, v5}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_6d

    :catchall_78
    move-exception p0

    goto :goto_84

    :cond_7a
    sget-object v5, Lcc/r;->a:Lcc/r;
    :try_end_7c
    .catchall {:try_start_6d .. :try_end_7c} :catchall_78

    :try_start_7c
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_7f
    .catchall {:try_start_7c .. :try_end_7f} :catchall_82

    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    :catchall_82
    move-exception p0

    goto :goto_90

    :goto_84
    :try_start_84
    throw p0
    :try_end_85
    .catchall {:try_start_84 .. :try_end_85} :catchall_85

    :catchall_85
    move-exception v0

    :try_start_86
    invoke-static {v4, p0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_8a
    :goto_8a
    sget-object p0, Lcc/r;->a:Lcc/r;
    :try_end_8c
    .catchall {:try_start_86 .. :try_end_8c} :catchall_82

    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->close()V

    return-void

    :goto_90
    :try_start_90
    throw p0
    :try_end_91
    .catchall {:try_start_90 .. :try_end_91} :catchall_91

    :catchall_91
    move-exception v0

    invoke-static {v2, p0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static d()Ljava/io/File;
    .registers 3

    new-instance v0, Ljava/io/File;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "logopack"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static e()Ljava/util/Map;
    .registers 11

    invoke-static {}, Lvh/a0;->d()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    sget-object v2, Ldc/v;->a:Ldc/v;

    if-eqz v1, :cond_ad

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_14

    goto/16 :goto_ad

    :cond_14
    :try_start_14
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_ad

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    array-length v3, v0
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_20} :catch_53

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_22
    const-string v6, "."

    if-ge v5, v3, :cond_58

    :try_start_26
    aget-object v7, v0, v5

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_55

    sget-object v8, Lvg/z;->c:Ljava/util/List;

    invoke-static {v7}, Lnc/d;->x(Ljava/io/File;)Ljava/lang/String;

    move-result-object v9

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v8, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_55

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_55

    :catch_53
    move-exception v0

    goto :goto_a9

    :cond_55
    :goto_55
    add-int/lit8 v5, v5, 0x1

    goto :goto_22

    :cond_58
    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v0

    invoke-static {v0}, Ldc/a0;->c(I)I

    move-result v0

    const/16 v3, 0x10

    if-ge v0, v3, :cond_66

    const/16 v0, 0x10

    :cond_66
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, v0}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_6f
    if-ge v4, v0, :cond_a8

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v6}, Lxc/n;->k0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lvh/y$a;

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v6}, Lxc/n;->k0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v8, v9, v10, v5}, Lvh/y$a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a7
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_a7} :catch_53

    goto :goto_6f

    :cond_a8
    return-object v3

    :goto_a9
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_ad
    :goto_ad
    return-object v2
.end method

.method public static f()Z
    .registers 5

    invoke-static {}, Lvh/a0;->d()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_22

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_22

    array-length v1, v0

    const/4 v3, 0x0

    :goto_13
    if-ge v3, v1, :cond_22

    aget-object v4, v0, v3

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_1f

    const/4 v0, 0x1

    return v0

    :cond_1f
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    :cond_22
    return v2
.end method
