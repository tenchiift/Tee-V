###### Class vd.t (vd.t)
.class public Lvd/t;
.super Lvd/l;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lvd/l;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lvd/z;)Lvd/g0;
    .registers 4

    invoke-virtual {p1}, Lvd/z;->toFile()Ljava/io/File;

    move-result-object p1

    sget-object v0, Lvd/w;->a:Ljava/util/logging/Logger;

    new-instance v0, Ljava/io/FileOutputStream;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    new-instance p1, Lvd/y;

    new-instance v1, Lvd/j0;

    invoke-direct {v1}, Lvd/j0;-><init>()V

    invoke-direct {p1, v0, v1}, Lvd/y;-><init>(Ljava/io/OutputStream;Lvd/j0;)V

    return-object p1
.end method

.method public b(Lvd/z;Lvd/z;)V
    .registers 6

    invoke-virtual {p1}, Lvd/z;->toFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p2}, Lvd/z;->toFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_f

    return-void

    :cond_f
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "failed to move "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " to "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final c(Lvd/z;)V
    .registers 5

    invoke-virtual {p1}, Lvd/z;->toFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    move-result v0

    if-nez v0, :cond_2a

    invoke-virtual {p0, p1}, Lvd/t;->h(Lvd/z;)Lvd/k;

    move-result-object v0

    if-eqz v0, :cond_16

    iget-boolean v0, v0, Lvd/k;->b:Z

    const/4 v1, 0x1

    if-ne v0, v1, :cond_16

    goto :goto_2a

    :cond_16
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "failed to create directory: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2a
    :goto_2a
    return-void
.end method

.method public final d(Lvd/z;)V
    .registers 5

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-nez v0, :cond_2c

    invoke-virtual {p1}, Lvd/z;->toFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v1

    if-nez v1, :cond_2b

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_17

    goto :goto_2b

    :cond_17
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "failed to delete "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2b
    :goto_2b
    return-void

    :cond_2c
    new-instance p1, Ljava/io/InterruptedIOException;

    const-string v0, "interrupted"

    invoke-direct {p1, v0}, Ljava/io/InterruptedIOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final f(Lvd/z;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lvd/z;",
            ")",
            "Ljava/util/List<",
            "Lvd/z;",
            ">;"
        }
    .end annotation

    invoke-virtual {p1}, Lvd/z;->toFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_38

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_24

    new-instance v0, Ljava/io/FileNotFoundException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "no such file: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_24
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "failed to list "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    array-length v2, v1

    const/4 v3, 0x0

    :goto_3f
    if-ge v3, v2, :cond_4d

    aget-object v4, v1, v3

    invoke-virtual {p1, v4}, Lvd/z;->d(Ljava/lang/String;)Lvd/z;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_3f

    :cond_4d
    invoke-static {v0}, Ldc/p;->R(Ljava/util/List;)V

    return-object v0
.end method

.method public h(Lvd/z;)Lvd/k;
    .registers 11

    invoke-virtual {p1}, Lvd/z;->toFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v1

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v5

    if-nez v1, :cond_2a

    if-nez v2, :cond_2a

    const-wide/16 v7, 0x0

    cmp-long v0, v3, v7

    if-nez v0, :cond_2a

    cmp-long v0, v5, v7

    if-nez v0, :cond_2a

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_2a

    const/4 p1, 0x0

    return-object p1

    :cond_2a
    new-instance v0, Lvd/k;

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v4, p1

    invoke-direct/range {v0 .. v7}, Lvd/k;-><init>(ZZLvd/z;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;)V

    return-object v0
.end method

.method public final i(Lvd/z;)Lvd/j;
    .registers 5

    new-instance v0, Lvd/s;

    new-instance v1, Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Lvd/z;->toFile()Ljava/io/File;

    move-result-object p1

    const-string v2, "r"

    invoke-direct {v1, p1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lvd/s;-><init>(Ljava/io/RandomAccessFile;)V

    return-object v0
.end method

.method public final j(Lvd/z;)Lvd/g0;
    .registers 4

    invoke-virtual {p1}, Lvd/z;->toFile()Ljava/io/File;

    move-result-object p1

    sget-object v0, Lvd/w;->a:Ljava/util/logging/Logger;

    new-instance v0, Ljava/io/FileOutputStream;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    new-instance p1, Lvd/y;

    new-instance v1, Lvd/j0;

    invoke-direct {v1}, Lvd/j0;-><init>()V

    invoke-direct {p1, v0, v1}, Lvd/y;-><init>(Ljava/io/OutputStream;Lvd/j0;)V

    return-object p1
.end method

.method public final k(Lvd/z;)Lvd/i0;
    .registers 4

    invoke-virtual {p1}, Lvd/z;->toFile()Ljava/io/File;

    move-result-object p1

    sget-object v0, Lvd/w;->a:Ljava/util/logging/Logger;

    new-instance v0, Lvd/r;

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sget-object p1, Lvd/j0;->NONE:Lvd/j0;

    invoke-direct {v0, v1, p1}, Lvd/r;-><init>(Ljava/io/InputStream;Lvd/j0;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "JvmSystemFileSystem"

    return-object v0
.end method
