###### Class com.google.android.material.datepicker.r (com.google.android.material.datepicker.r)
.class public final Lcom/google/android/material/datepicker/r;
.super Ljava/lang/Object;

# interfaces
.implements Lt0/t;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/view/View;

.field public final synthetic c:I

.field public final synthetic d:I

.field public final synthetic e:I


# direct methods
.method public constructor <init>(Landroid/view/View;IIII)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lcom/google/android/material/datepicker/r;->a:I

    iput-object p1, p0, Lcom/google/android/material/datepicker/r;->b:Landroid/view/View;

    iput p3, p0, Lcom/google/android/material/datepicker/r;->c:I

    iput p4, p0, Lcom/google/android/material/datepicker/r;->d:I

    iput p5, p0, Lcom/google/android/material/datepicker/r;->e:I

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;Lt0/x0;)Lt0/x0;
    .registers 7

    const/16 p1, 0x207

    iget-object v0, p2, Lt0/x0;->a:Lt0/x0$o;

    invoke-virtual {v0, p1}, Lt0/x0$o;->f(I)Ll0/b;

    move-result-object p1

    iget-object v0, p0, Lcom/google/android/material/datepicker/r;->b:Landroid/view/View;

    iget v1, p0, Lcom/google/android/material/datepicker/r;->a:I

    if-ltz v1, :cond_1e

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v3, p1, Ll0/b;->b:I

    add-int/2addr v1, v3

    iput v1, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1e
    iget v1, p0, Lcom/google/android/material/datepicker/r;->c:I

    iget v2, p1, Ll0/b;->a:I

    add-int/2addr v1, v2

    iget v2, p0, Lcom/google/android/material/datepicker/r;->d:I

    iget v3, p1, Ll0/b;->b:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/google/android/material/datepicker/r;->e:I

    iget p1, p1, Ll0/b;->c:I

    add-int/2addr v3, p1

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result p1

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/view/View;->setPadding(IIII)V

    return-object p2
.end method
