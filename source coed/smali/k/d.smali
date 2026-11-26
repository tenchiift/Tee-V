###### Class k.d (k.d)
.class public Lk/d;
.super Lk/b;


# instance fields
.field public n:Lk/d$a;

.field public o:Z


# virtual methods
.method public final applyTheme(Landroid/content/res/Resources$Theme;)V
    .registers 2

    invoke-super {p0, p1}, Lk/b;->applyTheme(Landroid/content/res/Resources$Theme;)V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object p1

    invoke-virtual {p0, p1}, Lk/d;->onStateChange([I)Z

    return-void
.end method

.method public e(Lk/b$c;)V
    .registers 3

    iput-object p1, p0, Lk/b;->a:Lk/b$c;

    iget v0, p0, Lk/b;->g:I

    if-ltz v0, :cond_11

    invoke-virtual {p1, v0}, Lk/b$c;->d(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_11

    invoke-virtual {p0, v0}, Lk/b;->c(Landroid/graphics/drawable/Drawable;)V

    :cond_11
    const/4 v0, 0x0

    iput-object v0, p0, Lk/b;->d:Landroid/graphics/drawable/Drawable;

    instance-of v0, p1, Lk/d$a;

    if-eqz v0, :cond_1c

    check-cast p1, Lk/d$a;

    iput-object p1, p0, Lk/d;->n:Lk/d$a;

    :cond_1c
    return-void
.end method

.method public isStateful()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public mutate()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-boolean v0, p0, Lk/d;->o:Z

    if-nez v0, :cond_f

    invoke-super {p0}, Lk/b;->mutate()Landroid/graphics/drawable/Drawable;

    iget-object v0, p0, Lk/d;->n:Lk/d$a;

    invoke-virtual {v0}, Lk/d$a;->e()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lk/d;->o:Z

    :cond_f
    return-object p0
.end method

.method public onStateChange([I)Z
    .registers 2

    const/4 p0, 0x0

    throw p0
.end method

###### Class k.d.a (k.d$a)
.class public Lk/d$a;
.super Lk/b$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public H:[[I


# virtual methods
.method public e()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public final f([I)I
    .registers 6

    iget-object v0, p0, Lk/d$a;->H:[[I

    iget v1, p0, Lk/b$c;->h:I

    const/4 v2, 0x0

    :goto_5
    if-ge v2, v1, :cond_13

    aget-object v3, v0, v2

    invoke-static {v3, p1}, Landroid/util/StateSet;->stateSetMatches([I[I)Z

    move-result v3

    if-eqz v3, :cond_10

    return v2

    :cond_10
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_13
    const/4 p1, -0x1

    return p1
.end method
