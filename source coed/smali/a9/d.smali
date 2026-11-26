###### Class a9.d (a9.d)
.class public final La9/d;
.super Lk/c;


# instance fields
.field public b:La9/d$a;

.field public c:Z


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable;II)V
    .registers 5

    invoke-direct {p0, p1}, Lk/c;-><init>(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, La9/d$a;

    if-eqz p1, :cond_c

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    goto :goto_d

    :cond_c
    const/4 p1, 0x0

    :goto_d
    invoke-direct {v0, p1, p2, p3}, La9/d$a;-><init>(Landroid/graphics/drawable/Drawable$ConstantState;II)V

    iput-object v0, p0, La9/d;->b:La9/d$a;

    return-void
.end method


# virtual methods
.method public final a(Landroid/graphics/drawable/Drawable;)V
    .registers 3

    invoke-super {p0, p1}, Lk/c;->a(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, La9/d;->b:La9/d$a;

    if-eqz v0, :cond_14

    if-eqz p1, :cond_e

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    goto :goto_f

    :cond_e
    const/4 p1, 0x0

    :goto_f
    iput-object p1, v0, La9/d$a;->a:Landroid/graphics/drawable/Drawable$ConstantState;

    const/4 p1, 0x0

    iput-boolean p1, p0, La9/d;->c:Z

    :cond_14
    return-void
.end method

.method public final getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
    .registers 3

    iget-object v0, p0, La9/d;->b:La9/d$a;

    iget-object v1, v0, La9/d$a;->a:Landroid/graphics/drawable/Drawable$ConstantState;

    if-eqz v1, :cond_7

    return-object v0

    :cond_7
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getIntrinsicHeight()I
    .registers 2

    iget-object v0, p0, La9/d;->b:La9/d$a;

    iget v0, v0, La9/d$a;->c:I

    return v0
.end method

.method public final getIntrinsicWidth()I
    .registers 2

    iget-object v0, p0, La9/d;->b:La9/d$a;

    iget v0, v0, La9/d$a;->b:I

    return v0
.end method

.method public final mutate()Landroid/graphics/drawable/Drawable;
    .registers 5

    iget-boolean v0, p0, La9/d;->c:Z

    if-nez v0, :cond_29

    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-ne v0, p0, :cond_29

    iget-object v0, p0, Lk/c;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    :cond_11
    new-instance v1, La9/d$a;

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    :goto_1b
    iget-object v2, p0, La9/d;->b:La9/d$a;

    iget v3, v2, La9/d$a;->b:I

    iget v2, v2, La9/d$a;->c:I

    invoke-direct {v1, v0, v3, v2}, La9/d$a;-><init>(Landroid/graphics/drawable/Drawable$ConstantState;II)V

    iput-object v1, p0, La9/d;->b:La9/d$a;

    const/4 v0, 0x1

    iput-boolean v0, p0, La9/d;->c:Z

    :cond_29
    return-object p0
.end method

###### Class a9.d.a (a9.d$a)
.class public final La9/d$a;
.super Landroid/graphics/drawable/Drawable$ConstantState;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Landroid/graphics/drawable/Drawable$ConstantState;

.field public final b:I

.field public final c:I


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable$ConstantState;II)V
    .registers 4

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable$ConstantState;-><init>()V

    iput-object p1, p0, La9/d$a;->a:Landroid/graphics/drawable/Drawable$ConstantState;

    iput p2, p0, La9/d$a;->b:I

    iput p3, p0, La9/d$a;->c:I

    return-void
.end method


# virtual methods
.method public final getChangingConfigurations()I
    .registers 2

    iget-object v0, p0, La9/d$a;->a:Landroid/graphics/drawable/Drawable$ConstantState;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable$ConstantState;->getChangingConfigurations()I

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public final newDrawable()Landroid/graphics/drawable/Drawable;
    .registers 5

    iget-object v0, p0, La9/d$a;->a:Landroid/graphics/drawable/Drawable$ConstantState;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    new-instance v1, La9/d;

    iget v2, p0, La9/d$a;->b:I

    iget v3, p0, La9/d$a;->c:I

    invoke-direct {v1, v0, v2, v3}, La9/d;-><init>(Landroid/graphics/drawable/Drawable;II)V

    return-object v1
.end method

.method public final newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;
    .registers 5

    iget-object v0, p0, La9/d$a;->a:Landroid/graphics/drawable/Drawable$ConstantState;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    new-instance v0, La9/d;

    iget v1, p0, La9/d$a;->b:I

    iget v2, p0, La9/d$a;->c:I

    invoke-direct {v0, p1, v1, v2}, La9/d;-><init>(Landroid/graphics/drawable/Drawable;II)V

    return-object v0
.end method

.method public final newDrawable(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;
    .registers 5

    iget-object v0, p0, La9/d$a;->a:Landroid/graphics/drawable/Drawable$ConstantState;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    new-instance p2, La9/d;

    iget v0, p0, La9/d$a;->b:I

    iget v1, p0, La9/d$a;->c:I

    invoke-direct {p2, p1, v0, v1}, La9/d;-><init>(Landroid/graphics/drawable/Drawable;II)V

    return-object p2
.end method
