###### Class mg.m (mg.m)
.class public final Lmg/m;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Lmg/o;

.field public final synthetic c:Lmg/h;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lmg/h;Lmg/o;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmg/m;->a:Landroid/app/Activity;

    iput-object p5, p0, Lmg/m;->b:Lmg/o;

    iput-object p4, p0, Lmg/m;->c:Lmg/h;

    iput-object p2, p0, Lmg/m;->d:Ljava/lang/String;

    iput-object p3, p0, Lmg/m;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 12

    const/4 v1, 0x0

    :try_start_1
    new-instance v0, Lsh/a3;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f1303e5

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x6

    invoke-direct {v0, v2, v3, v1, v4}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v6, p0, Lmg/m;->a:Landroid/app/Activity;

    new-instance v5, Lmg/j;

    iget-object v10, p0, Lmg/m;->b:Lmg/o;

    iget-object v9, p0, Lmg/m;->c:Lmg/h;

    iget-object v7, p0, Lmg/m;->d:Ljava/lang/String;

    iget-object v8, p0, Lmg/m;->e:Ljava/lang/String;

    invoke-direct/range {v5 .. v10}, Lmg/j;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lmg/h;Lmg/o;)V

    invoke-virtual {v0, v6, v1, v5}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_27} :catch_28

    return-void

    :catch_28
    move-exception v0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
