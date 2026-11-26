###### Class wh.r (wh.r)
.class public final Lwh/r;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lwh/e;


# direct methods
.method public constructor <init>(Lwh/e;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/r;->a:Lwh/e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Lwh/r;->a:Lwh/e;

    const/4 v1, 0x0

    :try_start_3
    sget-boolean v2, Lvh/m1;->a:Z

    iget-object v2, v0, Lwh/e;->a:Landroid/app/Activity;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f130195

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lxa/j;->a:[Ljava/lang/String;

    const-wide v5, 0x46800000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v2, v3, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    invoke-virtual {v0}, Lwh/e;->b()V
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_24} :catch_25

    return-void

    :catch_25
    move-exception v0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
