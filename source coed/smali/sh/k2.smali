###### Class sh.k2 (sh.k2)
.class public final Lsh/k2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lsh/h2;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Lng/e;


# direct methods
.method public constructor <init>(Lsh/h2;Ljava/lang/String;Lng/e;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/k2;->a:Lsh/h2;

    iput-object p2, p0, Lsh/k2;->b:Ljava/lang/String;

    iput-object p3, p0, Lsh/k2;->c:Lng/e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Lsh/k2;->a:Lsh/h2;

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, v0, Lsh/h2;->h:Ltg/b;

    if-nez v2, :cond_4d

    iget-object v2, v0, Lsh/h2;->g:Lsh/h2$a;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_17

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    if-nez v2, :cond_19

    const-wide v4, 0x805a00000000L

    :try_start_12
    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v1

    goto :goto_19

    :catch_17
    move-exception v0

    goto :goto_60

    :cond_19
    :goto_19
    iget-object v2, v2, Lsh/h2$a;->a:Landroidx/fragment/app/FragmentActivity;

    new-instance v4, Ltg/b;

    const/4 v5, 0x1

    invoke-direct {v4, v2, v5}, Ltg/b;-><init>(Landroid/content/Context;Z)V

    new-instance v2, Lsh/j2;

    invoke-direct {v2, v0}, Lsh/j2;-><init>(Lsh/h2;)V

    iput-object v2, v4, Ltg/h;->g:Lsh/j2;

    const/4 v2, 0x0

    iput-boolean v2, v4, Ltg/h;->e:Z

    iget-object v2, v0, Lsh/h2;->g:Lsh/h2$a;

    if-nez v2, :cond_38

    const-wide v5, 0x805c00000000L

    invoke-static {v5, v6, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v1

    :cond_38
    iget-object v2, v2, Lsh/h2$a;->j:Landroid/view/SurfaceView;

    if-eqz v2, :cond_3d

    goto :goto_46

    :cond_3d
    const-wide v5, 0x822600000000L

    invoke-static {v5, v6, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v1

    :goto_46
    iput-object v2, v4, Ltg/h;->c:Landroid/view/SurfaceView;

    invoke-virtual {v4}, Ltg/b;->a()V

    iput-object v4, v0, Lsh/h2;->h:Ltg/b;

    :cond_4d
    iget-object v2, v0, Lsh/h2;->h:Ltg/b;

    if-eqz v2, :cond_54

    invoke-virtual {v2}, Ltg/b;->j()V

    :cond_54
    iget-object v0, v0, Lsh/h2;->h:Ltg/b;

    if-eqz v0, :cond_5f

    iget-object v2, p0, Lsh/k2;->b:Ljava/lang/String;

    iget-object v3, p0, Lsh/k2;->c:Lng/e;

    invoke-virtual {v0, v2, v3}, Ltg/b;->i(Ljava/lang/String;Lng/e;)V
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_5f} :catch_17

    :cond_5f
    return-void

    :goto_60
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
