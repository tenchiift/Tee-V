###### Class sh.r (sh.r)
.class public final Lsh/r;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lng/h;

.field public final b:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Lng/h;Landroid/app/Activity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/r;->a:Lng/h;

    iput-object p2, p0, Lsh/r;->b:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 21

    move-object/from16 v0, p0

    new-instance v1, Lsh/h;

    iget-object v2, v0, Lsh/r;->a:Lng/h;

    invoke-virtual {v2}, Lng/h;->r()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-direct {v1, v2, v4, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v2, v0, Lsh/r;->a:Lng/h;

    invoke-virtual {v2}, Lng/h;->u()J

    move-result-wide v2

    invoke-static {v2, v3}, Lvh/j1;->c(J)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lsh/r;->a:Lng/h;

    invoke-virtual {v3}, Lng/h;->u()J

    move-result-wide v5

    sget-boolean v3, Lvh/j1;->a:Z

    invoke-static {v5, v6, v3}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v3

    iget-object v5, v0, Lsh/r;->a:Lng/h;

    invoke-virtual {v5}, Lng/h;->v()J

    move-result-wide v5

    sget-boolean v7, Lvh/j1;->a:Z

    invoke-static {v5, v6, v7}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v5

    const-string v6, " "

    const-string v7, "-"

    invoke-static {v2, v6, v3, v7, v5}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v1, v2, v4, v3}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    iget-object v2, v0, Lsh/r;->a:Lng/h;

    invoke-virtual {v2}, Lng/h;->v()J

    move-result-wide v2

    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    const/16 v6, 0xd

    cmp-long v7, v2, v4

    if-lez v7, :cond_f2

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->g:Lah/q5;

    iget-object v3, v0, Lsh/r;->a:Lng/h;

    invoke-virtual {v3}, Lng/h;->A()Lfg/c;

    move-result-object v3

    invoke-virtual {v2, v3}, Lah/q5;->f(Lfg/c;)Z

    move-result v2

    const v3, 0x7f1301ed

    if-eqz v2, :cond_a6

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v12, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-instance v3, Ldh/g;

    const/16 v4, 0xc

    invoke-direct {v3, v0, v4}, Ldh/g;-><init>(Ljava/lang/Object;I)V

    const v18, 0xfbfe

    move-object/from16 v17, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v7, 0xd

    const/4 v6, 0x0

    const/16 v8, 0xd

    const/4 v7, 0x0

    const/16 v9, 0xd

    const/4 v8, 0x0

    const/16 v10, 0xd

    const/4 v9, 0x0

    const/16 v11, 0xd

    const/4 v10, 0x0

    const/16 v13, 0xd

    const/4 v11, 0x0

    const/16 v14, 0xd

    const/4 v13, 0x0

    const/16 v15, 0xd

    const/4 v14, 0x0

    const/16 v16, 0xd

    const/4 v15, 0x0

    const/16 v19, 0xd

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_f2

    :cond_a6
    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v12, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v3, Ldh/h;

    const/16 v4, 0xd

    invoke-direct {v3, v0, v4}, Ldh/h;-><init>(Ljava/lang/Object;I)V

    const v18, 0xfbfe

    move-object/from16 v17, v3

    const/4 v3, 0x0

    const/16 v15, 0xd

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0xd

    const/4 v15, 0x0

    const/16 v19, 0xd

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v2, 0x7f1301ee

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ldh/i;

    const/16 v4, 0xb

    invoke-direct {v3, v0, v4}, Ldh/i;-><init>(Ljava/lang/Object;I)V

    const v18, 0xfbee

    move-object/from16 v17, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x1

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_f2
    :goto_f2
    sget-object v2, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->f()Z

    move-result v2

    if-eqz v2, :cond_12a

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f1301f0

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x348

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v3, Lah/p1;

    const/16 v15, 0xd

    invoke-direct {v3, v0, v15}, Lah/p1;-><init>(Ljava/lang/Object;I)V

    const v18, 0xffbe

    move-object/from16 v17, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_12a
    invoke-static {}, Log/a0;->f()Z

    move-result v2

    if-eqz v2, :cond_164

    sget-boolean v2, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-nez v2, :cond_164

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f1304cb

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x68c

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v3, Lah/q1;

    const/16 v4, 0x8

    invoke-direct {v3, v0, v4}, Lah/q1;-><init>(Ljava/lang/Object;I)V

    const v18, 0xffae

    move-object/from16 v17, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_164
    iget-object v2, v0, Lsh/r;->b:Landroid/app/Activity;

    invoke-virtual {v1, v2}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method
