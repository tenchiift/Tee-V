###### Class c1.c (c1.c)
.class public final Lc1/c;
.super Lc1/a;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/net/Uri;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc1/c;->a:Landroid/content/Context;

    iput-object p2, p0, Lc1/c;->b:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final b()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lc1/c;->b:Landroid/net/Uri;

    const-string v1, "_display_name"

    iget-object v2, p0, Lc1/c;->a:Landroid/content/Context;

    invoke-static {v2, v0, v1}, Lc1/b;->b(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final c()Landroid/net/Uri;
    .registers 2

    iget-object v0, p0, Lc1/c;->b:Landroid/net/Uri;

    return-object v0
.end method

.method public final d()Z
    .registers 4

    iget-object v0, p0, Lc1/c;->b:Landroid/net/Uri;

    const-string v1, "mime_type"

    iget-object v2, p0, Lc1/c;->a:Landroid/content/Context;

    invoke-static {v2, v0, v1}, Lc1/b;->b(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "vnd.android.document/directory"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1b

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 v0, 0x1

    return v0

    :cond_1b
    :goto_1b
    const/4 v0, 0x0

    return v0
.end method

.method public final e()Z
    .registers 10

    iget-object v1, p0, Lc1/c;->b:Landroid/net/Uri;

    const-string v6, "Failed query: "

    iget-object v0, p0, Lc1/c;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :try_start_c
    const-string v2, "document_id"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    invoke-interface {v8}, Landroid/database/Cursor;->getCount()I

    move-result v0
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_1d} :catch_28
    .catchall {:try_start_c .. :try_end_1d} :catchall_26

    if-lez v0, :cond_20

    const/4 v7, 0x1

    :cond_20
    :goto_20
    check-cast v8, Landroid/database/Cursor;

    invoke-static {v8}, Lc1/b;->a(Landroid/database/Cursor;)V

    return v7

    :catchall_26
    move-exception v0

    goto :goto_3b

    :catch_28
    move-exception v0

    :try_start_29
    const-string v1, "DocumentFile"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3a
    .catchall {:try_start_29 .. :try_end_3a} :catchall_26

    goto :goto_20

    :goto_3b
    check-cast v8, Landroid/database/Cursor;

    invoke-static {v8}, Lc1/b;->a(Landroid/database/Cursor;)V

    throw v0
.end method

.method public final f()[Lc1/a;
    .registers 12

    iget-object v1, p0, Lc1/c;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget-object v0, p0, Lc1/c;->b:Landroid/net/Uri;

    invoke-static {v0}, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/provider/DocumentsContract;->buildChildDocumentsUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    const/4 v9, 0x0

    const/4 v10, 0x0

    :try_start_17
    const-string v4, "document_id"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v10

    :goto_24
    invoke-interface {v10}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_3a

    invoke-interface {v10, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_35} :catch_38
    .catchall {:try_start_17 .. :try_end_35} :catchall_36

    goto :goto_24

    :catchall_36
    move-exception v0

    goto :goto_81

    :catch_38
    move-exception v0

    goto :goto_44

    :cond_3a
    check-cast v10, Landroid/database/Cursor;

    :try_start_3c
    check-cast v10, Landroid/database/Cursor;

    invoke-static {v10}, Landroidx/appcompat/widget/z;->h(Landroid/database/Cursor;)V
    :try_end_41
    .catch Ljava/lang/RuntimeException; {:try_start_3c .. :try_end_41} :catch_42
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_41} :catch_66

    goto :goto_66

    :catch_42
    move-exception v0

    throw v0

    :goto_44
    :try_start_44
    const-string v2, "DocumentFile"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed query: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5a
    .catchall {:try_start_44 .. :try_end_5a} :catchall_36

    check-cast v10, Landroid/database/Cursor;

    if-eqz v10, :cond_66

    :try_start_5e
    check-cast v10, Landroid/database/Cursor;

    invoke-static {v10}, Landroidx/appcompat/widget/z;->h(Landroid/database/Cursor;)V
    :try_end_63
    .catch Ljava/lang/RuntimeException; {:try_start_5e .. :try_end_63} :catch_64
    .catch Ljava/lang/Exception; {:try_start_5e .. :try_end_63} :catch_66

    goto :goto_66

    :catch_64
    move-exception v0

    throw v0

    :catch_66
    :cond_66
    :goto_66
    new-array v0, v9, [Landroid/net/Uri;

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/Uri;

    array-length v2, v0

    new-array v2, v2, [Lc1/a;

    :goto_71
    array-length v3, v0

    if-ge v9, v3, :cond_80

    new-instance v3, Lc1/c;

    aget-object v4, v0, v9

    invoke-direct {v3, v1, v4}, Lc1/c;-><init>(Landroid/content/Context;Landroid/net/Uri;)V

    aput-object v3, v2, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_71

    :cond_80
    return-object v2

    :goto_81
    check-cast v10, Landroid/database/Cursor;

    if-eqz v10, :cond_8d

    :try_start_85
    check-cast v10, Landroid/database/Cursor;

    invoke-static {v10}, Landroidx/appcompat/widget/z;->h(Landroid/database/Cursor;)V
    :try_end_8a
    .catch Ljava/lang/RuntimeException; {:try_start_85 .. :try_end_8a} :catch_8b
    .catch Ljava/lang/Exception; {:try_start_85 .. :try_end_8a} :catch_8d

    goto :goto_8d

    :catch_8b
    move-exception v0

    throw v0

    :catch_8d
    :cond_8d
    :goto_8d
    throw v0
.end method
