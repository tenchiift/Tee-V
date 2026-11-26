###### Class ah.n (ah.n)
.class public final synthetic Lah/n;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(ZLjava/lang/Runnable;Lah/p;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lah/n;->a:Z

    iput-object p2, p0, Lah/n;->b:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    iget-boolean v0, p0, Lah/n;->a:Z

    iget-object v1, p0, Lah/n;->b:Ljava/lang/Runnable;

    if-eqz v0, :cond_29

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/b;->i()Lag/c;

    move-result-object v2

    iget v2, v2, Lag/c;->a:I

    if-lez v2, :cond_15

    goto :goto_29

    :cond_15
    sget-object v2, Lag/g0;->c:Lcc/n;

    sget-wide v2, Lstudio/scillarium/ottnavigator/a;->a:J

    const/16 v4, 0x1388

    int-to-long v4, v4

    add-long/2addr v2, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    cmp-long v6, v2, v4

    if-gez v6, :cond_29

    return-void

    :cond_29
    :goto_29
    if-eqz v0, :cond_3a

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-static {v0}, Lag/p;->b(Lstudio/scillarium/ottnavigator/b;)Z

    move-result v0

    if-eqz v0, :cond_3a

    sget-object v0, Lag/g0;->c:Lcc/n;

    return-void

    :cond_3a
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
