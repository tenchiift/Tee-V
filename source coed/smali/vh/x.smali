###### Class vh.x (vh.x)
.class public final Lvh/x;
.super Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static a(Lkg/k;Lsh/x;)Lcc/r;
    .registers 18

    move-object/from16 v1, p0

    const-string v0, "_size"

    const-string v2, "_display_name"

    const-string v3, "_id"

    :try_start_8
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    filled-new-array {v3, v2, v0}, [Ljava/lang/String;

    move-result-object v8

    const-string v11, "_display_name ASC"

    iget-object v6, v1, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    sget-object v7, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v6 .. v11}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    if-eqz v6, :cond_89

    check-cast v6, Ljava/io/Closeable;
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_25} :catch_80

    :try_start_25
    move-object v7, v6

    check-cast v7, Landroid/database/Cursor;

    invoke-interface {v7, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v7, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v7, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    :cond_34
    :goto_34
    invoke-interface {v7}, Landroid/database/Cursor;->moveToNext()Z

    move-result v8

    if-eqz v8, :cond_7a

    invoke-interface {v7, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    invoke-interface {v7, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v7, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11

    const-string v13, ""

    const/16 v14, 0x2e

    invoke-static {v14, v10, v13}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    sget-object v14, Lvg/z;->c:Ljava/util/List;

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v4, "."

    invoke-direct {v15, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v14, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_34

    sget-object v4, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-static {v4, v8, v9}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v4

    new-instance v8, Lcc/o;

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-direct {v8, v10, v4, v9}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_34

    :catchall_77
    move-exception v0

    move-object v2, v0

    goto :goto_83

    :cond_7a
    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_7c
    .catchall {:try_start_25 .. :try_end_7c} :catchall_77

    :try_start_7c
    invoke-interface {v6}, Ljava/io/Closeable;->close()V
    :try_end_7f
    .catch Ljava/lang/Exception; {:try_start_7c .. :try_end_7f} :catch_80

    goto :goto_89

    :catch_80
    move-exception v0

    const/4 v2, 0x0

    goto :goto_c5

    :goto_83
    :try_start_83
    throw v2
    :try_end_84
    .catchall {:try_start_83 .. :try_end_84} :catchall_84

    :catchall_84
    move-exception v0

    :try_start_85
    invoke-static {v6, v2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_89
    :goto_89
    invoke-virtual/range {p1 .. p1}, Lsh/x;->b()V

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, v1, Lkg/k;->a:Landroid/app/Activity;

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    if-eqz v0, :cond_a1

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    goto :goto_a2

    :cond_a1
    const/4 v4, 0x0

    :goto_a2
    new-instance v0, Lvh/w;

    invoke-direct {v0, v4, v5, v1}, Lvh/w;-><init>(Ljava/lang/ref/WeakReference;Ljava/util/ArrayList;Lkg/k;)V

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gtz v6, :cond_b9

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_d7

    :cond_b9
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_c4
    .catch Ljava/lang/Exception; {:try_start_85 .. :try_end_c4} :catch_80

    goto :goto_d7

    :goto_c5
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lsh/x;->b()V

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v1, Lkg/k;->a:Landroid/app/Activity;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v1, 0x7f130195

    invoke-static {v1, v0, v2}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    :goto_d7
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

.method public static final b(Lkg/k;Ljava/util/ArrayList;)V
    .registers 22

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    new-instance v2, Lsh/h;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f13047e

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lkg/x;

    const/4 v5, 0x1

    invoke-direct {v4, v1, v5}, Lkg/x;-><init>(Lkg/k;I)V

    const/4 v5, 0x4

    invoke-direct {v2, v3, v4, v5}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v3, 0x7f1300b4

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lah/l4;

    const/16 v5, 0x8

    invoke-direct {v4, v5, v1, v0}, Lah/l4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v19, 0xfffe

    move-object/from16 v18, v4

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v6, v2

    new-instance v2, Lah/k0;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Lah/k0;-><init>(I)V

    invoke-static {v0, v2}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_75
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c9

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcc/o;

    iget-object v2, v0, Lcc/o;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v3, v0, Lcc/o;->b:Ljava/lang/Object;

    check-cast v3, Landroid/net/Uri;

    iget-object v0, v0, Lcc/o;->c:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    const/16 v0, 0x400

    int-to-long v7, v0

    div-long v7, v4, v7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, "KB"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v0, Lvh/u;

    invoke-direct/range {v0 .. v5}, Lvh/u;-><init>(Lkg/k;Ljava/lang/String;Landroid/net/Uri;J)V

    move-object v1, v2

    const v17, 0xfffc

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v2, v6

    const/4 v6, 0x0

    move-object/from16 v16, v0

    move-object v0, v2

    move-object v2, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v0 .. v17}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v1, p0

    move-object v6, v0

    goto :goto_75

    :cond_c9
    move-object v0, v6

    iget-object v1, v1, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

###### Class vh.u (vh.u)
.class public final synthetic Lvh/u;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lkg/k;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Landroid/net/Uri;

.field public final synthetic d:J


# direct methods
.method public synthetic constructor <init>(Lkg/k;Ljava/lang/String;Landroid/net/Uri;J)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/u;->a:Lkg/k;

    iput-object p2, p0, Lvh/u;->b:Ljava/lang/String;

    iput-object p3, p0, Lvh/u;->c:Landroid/net/Uri;

    iput-wide p4, p0, Lvh/u;->d:J

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    new-instance v0, Lcc/o;

    iget-wide v1, p0, Lvh/u;->d:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-object v2, p0, Lvh/u;->b:Ljava/lang/String;

    iget-object v3, p0, Lvh/u;->c:Landroid/net/Uri;

    invoke-direct {v0, v2, v3, v1}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lsh/x;

    iget-object v2, p0, Lvh/u;->a:Lkg/k;

    iget-object v3, v2, Lkg/k;->a:Landroid/app/Activity;

    invoke-direct {v1, v3}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v3, Loh/r;

    const/4 v4, 0x4

    invoke-direct {v3, v0, v1, v2, v4}, Loh/r;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v3}, Lag/g0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
