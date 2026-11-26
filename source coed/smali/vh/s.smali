###### Class vh.s (vh.s)
.class public final Lvh/s;
.super Ljava/lang/Object;


# direct methods
.method public static a()Ljava/util/List;
    .registers 5

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    :try_start_5
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    sget-object v2, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v2}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-static {v2, v0}, Lvh/s;->b(Ljava/io/File;Ljava/util/LinkedHashSet;)V

    sget-object v2, Landroid/os/Environment;->DIRECTORY_DOCUMENTS:Ljava/lang/String;

    invoke-static {v2}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-static {v2, v0}, Lvh/s;->b(Ljava/io/File;Ljava/util/LinkedHashSet;)V

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_2f

    sget-object v4, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v1, v4}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    invoke-static {v4, v0}, Lvh/s;->b(Ljava/io/File;Ljava/util/LinkedHashSet;)V

    goto :goto_2f

    :catch_2d
    move-exception v1

    goto :goto_45

    :cond_2f
    :goto_2f
    if-lt v2, v3, :cond_3a

    sget-object v4, Landroid/os/Environment;->DIRECTORY_DOCUMENTS:Ljava/lang/String;

    invoke-virtual {v1, v4}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1, v0}, Lvh/s;->b(Ljava/io/File;Ljava/util/LinkedHashSet;)V

    :cond_3a
    if-lt v2, v3, :cond_3d

    goto :goto_49

    :cond_3d
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-static {v1, v0}, Lvh/s;->b(Ljava/io/File;Ljava/util/LinkedHashSet;)V
    :try_end_44
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_44} :catch_2d

    goto :goto_49

    :goto_45
    const/4 v2, 0x0

    invoke-static {v1, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_49
    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static b(Ljava/io/File;Ljava/util/LinkedHashSet;)V
    .registers 3

    if-nez p0, :cond_3

    goto :goto_c

    :cond_3
    :try_start_3
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-interface {p1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_c} :catch_c

    :catch_c
    :cond_c
    :goto_c
    return-void
.end method
