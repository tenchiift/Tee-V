###### Class k.b (k.b)
.class public Lk/b;
.super Landroid/graphics/drawable/Drawable;

# interfaces
.implements Landroid/graphics/drawable/Drawable$Callback;


# static fields
.field public static final synthetic m:I


# instance fields
.field public a:Lk/b$c;

.field public b:Landroid/graphics/Rect;

.field public c:Landroid/graphics/drawable/Drawable;

.field public d:Landroid/graphics/drawable/Drawable;

.field public e:I

.field public f:Z

.field public g:I

.field public h:Z

.field public i:Lk/b$a;

.field public j:J

.field public k:J

.field public l:Lk/b$b;


# virtual methods
.method public final a(Z)V
    .registers 15

    const/4 v0, 0x1

    iput-boolean v0, p0, Lk/b;->f:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-object v3, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    const-wide/16 v4, 0xff

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    if-eqz v3, :cond_38

    iget-wide v9, p0, Lk/b;->j:J

    cmp-long v11, v9, v6

    if-eqz v11, :cond_3a

    cmp-long v11, v9, v1

    if-gtz v11, :cond_22

    iget v9, p0, Lk/b;->e:I

    invoke-virtual {v3, v9}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    iput-wide v6, p0, Lk/b;->j:J

    goto :goto_3a

    :cond_22
    sub-long/2addr v9, v1

    mul-long v9, v9, v4

    long-to-int v10, v9

    iget-object v9, p0, Lk/b;->a:Lk/b$c;

    iget v9, v9, Lk/b$c;->y:I

    div-int/2addr v10, v9

    rsub-int v9, v10, 0xff

    iget v10, p0, Lk/b;->e:I

    mul-int v9, v9, v10

    div-int/lit16 v9, v9, 0xff

    invoke-virtual {v3, v9}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    const/4 v3, 0x1

    goto :goto_3b

    :cond_38
    iput-wide v6, p0, Lk/b;->j:J

    :cond_3a
    :goto_3a
    const/4 v3, 0x0

    :goto_3b
    iget-object v9, p0, Lk/b;->d:Landroid/graphics/drawable/Drawable;

    if-eqz v9, :cond_65

    iget-wide v10, p0, Lk/b;->k:J

    cmp-long v12, v10, v6

    if-eqz v12, :cond_67

    cmp-long v12, v10, v1

    if-gtz v12, :cond_52

    invoke-virtual {v9, v8, v8}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    const/4 v0, 0x0

    iput-object v0, p0, Lk/b;->d:Landroid/graphics/drawable/Drawable;

    iput-wide v6, p0, Lk/b;->k:J

    goto :goto_67

    :cond_52
    sub-long/2addr v10, v1

    mul-long v10, v10, v4

    long-to-int v3, v10

    iget-object v4, p0, Lk/b;->a:Lk/b$c;

    iget v4, v4, Lk/b$c;->z:I

    div-int/2addr v3, v4

    iget v4, p0, Lk/b;->e:I

    mul-int v3, v3, v4

    div-int/lit16 v3, v3, 0xff

    invoke-virtual {v9, v3}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    goto :goto_68

    :cond_65
    iput-wide v6, p0, Lk/b;->k:J

    :cond_67
    :goto_67
    move v0, v3

    :goto_68
    if-eqz p1, :cond_74

    if-eqz v0, :cond_74

    iget-object p1, p0, Lk/b;->i:Lk/b$a;

    const-wide/16 v3, 0x10

    add-long/2addr v1, v3

    invoke-virtual {p0, p1, v1, v2}, Landroid/graphics/drawable/Drawable;->scheduleSelf(Ljava/lang/Runnable;J)V

    :cond_74
    return-void
.end method

