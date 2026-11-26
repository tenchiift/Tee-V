###### Class d9.k (d9.k)
.class public final Ld9/k;
.super Ljava/lang/Object;

# interfaces
.implements Lt0/t;


# instance fields
.field public final synthetic a:Ls8/b;

.field public final synthetic b:Ld9/m$a;


# direct methods
.method public constructor <init>(Ls8/b;Ld9/m$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld9/k;->a:Ls8/b;

    iput-object p2, p0, Ld9/k;->b:Ld9/m$a;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;Lt0/x0;)Lt0/x0;
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v0, Ld9/k;->b:Ld9/m$a;

    iget v4, v3, Ld9/m$a;->a:I

    iget v5, v3, Ld9/m$a;->b:I

    iget v3, v3, Ld9/m$a;->c:I

    iget-object v6, v2, Lt0/x0;->a:Lt0/x0$o;

    const/16 v7, 0x207

    invoke-virtual {v6, v7}, Lt0/x0$o;->f(I)Ll0/b;

    move-result-object v7

    const/16 v8, 0x20

    invoke-virtual {v6, v8}, Lt0/x0$o;->f(I)Ll0/b;

    move-result-object v6

    iget-object v8, v0, Ld9/k;->a:Ls8/b;

    iget-object v9, v8, Ls8/b;->b:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    iget v10, v7, Ll0/b;->b:I

    iget v11, v7, Ll0/b;->c:I

    iget v12, v7, Ll0/b;->a:I

    iput v10, v9, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->w:I

    invoke-virtual {v1}, Landroid/view/View;->getLayoutDirection()I

    move-result v10

    const/4 v14, 0x1

    if-ne v10, v14, :cond_31

    const/4 v10, 0x1

    goto :goto_32

    :cond_31
    const/4 v10, 0x0

    :goto_32
    invoke-virtual {v1}, Landroid/view/View;->getPaddingBottom()I

    move-result v15

    invoke-virtual {v1}, Landroid/view/View;->getPaddingLeft()I

    move-result v16

    invoke-virtual {v1}, Landroid/view/View;->getPaddingRight()I

    move-result v17

    iget-boolean v13, v9, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->o:Z

    if-eqz v13, :cond_49

    invoke-virtual {v2}, Lt0/x0;->a()I

    move-result v15

    iput v15, v9, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->v:I

    add-int/2addr v15, v3

    :cond_49
    iget-boolean v3, v9, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->p:Z

    if-eqz v3, :cond_54

    if-eqz v10, :cond_51

    move v3, v5

    goto :goto_52

    :cond_51
    move v3, v4

    :goto_52
    add-int v16, v3, v12

    :cond_54
    move/from16 v3, v16

    iget-boolean v14, v9, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->q:Z

    if-eqz v14, :cond_60

    if-eqz v10, :cond_5d

    goto :goto_5e

    :cond_5d
    move v4, v5

    :goto_5e
    add-int v17, v4, v11

    :cond_60
    move/from16 v4, v17

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup$MarginLayoutParams;

    iget-boolean v10, v9, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->s:Z

    if-eqz v10, :cond_75

    iget v10, v5, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-eq v10, v12, :cond_75

    iput v12, v5, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    const/16 v18, 0x1

    goto :goto_77

    :cond_75
    const/16 v18, 0x0

    :goto_77
    iget-boolean v10, v9, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->t:Z

    if-eqz v10, :cond_83

    iget v10, v5, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-eq v10, v11, :cond_83

    iput v11, v5, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    const/16 v18, 0x1

    :cond_83
    iget-boolean v10, v9, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->u:Z

    if-eqz v10, :cond_91

    iget v10, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v7, v7, Ll0/b;->b:I

    if-eq v10, v7, :cond_91

    iput v7, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    const/4 v14, 0x1

    goto :goto_93

    :cond_91
    move/from16 v14, v18

    :goto_93
    if-eqz v14, :cond_98

    invoke-virtual {v1, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_98
    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v5

    invoke-virtual {v1, v3, v5, v4, v15}, Landroid/view/View;->setPadding(IIII)V

    iget-boolean v1, v8, Ls8/b;->a:Z

    if-eqz v1, :cond_a7

    iget v3, v6, Ll0/b;->d:I

    iput v3, v9, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->m:I

    :cond_a7
    if-nez v13, :cond_ad

    if-eqz v1, :cond_ac

    goto :goto_ad

    :cond_ac
    return-object v2

    :cond_ad
    :goto_ad
    invoke-virtual {v9}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->M()V

    return-object v2
.end method
