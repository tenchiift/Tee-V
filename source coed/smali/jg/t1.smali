###### Class jg.t1 (jg.t1)
.class public final Ljg/t1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/i;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/i;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/t1;->a:Lstudio/scillarium/ottnavigator/i;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget-object v0, p0, Ljg/t1;->a:Lstudio/scillarium/ottnavigator/i;

    const/4 v1, 0x0

    :try_start_3
    sget-object v2, Log/l;->a:Lcc/n;

    new-instance v2, Log/l$i;

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/i;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Log/l$i;-><init>(Landroid/app/Activity;Z)V

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/i;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v3, :cond_15

    move-object v4, v3

    goto :goto_16

    :cond_15
    move-object v4, v1

    :goto_16
    iget-object v4, v4, Lstudio/scillarium/ottnavigator/f$a;->a:Ljava/lang/String;

    iput-object v4, v2, Log/l$i;->d:Ljava/lang/String;

    if-eqz v3, :cond_1d

    goto :goto_1e

    :cond_1d
    move-object v3, v1

    :goto_1e
    iget-object v3, v3, Lstudio/scillarium/ottnavigator/f$a;->b:Ljava/lang/String;

    invoke-virtual {v2, v3}, Log/l$i;->a(Ljava/lang/String;)V

    const/4 v3, 0x2

    invoke-static {v2, v3}, Log/l;->a(Log/l$i;I)Z

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/i;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_2c} :catch_2d

    return-void

    :catch_2d
    move-exception v0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