.method public applyTheme(Landroid/content/res/Resources$Theme;)V
    .registers 9

    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    if-eqz p1, :cond_49

    invoke-virtual {v0}, Lk/b$c;->c()V

    iget v1, v0, Lk/b$c;->h:I

    iget-object v2, v0, Lk/b$c;->g:[Landroid/graphics/drawable/Drawable;

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_d
    if-ge v4, v1, :cond_2c

    aget-object v5, v2, v4

    if-eqz v5, :cond_29

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->canApplyTheme()Z

    move-result v5

    if-eqz v5, :cond_29

    aget-object v5, v2, v4

    invoke-virtual {v5, p1}, Landroid/graphics/drawable/Drawable;->applyTheme(Landroid/content/res/Resources$Theme;)V

    iget v5, v0, Lk/b$c;->e:I

    aget-object v6, v2, v4

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getChangingConfigurations()I

    move-result v6

    or-int/2addr v5, v6

    iput v5, v0, Lk/b$c;->e:I

    :cond_29
    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    :cond_2c
    invoke-virtual {p1}, Landroid/content/res/Resources$Theme;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    if-eqz p1, :cond_48

    iput-object p1, v0, Lk/b$c;->b:Landroid/content/res/Resources;

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    if-nez p1, :cond_3e

    const/16 p1, 0xa0

    :cond_3e
    iget v1, v0, Lk/b$c;->c:I

    iput p1, v0, Lk/b$c;->c:I

    if-eq v1, p1, :cond_48

    iput-boolean v3, v0, Lk/b$c;->m:Z

    iput-boolean v3, v0, Lk/b$c;->j:Z

    :cond_48
    return-void

    :cond_49
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public b()Lk/b$c;
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public final c(Landroid/graphics/drawable/Drawable;)V
    .registers 7

    iget-object v0, p0, Lk/b;->l:Lk/b$b;

    if-nez v0, :cond_b

    new-instance v0, Lk/b$b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lk/b;->l:Lk/b$b;

    :cond_b
    iget-object v0, p0, Lk/b;->l:Lk/b$b;

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v1

    iput-object v1, v0, Lk/b$b;->a:Landroid/graphics/drawable/Drawable$Callback;

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    const/4 v0, 0x0

    :try_start_17
    iget-object v1, p0, Lk/b;->a:Lk/b$c;

    iget v1, v1, Lk/b$c;->y:I

    if-gtz v1, :cond_29

    iget-boolean v1, p0, Lk/b;->f:Z

    if-eqz v1, :cond_29

    iget v1, p0, Lk/b;->e:I

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    goto :goto_29

    :catchall_27
    move-exception v1

    goto :goto_9a

    :cond_29
    :goto_29
    iget-object v1, p0, Lk/b;->a:Lk/b$c;

    iget-boolean v2, v1, Lk/b$c;->C:Z

    if-eqz v2, :cond_35

    iget-object v1, v1, Lk/b$c;->B:Landroid/graphics/ColorFilter;

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    goto :goto_49

    :cond_35
    iget-boolean v2, v1, Lk/b$c;->F:Z

    if-eqz v2, :cond_3e

    iget-object v1, v1, Lk/b$c;->D:Landroid/content/res/ColorStateList;

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    :cond_3e
    iget-object v1, p0, Lk/b;->a:Lk/b$c;

    iget-boolean v2, v1, Lk/b$c;->G:Z

    if-eqz v2, :cond_49

    iget-object v1, v1, Lk/b$c;->E:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V

    :cond_49
    :goto_49
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->isVisible()Z

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    iget-object v1, p0, Lk/b;->a:Lk/b$c;

    iget-boolean v1, v1, Lk/b$c;->w:Z

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->setDither(Z)V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getLevel()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_7a

    invoke-static {p0}, Lm0/a;->b(Landroid/graphics/drawable/Drawable;)I

    move-result v1

    invoke-static {p1, v1}, Lm0/a;->c(Landroid/graphics/drawable/Drawable;I)Z

    :cond_7a
    iget-object v1, p0, Lk/b;->a:Lk/b$c;

    iget-boolean v1, v1, Lk/b$c;->A:Z

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->setAutoMirrored(Z)V

    iget-object v1, p0, Lk/b;->b:Landroid/graphics/Rect;

    if-eqz v1, :cond_90

    iget v2, v1, Landroid/graphics/Rect;->left:I

    iget v3, v1, Landroid/graphics/Rect;->top:I

    iget v4, v1, Landroid/graphics/Rect;->right:I

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p1, v2, v3, v4, v1}, Landroid/graphics/drawable/Drawable;->setHotspotBounds(IIII)V
    :try_end_90
    .catchall {:try_start_17 .. :try_end_90} :catchall_27

    :cond_90
    iget-object v1, p0, Lk/b;->l:Lk/b$b;

    iget-object v2, v1, Lk/b$b;->a:Landroid/graphics/drawable/Drawable$Callback;

    iput-object v0, v1, Lk/b$b;->a:Landroid/graphics/drawable/Drawable$Callback;

    invoke-virtual {p1, v2}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    return-void

    :goto_9a
    iget-object v2, p0, Lk/b;->l:Lk/b$b;

    iget-object v3, v2, Lk/b$b;->a:Landroid/graphics/drawable/Drawable$Callback;

    iput-object v0, v2, Lk/b$b;->a:Landroid/graphics/drawable/Drawable$Callback;

    invoke-virtual {p1, v3}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    throw v1
.end method

.method public final canApplyTheme()Z
    .registers 2

    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    invoke-virtual {v0}, Lk/b$c;->canApplyTheme()Z

    move-result v0

    return v0
.end method

