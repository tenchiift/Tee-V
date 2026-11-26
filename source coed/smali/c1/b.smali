###### Class c1.b (c1.b)
.class public final Lc1/b;
.super Ljava/lang/Object;


# direct methods
.method public static a(Landroid/database/Cursor;)V
    .registers 1

    if-eqz p0, :cond_a

    :try_start_2
    check-cast p0, Landroid/database/Cursor;

    invoke-static {p0}, Landroidx/appcompat/widget/z;->h(Landroid/database/Cursor;)V
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_7} :catch_8
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_7} :catch_a

    return-void

    :catch_8
    move-exception p0

    throw p0

    :catch_a
    :cond_a
    return-void
.end method

.method public static b(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    const-string v1, "Failed query: "

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 p0, 0x0

    :try_start_7
    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v3, p1

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_13} :catch_36
    .catchall {:try_start_7 .. :try_end_13} :catchall_30

    :try_start_13
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p2

    if-eqz p2, :cond_24

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-nez v0, :cond_24

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_24} :catch_2d
    .catchall {:try_start_13 .. :try_end_24} :catchall_2a

    :cond_24
    :goto_24
    check-cast p1, Landroid/database/Cursor;

    invoke-static {p1}, Lc1/b;->a(Landroid/database/Cursor;)V

    return-object p0

    :catchall_2a
    move-exception v0

    move-object p0, v0

    goto :goto_4b

    :catch_2d
    move-exception v0

    move-object p2, v0

    goto :goto_39

    :catchall_30
    move-exception v0

    move-object p1, v0

    move-object v8, p1

    move-object p1, p0

    move-object p0, v8

    goto :goto_4b

    :catch_36
    move-exception v0

    move-object p2, v0

    move-object p1, p0

    :goto_39
    :try_start_39
    const-string v0, "DocumentFile"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4a
    .catchall {:try_start_39 .. :try_end_4a} :catchall_2a

    goto :goto_24

    :goto_4b
    check-cast p1, Landroid/database/Cursor;

    invoke-static {p1}, Lc1/b;->a(Landroid/database/Cursor;)V

    throw p0
.end method
