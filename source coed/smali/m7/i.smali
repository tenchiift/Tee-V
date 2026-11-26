###### Class m7.i (m7.i)
.class public final Lm7/i;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lm7/b;


# direct methods
.method public constructor <init>(Lm7/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm7/i;->a:Lm7/b;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 6

    iget-object p1, p0, Lm7/i;->a:Lm7/b;

    iget-object v0, p1, Lm7/b;->a:Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;

    invoke-virtual {p1}, Lm7/b;->p()Lk7/d;

    move-result-object p1

    if-eqz p1, :cond_49

    invoke-virtual {p1}, Lk7/d;->j()Z

    move-result p1

    if-nez p1, :cond_11

    goto :goto_49

    :cond_11
    invoke-static {v0}, Landroidx/mediarouter/media/x;->e(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_18

    goto :goto_49

    :cond_18
    new-instance p1, Lk7/e;

    invoke-direct {p1}, Lk7/e;-><init>()V

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->g()Lj1/p;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Landroidx/fragment/app/a;

    invoke-direct {v2, v1}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/FragmentManager;)V

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->g()Lj1/p;

    move-result-object v0

    const-string v1, "TRACKS_CHOOSER_DIALOG_TAG"

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->E(Ljava/lang/String;)Landroidx/fragment/app/c;

    move-result-object v0

    if-eqz v0, :cond_38

    invoke-virtual {v2, v0}, Landroidx/fragment/app/a;->h(Landroidx/fragment/app/c;)Landroidx/fragment/app/a;

    :cond_38
    const/4 v0, 0x0

    iput-boolean v0, p1, Lj1/a;->i0:Z

    const/4 v3, 0x1

    iput-boolean v3, p1, Lj1/a;->j0:Z

    invoke-virtual {v2, v0, p1, v1, v3}, Landroidx/fragment/app/a;->c(ILandroidx/fragment/app/c;Ljava/lang/String;I)V

    iput-boolean v0, p1, Lj1/a;->h0:Z

    invoke-virtual {v2, v0}, Landroidx/fragment/app/a;->f(Z)I

    move-result v0

    iput v0, p1, Lj1/a;->d0:I

    :cond_49
    :goto_49
    return-void
.end method