.method public final d(I)Z
    .registers 11

    iget v0, p0, Lk/b;->g:I

    const/4 v1, 0x0

    if-ne p1, v0, :cond_6

    return v1

    :cond_6
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    iget v0, v0, Lk/b$c;->z:I

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    if-lez v0, :cond_2e

    iget-object v0, p0, Lk/b;->d:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_1a

    invoke-virtual {v0, v1, v1}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    :cond_1a
    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_29

    iput-object v0, p0, Lk/b;->d:Landroid/graphics/drawable/Drawable;

    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    iget v0, v0, Lk/b$c;->z:I

    int-to-long v0, v0

    add-long/2addr v0, v2

    iput-wide v0, p0, Lk/b;->k:J

    goto :goto_35

    :cond_29
    iput-object v4, p0, Lk/b;->d:Landroid/graphics/drawable/Drawable;

    iput-wide v5, p0, Lk/b;->k:J

    goto :goto_35

    :cond_2e
    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_35

    invoke-virtual {v0, v1, v1}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    :cond_35
    :goto_35
    if-ltz p1, :cond_55

    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    iget v1, v0, Lk/b$c;->h:I

    if-ge p1, v1, :cond_55

    invoke-virtual {v0, p1}, Lk/b$c;->d(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    iput p1, p0, Lk/b;->g:I

    if-eqz v0, :cond_5a

    iget-object p1, p0, Lk/b;->a:Lk/b$c;

    iget p1, p1, Lk/b$c;->y:I

    if-lez p1, :cond_51

    int-to-long v7, p1

    add-long/2addr v2, v7

    iput-wide v2, p0, Lk/b;->j:J

    :cond_51
    invoke-virtual {p0, v0}, Lk/b;->c(Landroid/graphics/drawable/Drawable;)V

    goto :goto_5a

    :cond_55
    iput-object v4, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    const/4 p1, -0x1

    iput p1, p0, Lk/b;->g:I

    :cond_5a
    :goto_5a
    iget-wide v0, p0, Lk/b;->j:J

    const/4 p1, 0x1

    cmp-long v2, v0, v5

    if-nez v2, :cond_67

    iget-wide v0, p0, Lk/b;->k:J

    cmp-long v2, v0, v5

    if-eqz v2, :cond_7c

    :cond_67
    iget-object v0, p0, Lk/b;->i:Lk/b$a;

    if-nez v0, :cond_76

    new-instance v0, Lk/b$a;

    move-object v1, p0

    check-cast v1, Lk/d;

    invoke-direct {v0, v1}, Lk/b$a;-><init>(Lk/d;)V

    iput-object v0, p0, Lk/b;->i:Lk/b$a;

    goto :goto_79

    :cond_76
    invoke-virtual {p0, v0}, Landroid/graphics/drawable/Drawable;->unscheduleSelf(Ljava/lang/Runnable;)V

    :goto_79
    invoke-virtual {p0, p1}, Lk/b;->a(Z)V

    :cond_7c
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return p1
.end method

.method public final draw(Landroid/graphics/Canvas;)V
    .registers 3

    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_7
    iget-object v0, p0, Lk/b;->d:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_e

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_e
    return-void
.end method

.method public e(Lk/b$c;)V
    .registers 2

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAlpha()I
    .registers 2

    iget v0, p0, Lk/b;->e:I

    return v0
.end method

.method public final getChangingConfigurations()I
    .registers 3

    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->getChangingConfigurations()I

    move-result v0

    iget-object v1, p0, Lk/b;->a:Lk/b$c;

    invoke-virtual {v1}, Lk/b$c;->getChangingConfigurations()I

    move-result v1

    or-int/2addr v0, v1

    return v0
.end method

.method public final getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
    .registers 8

    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    iget-boolean v1, v0, Lk/b$c;->u:Z

    if-eqz v1, :cond_9

    iget-boolean v0, v0, Lk/b$c;->v:Z

    goto :goto_29

    :cond_9
    invoke-virtual {v0}, Lk/b$c;->c()V

    const/4 v1, 0x1

    iput-boolean v1, v0, Lk/b$c;->u:Z

    iget v2, v0, Lk/b$c;->h:I

    iget-object v3, v0, Lk/b$c;->g:[Landroid/graphics/drawable/Drawable;

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_15
    if-ge v5, v2, :cond_26

    aget-object v6, v3, v5

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v6

    if-nez v6, :cond_23

    iput-boolean v4, v0, Lk/b$c;->v:Z

    const/4 v0, 0x0

    goto :goto_29

    :cond_23
    add-int/lit8 v5, v5, 0x1

    goto :goto_15

    :cond_26
    iput-boolean v1, v0, Lk/b$c;->v:Z

    const/4 v0, 0x1

    :goto_29
    if-eqz v0, :cond_36

    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    invoke-virtual {p0}, Lk/b;->getChangingConfigurations()I

    move-result v1

    iput v1, v0, Lk/b$c;->d:I

    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    return-object v0

    :cond_36
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getCurrent()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public final getHotspotBounds(Landroid/graphics/Rect;)V
    .registers 3

    iget-object v0, p0, Lk/b;->b:Landroid/graphics/Rect;

    if-eqz v0, :cond_8

    invoke-virtual {p1, v0}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    return-void

    :cond_8
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->getHotspotBounds(Landroid/graphics/Rect;)V

    return-void
.end method

.method public final getIntrinsicHeight()I
    .registers 3

    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    iget-boolean v1, v0, Lk/b$c;->l:Z

    if-eqz v1, :cond_10

    iget-boolean v1, v0, Lk/b$c;->m:Z

    if-nez v1, :cond_d

    invoke-virtual {v0}, Lk/b$c;->b()V

    :cond_d
    iget v0, v0, Lk/b$c;->o:I

    return v0

    :cond_10
    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    return v0

    :cond_19
    const/4 v0, -0x1

    return v0
.end method

.method public final getIntrinsicWidth()I
    .registers 3

    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    iget-boolean v1, v0, Lk/b$c;->l:Z

    if-eqz v1, :cond_10

    iget-boolean v1, v0, Lk/b$c;->m:Z

    if-nez v1, :cond_d

    invoke-virtual {v0}, Lk/b$c;->b()V

    :cond_d
    iget v0, v0, Lk/b$c;->n:I

    return v0

    :cond_10
    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    return v0

    :cond_19
    const/4 v0, -0x1

    return v0
.end method

.method public final getMinimumHeight()I
    .registers 3

    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    iget-boolean v1, v0, Lk/b$c;->l:Z

    if-eqz v1, :cond_10

    iget-boolean v1, v0, Lk/b$c;->m:Z

    if-nez v1, :cond_d

    invoke-virtual {v0}, Lk/b$c;->b()V

    :cond_d
    iget v0, v0, Lk/b$c;->q:I

    return v0

    :cond_10
    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getMinimumHeight()I

    move-result v0

    return v0

    :cond_19
    const/4 v0, 0x0

    return v0
.end method

.method public final getMinimumWidth()I
    .registers 3

    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    iget-boolean v1, v0, Lk/b$c;->l:Z

    if-eqz v1, :cond_10

    iget-boolean v1, v0, Lk/b$c;->m:Z

    if-nez v1, :cond_d

    invoke-virtual {v0}, Lk/b$c;->b()V

    :cond_d
    iget v0, v0, Lk/b$c;->p:I

    return v0

    :cond_10
    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getMinimumWidth()I

    move-result v0

    return v0

    :cond_19
    const/4 v0, 0x0

    return v0
.end method

.method public final getOpacity()I
    .registers 8

    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    const/4 v1, -0x2

    if-eqz v0, :cond_3a

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->isVisible()Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_3a

    :cond_c
    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    iget-boolean v2, v0, Lk/b$c;->r:Z

    if-eqz v2, :cond_15

    iget v0, v0, Lk/b$c;->s:I

    return v0

    :cond_15
    invoke-virtual {v0}, Lk/b$c;->c()V

    iget v2, v0, Lk/b$c;->h:I

    iget-object v3, v0, Lk/b$c;->g:[Landroid/graphics/drawable/Drawable;

    if-lez v2, :cond_25

    const/4 v1, 0x0

    aget-object v1, v3, v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getOpacity()I

    move-result v1

    :cond_25
    const/4 v4, 0x1

    const/4 v5, 0x1

    :goto_27
    if-ge v5, v2, :cond_36

    aget-object v6, v3, v5

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getOpacity()I

    move-result v6

    invoke-static {v1, v6}, Landroid/graphics/drawable/Drawable;->resolveOpacity(II)I

    move-result v1

    add-int/lit8 v5, v5, 0x1

    goto :goto_27

    :cond_36
    iput v1, v0, Lk/b$c;->s:I

    iput-boolean v4, v0, Lk/b$c;->r:Z

    :cond_3a
    :goto_3a
    return v1
.end method

.method public final getOutline(Landroid/graphics/Outline;)V
    .registers 3

    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->getOutline(Landroid/graphics/Outline;)V

    :cond_7
    return-void
.end method

.method public final getPadding(Landroid/graphics/Rect;)Z
    .registers 12

    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    iget-boolean v1, v0, Lk/b$c;->i:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v1, :cond_a

    goto :goto_5a

    :cond_a
    iget-object v1, v0, Lk/b$c;->k:Landroid/graphics/Rect;

    if-nez v1, :cond_59

    iget-boolean v5, v0, Lk/b$c;->j:Z

    if-eqz v5, :cond_13

    goto :goto_59

    :cond_13
    invoke-virtual {v0}, Lk/b$c;->c()V

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iget v5, v0, Lk/b$c;->h:I

    iget-object v6, v0, Lk/b$c;->g:[Landroid/graphics/drawable/Drawable;

    const/4 v7, 0x0

    :goto_20
    if-ge v7, v5, :cond_54

    aget-object v8, v6, v7

    invoke-virtual {v8, v1}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    move-result v8

    if-eqz v8, :cond_51

    if-nez v3, :cond_31

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3, v4, v4, v4, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    :cond_31
    iget v8, v1, Landroid/graphics/Rect;->left:I

    iget v9, v3, Landroid/graphics/Rect;->left:I

    if-le v8, v9, :cond_39

    iput v8, v3, Landroid/graphics/Rect;->left:I

    :cond_39
    iget v8, v1, Landroid/graphics/Rect;->top:I

    iget v9, v3, Landroid/graphics/Rect;->top:I

    if-le v8, v9, :cond_41

    iput v8, v3, Landroid/graphics/Rect;->top:I

    :cond_41
    iget v8, v1, Landroid/graphics/Rect;->right:I

    iget v9, v3, Landroid/graphics/Rect;->right:I

    if-le v8, v9, :cond_49

    iput v8, v3, Landroid/graphics/Rect;->right:I

    :cond_49
    iget v8, v1, Landroid/graphics/Rect;->bottom:I

    iget v9, v3, Landroid/graphics/Rect;->bottom:I

    if-le v8, v9, :cond_51

    iput v8, v3, Landroid/graphics/Rect;->bottom:I

    :cond_51
    add-int/lit8 v7, v7, 0x1

    goto :goto_20

    :cond_54
    iput-boolean v2, v0, Lk/b$c;->j:Z

    iput-object v3, v0, Lk/b$c;->k:Landroid/graphics/Rect;

    goto :goto_5a

    :cond_59
    :goto_59
    move-object v3, v1

    :goto_5a
    if-eqz v3, :cond_6e

    invoke-virtual {p1, v3}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    iget v0, v3, Landroid/graphics/Rect;->left:I

    iget v1, v3, Landroid/graphics/Rect;->top:I

    or-int/2addr v0, v1

    iget v1, v3, Landroid/graphics/Rect;->bottom:I

    or-int/2addr v0, v1

    iget v1, v3, Landroid/graphics/Rect;->right:I

    or-int/2addr v0, v1

    if-eqz v0, :cond_7b

    const/4 v4, 0x1

    goto :goto_7b

    :cond_6e
    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_77

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    move-result v4

    goto :goto_7b

    :cond_77
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    move-result v4

    :cond_7b
    :goto_7b
    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    iget-boolean v0, v0, Lk/b$c;->A:Z

    if-eqz v0, :cond_8f

    invoke-static {p0}, Lm0/a;->b(Landroid/graphics/drawable/Drawable;)I

    move-result v0

    if-ne v0, v2, :cond_8f

    iget v0, p1, Landroid/graphics/Rect;->left:I

    iget v1, p1, Landroid/graphics/Rect;->right:I

    iput v1, p1, Landroid/graphics/Rect;->left:I

    iput v0, p1, Landroid/graphics/Rect;->right:I

    :cond_8f
    return v4
.end method

.method public final invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 4

    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    if-eqz v0, :cond_9

    const/4 v1, 0x0

    iput-boolean v1, v0, Lk/b$c;->r:Z

    iput-boolean v1, v0, Lk/b$c;->t:Z

    :cond_9
    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-ne p1, v0, :cond_1a

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object p1

    if-eqz p1, :cond_1a

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object p1

    invoke-interface {p1, p0}, Landroid/graphics/drawable/Drawable$Callback;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_1a
    return-void
.end method

.method public final isAutoMirrored()Z
    .registers 2

    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    iget-boolean v0, v0, Lk/b$c;->A:Z

    return v0
.end method

.method public jumpToCurrentState()V
    .registers 8

    iget-object v0, p0, Lk/b;->d:Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x1

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V

    const/4 v0, 0x0

    iput-object v0, p0, Lk/b;->d:Landroid/graphics/drawable/Drawable;

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    iget-object v2, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_20

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V

    iget-boolean v2, p0, Lk/b;->f:Z

    if-eqz v2, :cond_20

    iget-object v2, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    iget v3, p0, Lk/b;->e:I

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :cond_20
    iget-wide v2, p0, Lk/b;->k:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_2b

    iput-wide v4, p0, Lk/b;->k:J

    const/4 v0, 0x1

    :cond_2b
    iget-wide v2, p0, Lk/b;->j:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_34

    iput-wide v4, p0, Lk/b;->j:J

    goto :goto_35

    :cond_34
    move v1, v0

    :goto_35
    if-eqz v1, :cond_3a

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    :cond_3a
    return-void
.end method

.method public mutate()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-boolean v0, p0, Lk/b;->h:Z

    if-nez v0, :cond_17

    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-ne v0, p0, :cond_17

    invoke-virtual {p0}, Lk/b;->b()Lk/b$c;

    move-result-object v0

    invoke-virtual {v0}, Lk/b$c;->e()V

    invoke-virtual {p0, v0}, Lk/b;->e(Lk/b$c;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lk/b;->h:Z

    :cond_17
    return-object p0
.end method

.method public final onBoundsChange(Landroid/graphics/Rect;)V
    .registers 3

    iget-object v0, p0, Lk/b;->d:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    :cond_7
    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_e

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    :cond_e
    return-void
.end method

.method public final onLayoutDirectionChanged(I)Z
    .registers 12

    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    iget v1, p0, Lk/b;->g:I

    iget v2, v0, Lk/b$c;->h:I

    iget-object v3, v0, Lk/b$c;->g:[Landroid/graphics/drawable/Drawable;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_b
    if-ge v5, v2, :cond_23

    aget-object v7, v3, v5

    if-eqz v7, :cond_20

    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x17

    if-lt v8, v9, :cond_1c

    invoke-static {v7, p1}, Lm0/a;->c(Landroid/graphics/drawable/Drawable;I)Z

    move-result v7

    goto :goto_1d

    :cond_1c
    const/4 v7, 0x0

    :goto_1d
    if-ne v5, v1, :cond_20

    move v6, v7

    :cond_20
    add-int/lit8 v5, v5, 0x1

    goto :goto_b

    :cond_23
    iput p1, v0, Lk/b$c;->x:I

    return v6
.end method

.method public final onLevelChange(I)Z
    .registers 3

    iget-object v0, p0, Lk/b;->d:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_9

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    move-result p1

    return p1

    :cond_9
    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_12

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    move-result p1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method

.method public final scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V
    .registers 6

    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-ne p1, v0, :cond_11

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object p1

    if-eqz p1, :cond_11

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object p1

    invoke-interface {p1, p0, p2, p3, p4}, Landroid/graphics/drawable/Drawable$Callback;->scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V

    :cond_11
    return-void
.end method

.method public final setAlpha(I)V
    .registers 8

    iget-boolean v0, p0, Lk/b;->f:Z

    if-eqz v0, :cond_8

    iget v0, p0, Lk/b;->e:I

    if-eq v0, p1, :cond_21

    :cond_8
    const/4 v0, 0x1

    iput-boolean v0, p0, Lk/b;->f:Z

    iput p1, p0, Lk/b;->e:I

    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_21

    iget-wide v1, p0, Lk/b;->j:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_1d

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    return-void

    :cond_1d
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lk/b;->a(Z)V

    :cond_21
    return-void
.end method

.method public final setAutoMirrored(Z)V
    .registers 4

    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    iget-boolean v1, v0, Lk/b$c;->A:Z

    if-eq v1, p1, :cond_f

    iput-boolean p1, v0, Lk/b$c;->A:Z

    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_f

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAutoMirrored(Z)V

    :cond_f
    return-void
.end method

.method public final setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 4

    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lk/b$c;->C:Z

    iget-object v1, v0, Lk/b$c;->B:Landroid/graphics/ColorFilter;

    if-eq v1, p1, :cond_12

    iput-object p1, v0, Lk/b$c;->B:Landroid/graphics/ColorFilter;

    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_12

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    :cond_12
    return-void
.end method

.method public final setDither(Z)V
    .registers 4

    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    iget-boolean v1, v0, Lk/b$c;->w:Z

    if-eq v1, p1, :cond_f

    iput-boolean p1, v0, Lk/b$c;->w:Z

    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_f

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setDither(Z)V

    :cond_f
    return-void
.end method

.method public final setHotspot(FF)V
    .registers 4

    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/Drawable;->setHotspot(FF)V

    :cond_7
    return-void
.end method

.method public final setHotspotBounds(IIII)V
    .registers 6

    iget-object v0, p0, Lk/b;->b:Landroid/graphics/Rect;

    if-nez v0, :cond_c

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, p1, p2, p3, p4}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v0, p0, Lk/b;->b:Landroid/graphics/Rect;

    goto :goto_f

    :cond_c
    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/graphics/Rect;->set(IIII)V

    :goto_f
    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_16

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/graphics/drawable/Drawable;->setHotspotBounds(IIII)V

    :cond_16
    return-void
.end method

.method public final setTint(I)V
    .registers 2

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p0, p1}, Lk/b;->setTintList(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method public final setTintList(Landroid/content/res/ColorStateList;)V
    .registers 4

    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lk/b$c;->F:Z

    iget-object v1, v0, Lk/b$c;->D:Landroid/content/res/ColorStateList;

    if-eq v1, p1, :cond_10

    iput-object p1, v0, Lk/b$c;->D:Landroid/content/res/ColorStateList;

    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    invoke-static {v0, p1}, Lm0/a;->e(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;)V

    :cond_10
    return-void
.end method

.method public final setTintMode(Landroid/graphics/PorterDuff$Mode;)V
    .registers 4

    iget-object v0, p0, Lk/b;->a:Lk/b$c;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lk/b$c;->G:Z

    iget-object v1, v0, Lk/b$c;->E:Landroid/graphics/PorterDuff$Mode;

    if-eq v1, p1, :cond_10

    iput-object p1, v0, Lk/b$c;->E:Landroid/graphics/PorterDuff$Mode;

    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    invoke-static {v0, p1}, Lm0/a;->f(Landroid/graphics/drawable/Drawable;Landroid/graphics/PorterDuff$Mode;)V

    :cond_10
    return-void
.end method

.method public setVisible(ZZ)Z
    .registers 5

    invoke-super {p0, p1, p2}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    move-result v0

    iget-object v1, p0, Lk/b;->d:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_b

    invoke-virtual {v1, p1, p2}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    :cond_b
    iget-object v1, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_12

    invoke-virtual {v1, p1, p2}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    :cond_12
    return v0
.end method

.method public final unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V
    .registers 4

    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-ne p1, v0, :cond_11

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object p1

    if-eqz p1, :cond_11

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object p1

    invoke-interface {p1, p0, p2}, Landroid/graphics/drawable/Drawable$Callback;->unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V

    :cond_11
    return-void
.end method

###### Class k.b.a (k.b$a)
.class public final Lk/b$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lk/d;


# direct methods
.method public constructor <init>(Lk/d;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk/b$a;->a:Lk/d;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    const/4 v0, 0x1

    iget-object v1, p0, Lk/b$a;->a:Lk/d;

    invoke-virtual {v1, v0}, Lk/b;->a(Z)V

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

###### Class k.b.C0258b (k.b$b)
.class public final Lk/b$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/graphics/drawable/Drawable$Callback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public a:Landroid/graphics/drawable/Drawable$Callback;


# virtual methods
.method public final invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    return-void
.end method

.method public final scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V
    .registers 6

    iget-object v0, p0, Lk/b$b;->a:Landroid/graphics/drawable/Drawable$Callback;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2, p3, p4}, Landroid/graphics/drawable/Drawable$Callback;->scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V

    :cond_7
    return-void
.end method

.method public final unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V
    .registers 4

    iget-object v0, p0, Lk/b$b;->a:Landroid/graphics/drawable/Drawable$Callback;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2}, Landroid/graphics/drawable/Drawable$Callback;->unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V

    :cond_7
    return-void
.end method

###### Class k.b.c (k.b$c)
.class public abstract Lk/b$c;
.super Landroid/graphics/drawable/Drawable$ConstantState;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "c"
.end annotation


# instance fields
.field public A:Z

.field public B:Landroid/graphics/ColorFilter;

.field public C:Z

.field public D:Landroid/content/res/ColorStateList;

.field public E:Landroid/graphics/PorterDuff$Mode;

.field public F:Z

.field public G:Z

.field public final a:Lk/d;

.field public b:Landroid/content/res/Resources;

.field public c:I

.field public d:I

.field public e:I

.field public f:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/graphics/drawable/Drawable$ConstantState;",
            ">;"
        }
    .end annotation
.end field

.field public g:[Landroid/graphics/drawable/Drawable;

.field public h:I

.field public i:Z

.field public j:Z

.field public k:Landroid/graphics/Rect;

.field public l:Z

.field public m:Z

.field public n:I

.field public o:I

.field public p:I

.field public q:I

.field public r:Z

.field public s:I

.field public t:Z

.field public u:Z

.field public v:Z

.field public w:Z

.field public x:I

.field public y:I

.field public z:I


# direct methods
.method public constructor <init>(Lk/d$a;Lk/d;Landroid/content/res/Resources;)V
    .registers 8

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable$ConstantState;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lk/b$c;->i:Z

    iput-boolean v0, p0, Lk/b$c;->l:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lk/b$c;->w:Z

    iput v0, p0, Lk/b$c;->y:I

    iput v0, p0, Lk/b$c;->z:I

    iput-object p2, p0, Lk/b$c;->a:Lk/d;

    const/4 p2, 0x0

    if-eqz p3, :cond_16

    move-object v2, p3

    goto :goto_1c

    :cond_16
    if-eqz p1, :cond_1b

    iget-object v2, p1, Lk/b$c;->b:Landroid/content/res/Resources;

    goto :goto_1c

    :cond_1b
    move-object v2, p2

    :goto_1c
    iput-object v2, p0, Lk/b$c;->b:Landroid/content/res/Resources;

    if-eqz p1, :cond_23

    iget v2, p1, Lk/b$c;->c:I

    goto :goto_24

    :cond_23
    const/4 v2, 0x0

    :goto_24
    sget v3, Lk/b;->m:I

    if-nez p3, :cond_29

    goto :goto_2f

    :cond_29
    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    iget v2, p3, Landroid/util/DisplayMetrics;->densityDpi:I

    :goto_2f
    if-nez v2, :cond_33

    const/16 v2, 0xa0

    :cond_33
    iput v2, p0, Lk/b$c;->c:I

    if-eqz p1, :cond_f1

    iget p3, p1, Lk/b$c;->d:I

    iput p3, p0, Lk/b$c;->d:I

    iget p3, p1, Lk/b$c;->e:I

    iput p3, p0, Lk/b$c;->e:I

    iput-boolean v1, p0, Lk/b$c;->u:Z

    iput-boolean v1, p0, Lk/b$c;->v:Z

    iget-boolean p3, p1, Lk/b$c;->i:Z

    iput-boolean p3, p0, Lk/b$c;->i:Z

    iget-boolean p3, p1, Lk/b$c;->l:Z

    iput-boolean p3, p0, Lk/b$c;->l:Z

    iget-boolean p3, p1, Lk/b$c;->w:Z

    iput-boolean p3, p0, Lk/b$c;->w:Z

    iget p3, p1, Lk/b$c;->x:I

    iput p3, p0, Lk/b$c;->x:I

    iget p3, p1, Lk/b$c;->y:I

    iput p3, p0, Lk/b$c;->y:I

    iget p3, p1, Lk/b$c;->z:I

    iput p3, p0, Lk/b$c;->z:I

    iget-boolean p3, p1, Lk/b$c;->A:Z

    iput-boolean p3, p0, Lk/b$c;->A:Z

    iget-object p3, p1, Lk/b$c;->B:Landroid/graphics/ColorFilter;

    iput-object p3, p0, Lk/b$c;->B:Landroid/graphics/ColorFilter;

    iget-boolean p3, p1, Lk/b$c;->C:Z

    iput-boolean p3, p0, Lk/b$c;->C:Z

    iget-object p3, p1, Lk/b$c;->D:Landroid/content/res/ColorStateList;

    iput-object p3, p0, Lk/b$c;->D:Landroid/content/res/ColorStateList;

    iget-object p3, p1, Lk/b$c;->E:Landroid/graphics/PorterDuff$Mode;

    iput-object p3, p0, Lk/b$c;->E:Landroid/graphics/PorterDuff$Mode;

    iget-boolean p3, p1, Lk/b$c;->F:Z

    iput-boolean p3, p0, Lk/b$c;->F:Z

    iget-boolean p3, p1, Lk/b$c;->G:Z

    iput-boolean p3, p0, Lk/b$c;->G:Z

    iget p3, p1, Lk/b$c;->c:I

    if-ne p3, v2, :cond_a4

    iget-boolean p3, p1, Lk/b$c;->j:Z

    if-eqz p3, :cond_8e

    iget-object p3, p1, Lk/b$c;->k:Landroid/graphics/Rect;

    if-eqz p3, :cond_8a

    new-instance p2, Landroid/graphics/Rect;

    iget-object p3, p1, Lk/b$c;->k:Landroid/graphics/Rect;

    invoke-direct {p2, p3}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    :cond_8a
    iput-object p2, p0, Lk/b$c;->k:Landroid/graphics/Rect;

    iput-boolean v1, p0, Lk/b$c;->j:Z

    :cond_8e
    iget-boolean p2, p1, Lk/b$c;->m:Z

    if-eqz p2, :cond_a4

    iget p2, p1, Lk/b$c;->n:I

    iput p2, p0, Lk/b$c;->n:I

    iget p2, p1, Lk/b$c;->o:I

    iput p2, p0, Lk/b$c;->o:I

    iget p2, p1, Lk/b$c;->p:I

    iput p2, p0, Lk/b$c;->p:I

    iget p2, p1, Lk/b$c;->q:I

    iput p2, p0, Lk/b$c;->q:I

    iput-boolean v1, p0, Lk/b$c;->m:Z

    :cond_a4
    iget-boolean p2, p1, Lk/b$c;->r:Z

    if-eqz p2, :cond_ae

    iget p2, p1, Lk/b$c;->s:I

    iput p2, p0, Lk/b$c;->s:I

    iput-boolean v1, p0, Lk/b$c;->r:Z

    :cond_ae
    iget-boolean p2, p1, Lk/b$c;->t:Z

    if-eqz p2, :cond_b4

    iput-boolean v1, p0, Lk/b$c;->t:Z

    :cond_b4
    iget-object p2, p1, Lk/b$c;->g:[Landroid/graphics/drawable/Drawable;

    array-length p3, p2

    new-array p3, p3, [Landroid/graphics/drawable/Drawable;

    iput-object p3, p0, Lk/b$c;->g:[Landroid/graphics/drawable/Drawable;

    iget p3, p1, Lk/b$c;->h:I

    iput p3, p0, Lk/b$c;->h:I

    iget-object p1, p1, Lk/b$c;->f:Landroid/util/SparseArray;

    if-eqz p1, :cond_ca

    invoke-virtual {p1}, Landroid/util/SparseArray;->clone()Landroid/util/SparseArray;

    move-result-object p1

    iput-object p1, p0, Lk/b$c;->f:Landroid/util/SparseArray;

    goto :goto_d3

    :cond_ca
    new-instance p1, Landroid/util/SparseArray;

    iget p3, p0, Lk/b$c;->h:I

    invoke-direct {p1, p3}, Landroid/util/SparseArray;-><init>(I)V

    iput-object p1, p0, Lk/b$c;->f:Landroid/util/SparseArray;

    :goto_d3
    iget p1, p0, Lk/b$c;->h:I

    :goto_d5
    if-ge v0, p1, :cond_f0

    aget-object p3, p2, v0

    if-eqz p3, :cond_ed

    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p3

    if-eqz p3, :cond_e7

    iget-object v1, p0, Lk/b$c;->f:Landroid/util/SparseArray;

    invoke-virtual {v1, v0, p3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_ed

    :cond_e7
    iget-object p3, p0, Lk/b$c;->g:[Landroid/graphics/drawable/Drawable;

    aget-object v1, p2, v0

    aput-object v1, p3, v0

    :cond_ed
    :goto_ed
    add-int/lit8 v0, v0, 0x1

    goto :goto_d5

    :cond_f0
    return-void

    :cond_f1
    const/16 p1, 0xa

    new-array p1, p1, [Landroid/graphics/drawable/Drawable;

    iput-object p1, p0, Lk/b$c;->g:[Landroid/graphics/drawable/Drawable;

    iput v0, p0, Lk/b$c;->h:I

    return-void
.end method


# virtual methods
.method public final a(Landroid/graphics/drawable/Drawable;)I
    .registers 8

    iget v0, p0, Lk/b$c;->h:I

    iget-object v1, p0, Lk/b$c;->g:[Landroid/graphics/drawable/Drawable;

    array-length v1, v1

    const/4 v2, 0x0

    if-lt v0, v1, :cond_21

    add-int/lit8 v1, v0, 0xa

    move-object v3, p0

    check-cast v3, Lk/d$a;

    new-array v4, v1, [Landroid/graphics/drawable/Drawable;

    iget-object v5, v3, Lk/b$c;->g:[Landroid/graphics/drawable/Drawable;

    if-eqz v5, :cond_16

    invoke-static {v5, v2, v4, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_16
    iput-object v4, v3, Lk/b$c;->g:[Landroid/graphics/drawable/Drawable;

    new-array v1, v1, [[I

    iget-object v4, v3, Lk/d$a;->H:[[I

    invoke-static {v4, v2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v1, v3, Lk/d$a;->H:[[I

    :cond_21
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x1

    invoke-virtual {p1, v2, v1}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    iget-object v3, p0, Lk/b$c;->a:Lk/d;

    invoke-virtual {p1, v3}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    iget-object v3, p0, Lk/b$c;->g:[Landroid/graphics/drawable/Drawable;

    aput-object p1, v3, v0

    iget v3, p0, Lk/b$c;->h:I

    add-int/2addr v3, v1

    iput v3, p0, Lk/b$c;->h:I

    iget v1, p0, Lk/b$c;->e:I

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getChangingConfigurations()I

    move-result p1

    or-int/2addr p1, v1

    iput p1, p0, Lk/b$c;->e:I

    iput-boolean v2, p0, Lk/b$c;->r:Z

    iput-boolean v2, p0, Lk/b$c;->t:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lk/b$c;->k:Landroid/graphics/Rect;

    iput-boolean v2, p0, Lk/b$c;->j:Z

    iput-boolean v2, p0, Lk/b$c;->m:Z

    iput-boolean v2, p0, Lk/b$c;->u:Z

    return v0
.end method

.method public final b()V
    .registers 7

    const/4 v0, 0x1

    iput-boolean v0, p0, Lk/b$c;->m:Z

    invoke-virtual {p0}, Lk/b$c;->c()V

    iget v0, p0, Lk/b$c;->h:I

    iget-object v1, p0, Lk/b$c;->g:[Landroid/graphics/drawable/Drawable;

    const/4 v2, -0x1

    iput v2, p0, Lk/b$c;->o:I

    iput v2, p0, Lk/b$c;->n:I

    const/4 v2, 0x0

    iput v2, p0, Lk/b$c;->q:I

    iput v2, p0, Lk/b$c;->p:I

    :goto_14
    if-ge v2, v0, :cond_43

    aget-object v3, v1, v2

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v4

    iget v5, p0, Lk/b$c;->n:I

    if-le v4, v5, :cond_22

    iput v4, p0, Lk/b$c;->n:I

    :cond_22
    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v4

    iget v5, p0, Lk/b$c;->o:I

    if-le v4, v5, :cond_2c

    iput v4, p0, Lk/b$c;->o:I

    :cond_2c
    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getMinimumWidth()I

    move-result v4

    iget v5, p0, Lk/b$c;->p:I

    if-le v4, v5, :cond_36

    iput v4, p0, Lk/b$c;->p:I

    :cond_36
    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getMinimumHeight()I

    move-result v3

    iget v4, p0, Lk/b$c;->q:I

    if-le v3, v4, :cond_40

    iput v3, p0, Lk/b$c;->q:I

    :cond_40
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    :cond_43
    return-void
.end method

.method public final c()V
    .registers 8

    iget-object v0, p0, Lk/b$c;->f:Landroid/util/SparseArray;

    if-eqz v0, :cond_3d

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_9
    if-ge v1, v0, :cond_3a

    iget-object v2, p0, Lk/b$c;->f:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    iget-object v3, p0, Lk/b$c;->f:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/drawable/Drawable$ConstantState;

    iget-object v4, p0, Lk/b$c;->g:[Landroid/graphics/drawable/Drawable;

    iget-object v5, p0, Lk/b$c;->b:Landroid/content/res/Resources;

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x17

    if-lt v5, v6, :cond_2c

    iget v5, p0, Lk/b$c;->x:I

    invoke-static {v3, v5}, Lm0/a;->c(Landroid/graphics/drawable/Drawable;I)Z

    :cond_2c
    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    iget-object v5, p0, Lk/b$c;->a:Lk/d;

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    aput-object v3, v4, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_3a
    const/4 v0, 0x0

    iput-object v0, p0, Lk/b$c;->f:Landroid/util/SparseArray;

    :cond_3d
    return-void
.end method

.method public final canApplyTheme()Z
    .registers 7

    iget v0, p0, Lk/b$c;->h:I

    iget-object v1, p0, Lk/b$c;->g:[Landroid/graphics/drawable/Drawable;

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_6
    if-ge v3, v0, :cond_28

    aget-object v4, v1, v3

    const/4 v5, 0x1

    if-eqz v4, :cond_14

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->canApplyTheme()Z

    move-result v4

    if-eqz v4, :cond_25

    return v5

    :cond_14
    iget-object v4, p0, Lk/b$c;->f:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/drawable/Drawable$ConstantState;

    if-eqz v4, :cond_25

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable$ConstantState;->canApplyTheme()Z

    move-result v4

    if-eqz v4, :cond_25

    return v5

    :cond_25
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_28
    return v2
.end method

.method public final d(I)Landroid/graphics/drawable/Drawable;
    .registers 7

    iget-object v0, p0, Lk/b$c;->g:[Landroid/graphics/drawable/Drawable;

    aget-object v0, v0, p1

    if-eqz v0, :cond_7

    return-object v0

    :cond_7
    iget-object v0, p0, Lk/b$c;->f:Landroid/util/SparseArray;

    const/4 v1, 0x0

    if-eqz v0, :cond_48

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v0

    if-ltz v0, :cond_48

    iget-object v2, p0, Lk/b$c;->f:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/Drawable$ConstantState;

    iget-object v3, p0, Lk/b$c;->b:Landroid/content/res/Resources;

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x17

    if-lt v3, v4, :cond_2b

    iget v3, p0, Lk/b$c;->x:I

    invoke-static {v2, v3}, Lm0/a;->c(Landroid/graphics/drawable/Drawable;I)Z

    :cond_2b
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    iget-object v3, p0, Lk/b$c;->a:Lk/d;

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    iget-object v3, p0, Lk/b$c;->g:[Landroid/graphics/drawable/Drawable;

    aput-object v2, v3, p1

    iget-object p1, p0, Lk/b$c;->f:Landroid/util/SparseArray;

    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->removeAt(I)V

    iget-object p1, p0, Lk/b$c;->f:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p1

    if-nez p1, :cond_47

    iput-object v1, p0, Lk/b$c;->f:Landroid/util/SparseArray;

    :cond_47
    return-object v2

    :cond_48
    return-object v1
.end method

.method public abstract e()V
.end method

.method public final getChangingConfigurations()I
    .registers 3

    iget v0, p0, Lk/b$c;->d:I

    iget v1, p0, Lk/b$c;->e:I

    or-int/2addr v0, v1

    return v0
.end method
