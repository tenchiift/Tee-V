###### Class rg.h (rg.h)
.class public final Lrg/h;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lrg/g;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lrg/g;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrg/h;->a:Lrg/g;

    iput-object p2, p0, Lrg/h;->b:Ljava/lang/String;

    iput-object p3, p0, Lrg/h;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v4, p0, Lrg/h;->a:Lrg/g;

    :try_start_2
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lrg/g;->c()V

    invoke-virtual {v4}, Lrg/g;->b()V

    iget-object v0, v4, Log/i0;->a:Lnh/u;

    move-object v1, v0

    iget-object v0, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v1, Lnh/u;->b:Lng/e;

    iget-object v1, p0, Lrg/h;->b:Ljava/lang/String;

    iget-object v2, p0, Lrg/h;->c:Ljava/lang/String;

    const/16 v5, 0x70

    invoke-static/range {v0 .. v5}, Lrg/b;->d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lng/e;Log/i0;I)Lrg/a$b;

    move-result-object v0

    iput-object v0, v4, Lrg/g;->s:Lrg/a$b;

    iget-object v0, v4, Lrg/g;->r:Lrg/a;

    if-eqz v0, :cond_27

    invoke-virtual {v0}, Lrg/a;->x()V

    goto :goto_27

    :catch_25
    move-exception v0

    goto :goto_30

    :cond_27
    :goto_27
    iget-object v0, v4, Lrg/g;->r:Lrg/a;

    if-eqz v0, :cond_2f

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lrg/a;->B(Z)V
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2f} :catch_25

    :cond_2f
    return-void

    :goto_30
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
