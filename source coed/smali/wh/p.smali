###### Class wh.p (wh.p)
.class public final Lwh/p;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lwh/e;


# direct methods
.method public constructor <init>(ZLwh/e;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lwh/p;->a:Z

    iput-object p2, p0, Lwh/p;->b:Lwh/e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    const/4 v0, 0x0

    :try_start_1
    iget-boolean v1, p0, Lwh/p;->a:Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_3} :catch_26

    iget-object v2, p0, Lwh/p;->b:Lwh/e;

    if-nez v1, :cond_28

    :try_start_7
    sget-boolean v1, Lvh/m1;->a:Z

    iget-object v1, v2, Lwh/e;->a:Landroid/app/Activity;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f130195

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lxa/j;->a:[Ljava/lang/String;

    const-wide v5, 0x17800000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v1, v3, v0}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    goto :goto_28

    :catch_26
    move-exception v1

    goto :goto_2c

    :cond_28
    :goto_28
    invoke-virtual {v2}, Lwh/e;->b()V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_2b} :catch_26

    return-void

    :goto_2c
    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
