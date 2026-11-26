###### Class vd.u (vd.u)
.class public final Lvd/u;
.super Lvd/t;


# direct methods
.method public static l(Ljava/nio/file/attribute/FileTime;)Ljava/lang/Long;
    .registers 6

    invoke-virtual {p0}, Ljava/nio/file/attribute/FileTime;->toMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_f

    return-object p0

    :cond_f
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public final b(Lvd/z;Lvd/z;)V
    .registers 6

    :try_start_0
    iget-object p1, p1, Lvd/z;->a:Lvd/h;

    invoke-virtual {p1}, Lvd/h;->E()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    invoke-static {p1, v1}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p1

    iget-object p2, p2, Lvd/z;->a:Lvd/h;

    invoke-virtual {p2}, Lvd/h;->E()Ljava/lang/String;

    move-result-object p2

    new-array v1, v0, [Ljava/lang/String;

    invoke-static {p2, v1}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p2

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/nio/file/CopyOption;

    invoke-static {}, Landroidx/appcompat/widget/a0;->b()Ljava/nio/file/StandardCopyOption;

    move-result-object v2

    aput-object v2, v1, v0

    invoke-static {}, Landroidx/appcompat/app/q;->e()Ljava/nio/file/StandardCopyOption;

    move-result-object v0

    const/4 v2, 0x1

    aput-object v0, v1, v2

    invoke-static {p1, p2, v1}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_2c
    .catch Ljava/nio/file/NoSuchFileException; {:try_start_0 .. :try_end_2c} :catch_2d
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_2c} :catch_2f

    return-void

    :catch_2d
    move-exception p1

    goto :goto_37

    :catch_2f
    new-instance p1, Ljava/io/IOException;

    const-string p2, "atomic move not supported"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_37
    new-instance p2, Ljava/io/FileNotFoundException;

    invoke-virtual {p1}, Ljava/nio/file/NoSuchFileException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final h(Lvd/z;)Lvd/k;
    .registers 13

    iget-object p1, p1, Lvd/z;->a:Lvd/h;

    invoke-virtual {p1}, Lvd/h;->E()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    invoke-static {p1, v1}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p1

    const/4 v1, 0x0

    :try_start_e
    invoke-static {}, Landroidx/transition/j;->f()Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/nio/file/LinkOption;

    invoke-static {}, La9/a;->f()Ljava/nio/file/LinkOption;

    move-result-object v4

    aput-object v4, v3, v0

    invoke-static {p1, v2, v3}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v2
    :try_end_1f
    .catch Ljava/nio/file/NoSuchFileException; {:try_start_e .. :try_end_1f} :catch_7f
    .catch Ljava/nio/file/FileSystemException; {:try_start_e .. :try_end_1f} :catch_7f

    invoke-interface {v2}, Ljava/nio/file/attribute/BasicFileAttributes;->isSymbolicLink()Z

    move-result v3

    if-eqz v3, :cond_2a

    invoke-static {p1}, Ljava/nio/file/Files;->readSymbolicLink(Ljava/nio/file/Path;)Ljava/nio/file/Path;

    move-result-object p1

    goto :goto_2b

    :cond_2a
    move-object p1, v1

    :goto_2b
    new-instance v3, Lvd/k;

    invoke-interface {v2}, Ljava/nio/file/attribute/BasicFileAttributes;->isRegularFile()Z

    move-result v4

    invoke-interface {v2}, Ljava/nio/file/attribute/BasicFileAttributes;->isDirectory()Z

    move-result v5

    if-eqz p1, :cond_4d

    sget-object v6, Lvd/z;->b:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v6, Lwd/c;->a:Lvd/h;

    new-instance v6, Lvd/e;

    invoke-direct {v6}, Lvd/e;-><init>()V

    invoke-virtual {v6, p1}, Lvd/e;->F(Ljava/lang/String;)V

    invoke-static {v6, v0}, Lwd/c;->d(Lvd/e;Z)Lvd/z;

    move-result-object p1

    move-object v6, p1

    goto :goto_4e

    :cond_4d
    move-object v6, v1

    :goto_4e
    invoke-interface {v2}, Ljava/nio/file/attribute/BasicFileAttributes;->size()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v2}, Ljava/nio/file/attribute/BasicFileAttributes;->creationTime()Ljava/nio/file/attribute/FileTime;

    move-result-object p1

    if-eqz p1, :cond_62

    invoke-static {p1}, Lvd/u;->l(Ljava/nio/file/attribute/FileTime;)Ljava/lang/Long;

    move-result-object p1

    move-object v8, p1

    goto :goto_63

    :cond_62
    move-object v8, v1

    :goto_63
    invoke-interface {v2}, Ljava/nio/file/attribute/BasicFileAttributes;->lastModifiedTime()Ljava/nio/file/attribute/FileTime;

    move-result-object p1

    if-eqz p1, :cond_6f

    invoke-static {p1}, Lvd/u;->l(Ljava/nio/file/attribute/FileTime;)Ljava/lang/Long;

    move-result-object p1

    move-object v9, p1

    goto :goto_70

    :cond_6f
    move-object v9, v1

    :goto_70
    invoke-interface {v2}, Ljava/nio/file/attribute/BasicFileAttributes;->lastAccessTime()Ljava/nio/file/attribute/FileTime;

    move-result-object p1

    if-eqz p1, :cond_7a

    invoke-static {p1}, Lvd/u;->l(Ljava/nio/file/attribute/FileTime;)Ljava/lang/Long;

    move-result-object v1

    :cond_7a
    move-object v10, v1

    invoke-direct/range {v3 .. v10}, Lvd/k;-><init>(ZZLvd/z;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;)V

    return-object v3

    :catch_7f
    return-object v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "NioSystemFileSystem"

    return-object v0
.end method
