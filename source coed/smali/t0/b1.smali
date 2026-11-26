###### Class t0.b1 (t0.b1)
.class public Lt0/b1;
.super Lt0/a1;


# virtual methods
.method public final e(Z)V
    .registers 4

    const/16 v0, 0x2000

    if-eqz p1, :cond_1d

    const/high16 p1, 0x4000000

    iget-object v1, p0, Lt0/a1;->a:Landroid/view/Window;

    invoke-virtual {v1, p1}, Landroid/view/Window;->clearFlags(I)V

    const/high16 p1, -0x80000000

    invoke-virtual {v1, p1}, Landroid/view/Window;->addFlags(I)V

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void

    :cond_1d
    invoke-virtual {p0, v0}, Lt0/a1;->f(I)V

    return-void
.end method
