###### Class wh.g (wh.g)
.class public final Lwh/g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Lsh/x;

.field public final synthetic c:Lwh/e;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lsh/x;Lwh/e;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/g;->a:Ljava/lang/String;

    iput-object p2, p0, Lwh/g;->b:Lsh/x;

    iput-object p3, p0, Lwh/g;->c:Lwh/e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Lwh/g;->c:Lwh/e;

    iget-object v1, v0, Lwh/e;->a:Landroid/app/Activity;

    const/4 v2, 0x0

    :try_start_5
    iget-object v3, p0, Lwh/g;->a:Ljava/lang/String;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_7} :catch_2e

    iget-object v4, p0, Lwh/g;->b:Lsh/x;

    if-nez v3, :cond_30

    :try_start_b
    invoke-virtual {v4}, Lsh/x;->b()V

    sget-boolean v3, Lvh/m1;->a:Z

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f130195

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lxa/j;->a:[Ljava/lang/String;

    const-wide v5, 0x3f800000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v1, v3, v2}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    invoke-virtual {v0}, Lwh/e;->b()V

    return-void

    :catch_2e
    move-exception v0

    goto :goto_40

    :cond_30
    new-instance v5, Lmg/h;

    new-instance v6, Lwh/f;

    invoke-direct {v6, v0}, Lwh/f;-><init>(Lwh/e;)V

    const/16 v0, 0xe

    invoke-direct {v5, v1, v2, v6, v0}, Lmg/h;-><init>(Landroid/app/Activity;Ljava/lang/String;Lpc/a;I)V

    invoke-virtual {v5, v1, v2, v3, v4}, Lmg/h;->c(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lsh/x;)V
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_3f} :catch_2e

    return-void

    :goto_40
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
