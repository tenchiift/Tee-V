###### Class lh.b (lh.b)
.class public abstract Llh/b;
.super Landroidx/fragment/app/c;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroidx/fragment/app/c;-><init>()V

    return-void
.end method


# virtual methods
.method public C()V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->E:Z

    const-string v0, "pause_frg"

    invoke-virtual {p0}, Llh/b;->P()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Log/b0;->m(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public D()V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->E:Z

    invoke-virtual {p0}, Llh/b;->Q()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    :cond_10
    const-string v0, "resume_frg"

    invoke-virtual {p0}, Llh/b;->P()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Log/b0;->m(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public abstract P()Ljava/lang/String;
.end method

.method public Q()Z
    .registers 2

    instance-of v0, p0, Lstudio/scillarium/ottnavigator/c;

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public R()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public S()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public x(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    invoke-virtual {p0}, Llh/b;->R()I

    move-result p3

    if-eqz p3, :cond_10

    invoke-virtual {p0}, Llh/b;->R()I

    move-result p3

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_10
    const/4 p1, 0x0

    return-object p1
.end method
