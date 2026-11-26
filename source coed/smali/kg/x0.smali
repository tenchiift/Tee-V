###### Class kg.x0 (kg.x0)
.class public final Lkg/x0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lkg/k;

.field public final synthetic b:Lkg/z0;


# direct methods
.method public constructor <init>(Lkg/k;Lkg/z0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/x0;->a:Lkg/k;

    iput-object p2, p0, Lkg/x0;->b:Lkg/z0;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lkg/x0;->a:Lkg/k;

    iget-object v2, p0, Lkg/x0;->b:Lkg/z0;

    new-instance v3, Lsh/a3;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f13006d

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/16 v6, 0xe

    invoke-direct {v3, v4, v5, v0, v6}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v4, v1, Lkg/k;->a:Landroid/app/Activity;

    new-instance v5, Lag/j;

    const/4 v6, 0x1

    invoke-direct {v5, v6, v2, v1}, Lag/j;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3, v4, v0, v5}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_25} :catch_26

    return-void

    :catch_26
    move-exception v1

    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
