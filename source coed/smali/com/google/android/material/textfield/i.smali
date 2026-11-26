###### Class com.google.android.material.textfield.i (com.google.android.material.textfield.i)
.class public Lcom/google/android/material/textfield/i;
.super Ll9/h;


# static fields
.field public static final synthetic I:I


# instance fields
.field public H:Lcom/google/android/material/textfield/i$a;


# virtual methods
.method public final mutate()Landroid/graphics/drawable/Drawable;
    .registers 3

    new-instance v0, Lcom/google/android/material/textfield/i$a;

    iget-object v1, p0, Lcom/google/android/material/textfield/i;->H:Lcom/google/android/material/textfield/i$a;

    invoke-direct {v0, v1}, Lcom/google/android/material/textfield/i$a;-><init>(Lcom/google/android/material/textfield/i$a;)V

    iput-object v0, p0, Lcom/google/android/material/textfield/i;->H:Lcom/google/android/material/textfield/i$a;

    return-object p0
.end method

.method public final u(FFFF)V
    .registers 7

    iget-object v0, p0, Lcom/google/android/material/textfield/i;->H:Lcom/google/android/material/textfield/i$a;

    iget-object v0, v0, Lcom/google/android/material/textfield/i$a;->r:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->left:F

    cmpl-float v1, p1, v1

    if-nez v1, :cond_1e

    iget v1, v0, Landroid/graphics/RectF;->top:F

    cmpl-float v1, p2, v1

    if-nez v1, :cond_1e

    iget v1, v0, Landroid/graphics/RectF;->right:F

    cmpl-float v1, p3, v1

    if-nez v1, :cond_1e

    iget v1, v0, Landroid/graphics/RectF;->bottom:F

    cmpl-float v1, p4, v1

    if-eqz v1, :cond_1d

    goto :goto_1e

    :cond_1d
    return-void

    :cond_1e
    :goto_1e
    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    return-void
.end method

###### Class com.google.android.material.textfield.i.a (com.google.android.material.textfield.i$a)
.class public final Lcom/google/android/material/textfield/i$a;
.super Ll9/h$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final r:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>(Lcom/google/android/material/textfield/i$a;)V
    .registers 2

    invoke-direct {p0, p1}, Ll9/h$c;-><init>(Ll9/h$c;)V

    iget-object p1, p1, Lcom/google/android/material/textfield/i$a;->r:Landroid/graphics/RectF;

    iput-object p1, p0, Lcom/google/android/material/textfield/i$a;->r:Landroid/graphics/RectF;

    return-void
.end method

.method public constructor <init>(Ll9/k;Landroid/graphics/RectF;)V
    .registers 3

    invoke-direct {p0, p1}, Ll9/h$c;-><init>(Ll9/k;)V

    iput-object p2, p0, Lcom/google/android/material/textfield/i$a;->r:Landroid/graphics/RectF;

    return-void
.end method


# virtual methods
.method public final newDrawable()Landroid/graphics/drawable/Drawable;
    .registers 2

    new-instance v0, Lcom/google/android/material/textfield/i$b;

    invoke-direct {v0, p0}, Ll9/h;-><init>(Ll9/h$c;)V

    iput-object p0, v0, Lcom/google/android/material/textfield/i;->H:Lcom/google/android/material/textfield/i$a;

    invoke-virtual {v0}, Ll9/h;->invalidateSelf()V

    return-object v0
.end method

###### Class com.google.android.material.textfield.i.b (com.google.android.material.textfield.i$b)
.class public final Lcom/google/android/material/textfield/i$b;
.super Lcom/google/android/material/textfield/i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# virtual methods
.method public final g(Landroid/graphics/Canvas;)V
    .registers 4

    iget-object v0, p0, Lcom/google/android/material/textfield/i;->H:Lcom/google/android/material/textfield/i$a;

    iget-object v0, v0, Lcom/google/android/material/textfield/i$a;->r:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-super {p0, p1}, Ll9/h;->g(Landroid/graphics/Canvas;)V

    return-void

    :cond_e
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1f

    iget-object v0, p0, Lcom/google/android/material/textfield/i;->H:Lcom/google/android/material/textfield/i$a;

    iget-object v0, v0, Lcom/google/android/material/textfield/i$a;->r:Landroid/graphics/RectF;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipOutRect(Landroid/graphics/RectF;)Z

    goto :goto_28

    :cond_1f
    iget-object v0, p0, Lcom/google/android/material/textfield/i;->H:Lcom/google/android/material/textfield/i$a;

    iget-object v0, v0, Lcom/google/android/material/textfield/i$a;->r:Landroid/graphics/RectF;

    sget-object v1, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;Landroid/graphics/Region$Op;)Z

    :goto_28
    invoke-super {p0, p1}, Ll9/h;->g(Landroid/graphics/Canvas;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method
