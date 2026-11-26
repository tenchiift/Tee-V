###### Class vh.y (vh.y)
.class public final Lvh/y;
.super Ljava/lang/Object;


# direct methods
.method public static a(Landroid/net/Uri;)Ljava/lang/String;
    .registers 6

    const-string v0, ":"

    :try_start_2
    invoke-virtual {p0}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x2

    if-lt v2, v3, :cond_35

    invoke-static {v1}, Ldc/s;->j0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_17

    const-string v1, ""

    :cond_17
    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_35

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x6

    invoke-static {v1, v0, v2, v4}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lt v1, v3, :cond_35

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_35
    invoke-virtual {p0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_40

    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_3f} :catch_41

    return-object p0

    :cond_40
    return-object v0

    :catch_41
    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ljava/lang/String;Lstudio/scillarium/ottnavigator/b;)Ljava/util/LinkedHashMap;
    .registers 5

    invoke-static {p1, p0}, Lvh/y;->e(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    invoke-static {p0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result p1

    invoke-static {p1}, Ldc/a0;->c(I)I

    move-result p1

    const/16 v0, 0x10

    if-ge p1, v0, :cond_14

    const/16 p1, 0x10

    :cond_14
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0, p1}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Lvh/y$a;

    iget-object v1, v1, Lvh/y$a;->b:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1d

    :cond_3e
    return-object v0
.end method

.method public static c(Ljava/lang/String;)Lvh/y$b;
    .registers 3

    if-eqz p0, :cond_3a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_3a

    :cond_9
    const-string v0, "app-scoped"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_3a

    :cond_12
    const-string v0, "content://"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1e

    sget-object p0, Lvh/y$b;->b:Lvh/y$b;

    return-object p0

    :cond_1e
    const-string v0, "/"

    invoke-static {p0, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3a

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_37

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_3a

    :cond_37
    sget-object p0, Lvh/y$b;->a:Lvh/y$b;

    return-object p0

    :cond_3a
    :goto_3a
    sget-object p0, Lvh/y$b;->c:Lvh/y$b;

    return-object p0
.end method

.method public static d(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Ljava/io/File;
    .registers 7

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    const-string v3, "ChannelIcons"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_15

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    :cond_15
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_22} :catch_43

    if-eqz p0, :cond_42

    :try_start_24
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_29
    .catchall {:try_start_24 .. :try_end_29} :catchall_33

    :try_start_29
    invoke-static {p0, p1}, Landroidx/lifecycle/s;->g(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_35

    :try_start_2c
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_33

    :try_start_2f
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_32} :catch_43

    return-object v2

    :catchall_33
    move-exception p1

    goto :goto_3c

    :catchall_35
    move-exception p2

    :try_start_36
    throw p2
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_37

    :catchall_37
    move-exception v1

    :try_start_38
    invoke-static {p1, p2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_3c
    .catchall {:try_start_38 .. :try_end_3c} :catchall_33

    :goto_3c
    :try_start_3c
    throw p1
    :try_end_3d
    .catchall {:try_start_3c .. :try_end_3d} :catchall_3d

    :catchall_3d
    move-exception p2

    :try_start_3e
    invoke-static {p0, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_42} :catch_43

    :cond_42
    return-object v2

    :catch_43
    return-object v0
.end method

.method public static e(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    .registers 16

    if-eqz p1, :cond_150

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_150

    :cond_a
    invoke-static {p1}, Lvh/y;->c(Ljava/lang/String;)Lvh/y$b;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const-string v1, "."

    const/4 v2, 0x0

    const/4 v3, 0x0

    sget-object v4, Ldc/u;->a:Ldc/u;

    if-eqz v0, :cond_cb

    const/4 v5, 0x1

    if-eq v0, v5, :cond_2b

    const/4 p1, 0x2

    if-ne v0, p1, :cond_25

    invoke-static {p0}, Lvh/y;->f(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_25
    new-instance p0, Lcc/h;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_2b
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    :try_start_2f
    invoke-static {p0, p1}, Lc1/a;->a(Landroid/content/Context;Landroid/net/Uri;)Lc1/c;

    move-result-object p1

    invoke-virtual {p1}, Lc1/c;->e()Z

    move-result v0

    if-eqz v0, :cond_14f

    iget-object v0, p1, Lc1/c;->a:Landroid/content/Context;

    iget-object v5, p1, Lc1/c;->b:Landroid/net/Uri;

    const-string v6, "vnd.android.document/directory"

    const-string v7, "mime_type"

    invoke-static {v0, v5, v7}, Lc1/b;->b(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4d

    goto/16 :goto_14f

    :cond_4d
    invoke-virtual {p1}, Lc1/c;->f()[Lc1/a;

    move-result-object p1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    array-length v5, p1

    const/4 v6, 0x0

    :goto_58
    const/16 v7, 0x2e

    if-ge v6, v5, :cond_90

    aget-object v8, p1, v6

    invoke-virtual {v8}, Lc1/a;->d()Z

    move-result v9

    if-eqz v9, :cond_8d

    invoke-virtual {v8}, Lc1/a;->b()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_6c

    const/4 v7, 0x0

    goto :goto_84

    :cond_6c
    const-string v10, ""

    invoke-static {v7, v9, v10}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    sget-object v9, Lvg/z;->c:Ljava/util/List;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v9, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    :goto_84
    if-eqz v7, :cond_8d

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8d

    :catch_8a
    move-exception v0

    move-object p0, v0

    goto :goto_c6

    :cond_8d
    :goto_8d
    add-int/lit8 v6, v6, 0x1

    goto :goto_58

    :cond_90
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :cond_99
    :goto_99
    if-ge v3, v1, :cond_c3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v3, v3, 0x1

    check-cast v5, Lc1/a;

    invoke-virtual {v5}, Lc1/a;->b()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_ab

    move-object v8, v2

    goto :goto_bd

    :cond_ab
    new-instance v8, Lvh/y$a;

    invoke-static {v7, v9, v9}, Lxc/n;->j0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5}, Lc1/a;->c()Landroid/net/Uri;

    move-result-object v12

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v13

    const/4 v11, 0x0

    invoke-direct/range {v8 .. v13}, Lvh/y$a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentResolver;)V

    :goto_bd
    if-eqz v8, :cond_99

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_c2
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_c2} :catch_8a

    goto :goto_99

    :cond_c3
    move-object v4, p1

    goto/16 :goto_14f

    :goto_c6
    invoke-static {p0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto/16 :goto_14f

    :cond_cb
    :try_start_cb
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_14f

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-nez p1, :cond_de

    goto/16 :goto_14f

    :cond_de
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_14f

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    array-length v0, p0

    const/4 v5, 0x0

    :goto_eb
    if-ge v5, v0, :cond_11a

    aget-object v6, p0, v5

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_117

    sget-object v7, Lvg/z;->c:Ljava/util/List;

    invoke-static {v6}, Lnc/d;->x(Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_117

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_117

    :catch_114
    move-exception v0

    move-object p0, v0

    goto :goto_14c

    :cond_117
    :goto_117
    add-int/lit8 v5, v5, 0x1

    goto :goto_eb

    :cond_11a
    new-instance p0, Ljava/util/ArrayList;

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_127
    if-ge v3, v0, :cond_14a

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v3, v3, 0x1

    check-cast v5, Ljava/io/File;

    new-instance v6, Lvh/y$a;

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v1}, Lxc/n;->k0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v7, v8, v5}, Lvh/y$a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_149
    .catch Ljava/lang/Exception; {:try_start_cb .. :try_end_149} :catch_114

    goto :goto_127

    :cond_14a
    move-object v4, p0

    goto :goto_14f

    :goto_14c
    invoke-static {p0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_14f
    :goto_14f
    return-object v4

    :cond_150
    :goto_150
    invoke-static {p0}, Lvh/y;->f(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static f(Landroid/content/Context;)Ljava/util/List;
    .registers 12

    sget-object v0, Ldc/u;->a:Ldc/u;

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    const-string v3, "ChannelIcons"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_17

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    :cond_17
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_86

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    array-length v3, p0
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_23} :catch_50

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_25
    const-string v6, "."

    if-ge v5, v3, :cond_55

    :try_start_29
    aget-object v7, p0, v5

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_52

    sget-object v8, Lvg/z;->c:Ljava/util/List;

    invoke-static {v7}, Lnc/d;->x(Ljava/io/File;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v8, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_52

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_52

    :catch_50
    move-exception p0

    goto :goto_87

    :cond_52
    :goto_52
    add-int/lit8 v5, v5, 0x1

    goto :goto_25

    :cond_55
    new-instance p0, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-direct {p0, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    :goto_62
    if-ge v4, v3, :cond_85

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Ljava/io/File;

    new-instance v7, Lvh/y$a;

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v6}, Lxc/n;->k0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v7, v8, v9, v5}, Lvh/y$a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_84
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_84} :catch_50

    goto :goto_62

    :cond_85
    return-object p0

    :cond_86
    return-object v0

    :goto_87
    invoke-static {p0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-object v0
.end method

###### Class vh.y.a (vh.y$a)
.class public final Lvh/y$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Landroid/net/Uri;

.field public final e:Landroid/content/ContentResolver;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    const/4 v5, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lvh/y$a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentResolver;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentResolver;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/y$a;->a:Ljava/lang/String;

    iput-object p2, p0, Lvh/y$a;->b:Ljava/lang/String;

    iput-object p3, p0, Lvh/y$a;->c:Ljava/lang/String;

    iput-object p4, p0, Lvh/y$a;->d:Landroid/net/Uri;

    iput-object p5, p0, Lvh/y$a;->e:Landroid/content/ContentResolver;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lvh/y$a;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lvh/y$a;

    iget-object v1, p0, Lvh/y$a;->a:Ljava/lang/String;

    iget-object v3, p1, Lvh/y$a;->a:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lvh/y$a;->b:Ljava/lang/String;

    iget-object v3, p1, Lvh/y$a;->b:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lvh/y$a;->c:Ljava/lang/String;

    iget-object v3, p1, Lvh/y$a;->c:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lvh/y$a;->d:Landroid/net/Uri;

    iget-object v3, p1, Lvh/y$a;->d:Landroid/net/Uri;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return v2

    :cond_38
    iget-object v1, p0, Lvh/y$a;->e:Landroid/content/ContentResolver;

    iget-object p1, p1, Lvh/y$a;->e:Landroid/content/ContentResolver;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_43

    return v2

    :cond_43
    return v0
.end method

.method public final hashCode()I
    .registers 5

    iget-object v0, p0, Lvh/y$a;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x1f

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lvh/y$a;->b:Ljava/lang/String;

    invoke-static {v0, v1, v2}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    const/4 v2, 0x0

    iget-object v3, p0, Lvh/y$a;->c:Ljava/lang/String;

    if-nez v3, :cond_17

    const/4 v3, 0x0

    goto :goto_1b

    :cond_17
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_1b
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-object v3, p0, Lvh/y$a;->d:Landroid/net/Uri;

    if-nez v3, :cond_24

    const/4 v3, 0x0

    goto :goto_28

    :cond_24
    invoke-virtual {v3}, Landroid/net/Uri;->hashCode()I

    move-result v3

    :goto_28
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lvh/y$a;->e:Landroid/content/ContentResolver;

    if-nez v1, :cond_30

    goto :goto_34

    :cond_30
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_34
    add-int/2addr v0, v2

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    const-string v0, ", nameWithoutExtension="

    const-string v1, ", path="

    const-string v2, "IconFile(name="

    iget-object v3, p0, Lvh/y$a;->a:Ljava/lang/String;

    iget-object v4, p0, Lvh/y$a;->b:Ljava/lang/String;

    invoke-static {v2, v3, v0, v4, v1}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lvh/y$a;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", uri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lvh/y$a;->d:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", contentResolver="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lvh/y$a;->e:Landroid/content/ContentResolver;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class vh.y.b (vh.y$b)
.class public final enum Lvh/y$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lvh/y$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lvh/y$b;

.field public static final enum b:Lvh/y$b;

.field public static final enum c:Lvh/y$b;

.field public static final synthetic d:[Lvh/y$b;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lvh/y$b;

    const-string v1, "LEGACY_FILE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lvh/y$b;->a:Lvh/y$b;

    new-instance v1, Lvh/y$b;

    const-string v3, "SAF_URI"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lvh/y$b;->b:Lvh/y$b;

    new-instance v3, Lvh/y$b;

    const-string v5, "APP_SCOPED"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lvh/y$b;->c:Lvh/y$b;

    const/4 v5, 0x3

    new-array v5, v5, [Lvh/y$b;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lvh/y$b;->d:[Lvh/y$b;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lvh/y$b;
    .registers 2

    const-class v0, Lvh/y$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lvh/y$b;

    return-object p0
.end method

.method public static values()[Lvh/y$b;
    .registers 1

    sget-object v0, Lvh/y$b;->d:[Lvh/y$b;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lvh/y$b;

    return-object v0
.end method
