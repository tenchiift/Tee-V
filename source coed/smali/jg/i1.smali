###### Class jg.i1 (jg.i1)
.class public final Ljg/i1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljg/j1;

.field public final synthetic b:Landroidx/fragment/app/FragmentActivity;

.field public final synthetic c:Lng/e;

.field public final synthetic d:Lng/c;


# direct methods
.method public constructor <init>(Ljg/j1;Landroidx/fragment/app/FragmentActivity;Lng/e;Lng/c;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/i1;->a:Ljg/j1;

    iput-object p2, p0, Ljg/i1;->b:Landroidx/fragment/app/FragmentActivity;

    iput-object p3, p0, Ljg/i1;->c:Lng/e;

    iput-object p4, p0, Ljg/i1;->d:Lng/c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v0, p0, Ljg/i1;->a:Ljg/j1;

    :try_start_2
    iget-object v1, v0, Ljg/j1;->Y:Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-eqz v1, :cond_d

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_d

    :catch_b
    move-exception v0

    goto :goto_5a

    :cond_d
    :goto_d
    iget-object v1, v0, Ljg/j1;->a0:Ltg/h;

    if-nez v1, :cond_52

    iget-object v1, v0, Ljg/j1;->Z:Landroid/view/SurfaceView;

    sget-object v3, Lkg/g3;->s4:Lkg/g3;

    invoke-virtual {v3}, Lkg/g3;->p()I

    move-result v3
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_19} :catch_b

    const/4 v4, 0x1

    iget-object v5, p0, Ljg/i1;->b:Landroidx/fragment/app/FragmentActivity;

    if-eq v3, v4, :cond_35

    const/4 v4, 0x3

    if-eq v3, v4, :cond_2f

    const/4 v4, 0x6

    if-eq v3, v4, :cond_29

    :try_start_24
    invoke-static {v5}, Ltg/h$a;->a(Landroid/content/Context;)Ltg/b;

    move-result-object v3

    goto :goto_41

    :cond_29
    new-instance v3, Ltg/a;

    invoke-direct {v3, v5}, Ltg/h;-><init>(Landroid/content/Context;)V

    goto :goto_41

    :cond_2f
    new-instance v3, Ltg/f;

    invoke-direct {v3, v5}, Ltg/h;-><init>(Landroid/content/Context;)V

    goto :goto_41

    :cond_35
    sget-object v3, Lkg/g3;->x3:Lkg/g3;

    invoke-virtual {v3, v4}, Lkg/g3;->l(Z)Z

    move-result v3

    new-instance v4, Ltg/b;

    invoke-direct {v4, v5, v3}, Ltg/b;-><init>(Landroid/content/Context;Z)V

    move-object v3, v4

    :goto_41
    new-instance v4, Ljg/h1;

    const/4 v5, 0x0

    invoke-direct {v4, v0, v5}, Ljg/h1;-><init>(Ljava/lang/Object;I)V

    iput-object v4, v3, Ltg/h;->b:Lpc/a;

    iput-object v1, v3, Ltg/h;->c:Landroid/view/SurfaceView;

    invoke-virtual {v3}, Ltg/h;->a()V

    iput-boolean v2, v3, Ltg/h;->e:Z

    iput-object v3, v0, Ljg/j1;->a0:Ltg/h;

    :cond_52
    iget-object v1, p0, Ljg/i1;->c:Lng/e;

    iget-object v2, p0, Ljg/i1;->d:Lng/c;

    invoke-virtual {v0, v2, v1}, Ljg/j1;->T(Lng/c;Lng/e;)V
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_59} :catch_b

    return-void

    :goto_5a
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
