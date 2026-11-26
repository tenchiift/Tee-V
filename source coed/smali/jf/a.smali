###### Class jf.a (jf.a)
.class public final Ljf/a;
.super Ljava/lang/Object;


# static fields
.field public static volatile a:Ljava/lang/String;


# direct methods
.method public static final a()Ljava/lang/String;
    .registers 6

    sget-object v0, Ljf/a;->a:Ljava/lang/String;

    if-nez v0, :cond_65

    const-string v0, "/proc/"

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_11

    invoke-static {}, Landroid/app/Application;->getProcessName()Ljava/lang/String;

    move-result-object v0

    goto :goto_63

    :cond_11
    :try_start_11
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/cmdline"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sget-object v0, Lxc/a;->d:Ljava/nio/charset/Charset;

    new-instance v2, Ljava/io/InputStreamReader;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
    :try_end_37
    .catchall {:try_start_11 .. :try_end_37} :catchall_61

    :try_start_37
    invoke-static {v2}, Lnc/f;->c(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_41
    if-ge v4, v1, :cond_57

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5, v3}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v5

    if-lez v5, :cond_50

    add-int/lit8 v4, v4, 0x1

    goto :goto_41

    :cond_50
    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0
    :try_end_54
    .catchall {:try_start_37 .. :try_end_54} :catchall_55

    goto :goto_57

    :catchall_55
    move-exception v0

    goto :goto_5b

    :cond_57
    :goto_57
    :try_start_57
    invoke-virtual {v2}, Ljava/io/InputStreamReader;->close()V
    :try_end_5a
    .catchall {:try_start_57 .. :try_end_5a} :catchall_61

    goto :goto_63

    :goto_5b
    :try_start_5b
    throw v0
    :try_end_5c
    .catchall {:try_start_5b .. :try_end_5c} :catchall_5c

    :catchall_5c
    move-exception v1

    :try_start_5d
    invoke-static {v2, v0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_61
    .catchall {:try_start_5d .. :try_end_61} :catchall_61

    :catchall_61
    const-string v0, "unknown"

    :goto_63
    sput-object v0, Ljf/a;->a:Ljava/lang/String;

    :cond_65
    return-object v0
.end method
