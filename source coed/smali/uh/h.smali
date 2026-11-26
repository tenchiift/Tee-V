###### Class uh.h (uh.h)
.class public final Luh/h;
.super Ljava/lang/Object;


# direct methods
.method public static a(Lng/e;JJ)Ljava/util/List;
    .registers 17

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v1

    const/4 v2, 0x6

    const/16 v3, 0x3e8

    if-nez v1, :cond_66

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    const/4 v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v6

    sub-long/2addr v4, v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v6, v8

    const/16 v1, 0xa

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v8

    add-long/2addr v8, v6

    cmp-long v1, p1, v8

    if-gtz v1, :cond_42

    cmp-long v1, v4, p1

    if-gtz v1, :cond_42

    goto :goto_66

    :cond_42
    new-instance v1, Lng/h;

    const v4, 0x7f1301de

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    int-to-long v5, v3

    div-long v7, p1, v5

    long-to-int v3, v7

    invoke-static {v0}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v7

    add-long/2addr v7, p1

    div-long/2addr v7, v5

    long-to-int p1, v7

    iget-object p0, p0, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v1, v3, v4, p1, p0}, Lng/h;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    iput v2, v1, Lng/h;->g:I

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_66
    :goto_66
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->f:Lah/v0;

    const/4 v11, 0x0

    move-object v6, p0

    move-wide v7, p1

    move-wide v9, p3

    invoke-virtual/range {v4 .. v11}, Lah/v0;->k(Ljava/util/Collection;Lng/e;JJZ)V

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a1

    new-instance v1, Lng/h;

    const v4, 0x7f1303a2

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    int-to-long v7, v3

    div-long v9, p1, v7

    long-to-int v3, v9

    invoke-static {v0}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v9

    add-long/2addr v9, p1

    div-long/2addr v9, v7

    long-to-int p1, v9

    iget-object p0, p0, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v1, v3, v4, p1, p0}, Lng/h;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    iput v2, v1, Lng/h;->g:I

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_a1
    return-object v5
.end method
