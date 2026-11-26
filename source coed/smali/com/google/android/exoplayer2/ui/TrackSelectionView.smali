###### Class com.google.android.exoplayer2.ui.TrackSelectionView (com.google.android.exoplayer2.ui.TrackSelectionView)
.class public Lcom/google/android/exoplayer2/ui/TrackSelectionView;
.super Landroid/widget/LinearLayout;


# instance fields
.field public final a:I

.field public final b:Landroid/view/LayoutInflater;

.field public final c:Landroid/widget/CheckedTextView;

.field public final d:Landroid/widget/CheckedTextView;

.field public final e:Lcom/google/android/exoplayer2/ui/TrackSelectionView$a;

.field public final f:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;",
            ">;"
        }
    .end annotation
.end field

.field public g:Z

.field public h:Z

.field public i:Lcom/google/android/exoplayer2/ui/k;

.field public j:[[Landroid/widget/CheckedTextView;

.field public k:Lcom/google/android/exoplayer2/trackselection/c$a;

.field public l:I

.field public m:Lcom/google/android/exoplayer2/source/TrackGroupArray;

.field public n:Z

.field public o:Lpg/g;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 9

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x1

    invoke-virtual {p0, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->f:Landroid/util/SparseArray;

    invoke-virtual {p0, v0}, Landroid/view/View;->setSaveFromParentEnabled(Z)V

    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x101030e

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v1

    invoke-virtual {v1, v0, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    iput v2, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->a:I

    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->b:Landroid/view/LayoutInflater;

    new-instance v1, Lcom/google/android/exoplayer2/ui/TrackSelectionView$a;

    invoke-direct {v1, p0}, Lcom/google/android/exoplayer2/ui/TrackSelectionView$a;-><init>(Lcom/google/android/exoplayer2/ui/TrackSelectionView;)V

    iput-object v1, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->e:Lcom/google/android/exoplayer2/ui/TrackSelectionView$a;

    new-instance v3, Lcom/google/android/exoplayer2/ui/b;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/google/android/exoplayer2/ui/b;-><init>(Landroid/content/res/Resources;)V

    iput-object v3, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->i:Lcom/google/android/exoplayer2/ui/k;

    sget-object v3, Lcom/google/android/exoplayer2/source/TrackGroupArray;->d:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iput-object v3, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->m:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    const v3, 0x109000f

    invoke-virtual {p1, v3, p0, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/CheckedTextView;

    iput-object v4, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->c:Landroid/widget/CheckedTextView;

    invoke-virtual {v4, v2}, Landroid/view/View;->setBackgroundResource(I)V

    const v5, 0x7f1301cb

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(I)V

    invoke-virtual {v4, v0}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v4, p2}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v4, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/widget/CheckedTextView;->setVisibility(I)V

    invoke-virtual {p0, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const v4, 0x7f0d0085

    invoke-virtual {p1, v4, p0, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v4

    invoke-virtual {p0, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {p1, v3, p0, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckedTextView;

    iput-object p1, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->d:Landroid/widget/CheckedTextView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setBackgroundResource(I)V

    const v2, 0x7f1301ca

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public final a(I)Z
    .registers 16
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "mappedTrackInfo"
        }
    .end annotation

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->g:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_7e

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->m:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v0, v0, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:[Lcom/google/android/exoplayer2/source/TrackGroup;

    aget-object v0, v0, p1

    iget v0, v0, Lcom/google/android/exoplayer2/source/TrackGroup;->a:I

    const/4 v2, 0x1

    if-le v0, v2, :cond_7e

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->k:Lcom/google/android/exoplayer2/trackselection/c$a;

    iget v3, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->l:I

    iget-object v4, v0, Lcom/google/android/exoplayer2/trackselection/c$a;->c:[Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v5, v0, Lcom/google/android/exoplayer2/trackselection/c$a;->e:[[[I

    aget-object v6, v4, v3

    iget-object v6, v6, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:[Lcom/google/android/exoplayer2/source/TrackGroup;

    aget-object v6, v6, p1

    iget v6, v6, Lcom/google/android/exoplayer2/source/TrackGroup;->a:I

    new-array v7, v6, [I

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_24
    if-ge v8, v6, :cond_3a

    aget-object v10, v5, v3

    aget-object v10, v10, p1

    aget v10, v10, v8

    and-int/lit8 v10, v10, 0x7

    const/4 v11, 0x4

    if-eq v10, v11, :cond_32

    goto :goto_37

    :cond_32
    add-int/lit8 v10, v9, 0x1

    aput v8, v7, v9

    move v9, v10

    :goto_37
    add-int/lit8 v8, v8, 0x1

    goto :goto_24

    :cond_3a
    invoke-static {v7, v9}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v6

    const/16 v7, 0x10

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_44
    array-length v12, v6

    if-ge v9, v12, :cond_71

    aget v12, v6, v9

    aget-object v13, v4, v3

    iget-object v13, v13, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:[Lcom/google/android/exoplayer2/source/TrackGroup;

    aget-object v13, v13, p1

    iget-object v13, v13, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    aget-object v12, v13, v12

    iget-object v12, v12, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    add-int/lit8 v13, v11, 0x1

    if-nez v11, :cond_5b

    move-object v8, v12

    goto :goto_61

    :cond_5b
    invoke-static {v8, v12}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    xor-int/2addr v11, v2

    or-int/2addr v10, v11

    :goto_61
    aget-object v11, v5, v3

    aget-object v11, v11, p1

    aget v11, v11, v9

    and-int/lit8 v11, v11, 0x18

    invoke-static {v7, v11}, Ljava/lang/Math;->min(II)I

    move-result v7

    add-int/lit8 v9, v9, 0x1

    move v11, v13

    goto :goto_44

    :cond_71
    if-eqz v10, :cond_7b

    iget-object p1, v0, Lcom/google/android/exoplayer2/trackselection/c$a;->d:[I

    aget p1, p1, v3

    invoke-static {v7, p1}, Ljava/lang/Math;->min(II)I

    move-result v7

    :cond_7b
    if-eqz v7, :cond_7e

    return v2

    :cond_7e
    return v1
.end method

.method public final b()V
    .registers 13

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->c:Landroid/widget/CheckedTextView;

    iget-boolean v1, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->n:Z

    invoke-virtual {v0, v1}, Landroid/widget/CheckedTextView;->setChecked(Z)V

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->n:Z

    iget-object v1, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->f:Landroid/util/SparseArray;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_17

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-nez v0, :cond_17

    const/4 v0, 0x1

    goto :goto_18

    :cond_17
    const/4 v0, 0x0

    :goto_18
    iget-object v4, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->d:Landroid/widget/CheckedTextView;

    invoke-virtual {v4, v0}, Landroid/widget/CheckedTextView;->setChecked(Z)V

    const/4 v0, 0x0

    :goto_1e
    iget-object v4, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->j:[[Landroid/widget/CheckedTextView;

    array-length v4, v4

    if-ge v0, v4, :cond_65

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;

    const/4 v5, 0x0

    :goto_2a
    iget-object v6, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->j:[[Landroid/widget/CheckedTextView;

    aget-object v6, v6, v0

    array-length v7, v6

    if-ge v5, v7, :cond_62

    if-eqz v4, :cond_5a

    aget-object v6, v6, v5

    invoke-virtual {v6}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v6, Lcom/google/android/exoplayer2/ui/TrackSelectionView$b;

    iget-object v7, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->j:[[Landroid/widget/CheckedTextView;

    aget-object v7, v7, v0

    aget-object v7, v7, v5

    iget v6, v6, Lcom/google/android/exoplayer2/ui/TrackSelectionView$b;->b:I

    iget-object v8, v4, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;->b:[I

    array-length v9, v8

    const/4 v10, 0x0

    :goto_4a
    if-ge v10, v9, :cond_55

    aget v11, v8, v10

    if-ne v11, v6, :cond_52

    const/4 v6, 0x1

    goto :goto_56

    :cond_52
    add-int/lit8 v10, v10, 0x1

    goto :goto_4a

    :cond_55
    const/4 v6, 0x0

    :goto_56
    invoke-virtual {v7, v6}, Landroid/widget/CheckedTextView;->setChecked(Z)V

    goto :goto_5f

    :cond_5a
    aget-object v6, v6, v5

    invoke-virtual {v6, v3}, Landroid/widget/CheckedTextView;->setChecked(Z)V

    :goto_5f
    add-int/lit8 v5, v5, 0x1

    goto :goto_2a

    :cond_62
    add-int/lit8 v0, v0, 0x1

    goto :goto_1e

    :cond_65
    return-void
.end method

.method public final c()V
    .registers 12

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_6
    const/4 v2, 0x3

    if-lt v0, v2, :cond_f

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->removeViewAt(I)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    :cond_f
    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->k:Lcom/google/android/exoplayer2/trackselection/c$a;

    iget-object v2, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->d:Landroid/widget/CheckedTextView;

    iget-object v3, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->c:Landroid/widget/CheckedTextView;

    const/4 v4, 0x0

    if-nez v0, :cond_1f

    invoke-virtual {v3, v4}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setEnabled(Z)V

    return-void

    :cond_1f
    invoke-virtual {v3, v1}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->k:Lcom/google/android/exoplayer2/trackselection/c$a;

    iget v2, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->l:I

    iget-object v0, v0, Lcom/google/android/exoplayer2/trackselection/c$a;->c:[Lcom/google/android/exoplayer2/source/TrackGroupArray;

    aget-object v0, v0, v2

    iput-object v0, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->m:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget v0, v0, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    new-array v2, v0, [[Landroid/widget/CheckedTextView;

    iput-object v2, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->j:[[Landroid/widget/CheckedTextView;

    iget-boolean v2, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->h:Z

    if-eqz v2, :cond_3d

    if-le v0, v1, :cond_3d

    const/4 v0, 0x1

    goto :goto_3e

    :cond_3d
    const/4 v0, 0x0

    :goto_3e
    const/4 v2, 0x0

    :goto_3f
    iget-object v3, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->m:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget v5, v3, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    if-ge v2, v5, :cond_d4

    iget-object v3, v3, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:[Lcom/google/android/exoplayer2/source/TrackGroup;

    aget-object v3, v3, v2

    invoke-virtual {p0, v2}, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->a(I)Z

    move-result v5

    iget-object v6, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->j:[[Landroid/widget/CheckedTextView;

    iget v7, v3, Lcom/google/android/exoplayer2/source/TrackGroup;->a:I

    new-array v8, v7, [Landroid/widget/CheckedTextView;

    aput-object v8, v6, v2

    new-array v6, v7, [Lcom/google/android/exoplayer2/ui/TrackSelectionView$b;

    const/4 v8, 0x0

    :goto_58
    iget v9, v3, Lcom/google/android/exoplayer2/source/TrackGroup;->a:I

    if-ge v8, v9, :cond_6a

    new-instance v9, Lcom/google/android/exoplayer2/ui/TrackSelectionView$b;

    iget-object v10, v3, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    aget-object v10, v10, v8

    invoke-direct {v9, v2, v8, v10}, Lcom/google/android/exoplayer2/ui/TrackSelectionView$b;-><init>(IILcom/google/android/exoplayer2/Format;)V

    aput-object v9, v6, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_58

    :cond_6a
    const/4 v3, 0x0

    :goto_6b
    if-ge v3, v7, :cond_d0

    iget-object v8, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->b:Landroid/view/LayoutInflater;

    if-nez v3, :cond_7b

    const v9, 0x7f0d0085

    invoke-virtual {v8, v9, p0, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v9

    invoke-virtual {p0, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_7b
    if-nez v5, :cond_84

    if-eqz v0, :cond_80

    goto :goto_84

    :cond_80
    const v9, 0x109000f

    goto :goto_87

    :cond_84
    :goto_84
    const v9, 0x1090010

    :goto_87
    invoke-virtual {v8, v9, p0, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/CheckedTextView;

    iget v9, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->a:I

    invoke-virtual {v8, v9}, Landroid/view/View;->setBackgroundResource(I)V

    iget-object v9, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->i:Lcom/google/android/exoplayer2/ui/k;

    aget-object v10, v6, v3

    iget-object v10, v10, Lcom/google/android/exoplayer2/ui/TrackSelectionView$b;->c:Lcom/google/android/exoplayer2/Format;

    invoke-interface {v9, v10}, Lcom/google/android/exoplayer2/ui/k;->j(Lcom/google/android/exoplayer2/Format;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    aget-object v9, v6, v3

    invoke-virtual {v8, v9}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v9, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->k:Lcom/google/android/exoplayer2/trackselection/c$a;

    iget v10, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->l:I

    iget-object v9, v9, Lcom/google/android/exoplayer2/trackselection/c$a;->e:[[[I

    aget-object v9, v9, v10

    aget-object v9, v9, v2

    aget v9, v9, v3

    and-int/lit8 v9, v9, 0x7

    const/4 v10, 0x4

    if-ne v9, v10, :cond_be

    invoke-virtual {v8, v1}, Landroid/view/View;->setFocusable(Z)V

    iget-object v9, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->e:Lcom/google/android/exoplayer2/ui/TrackSelectionView$a;

    invoke-virtual {v8, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_c4

    :cond_be
    invoke-virtual {v8, v4}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v8, v4}, Landroid/view/View;->setEnabled(Z)V

    :goto_c4
    iget-object v9, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->j:[[Landroid/widget/CheckedTextView;

    aget-object v9, v9, v2

    aput-object v8, v9, v3

    invoke-virtual {p0, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_6b

    :cond_d0
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_3f

    :cond_d4
    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->b()V

    return-void
.end method

.method public getIsDisabled()Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->n:Z

    return v0
.end method

.method public getOverrides()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->f:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    :goto_c
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_1e

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_1e
    return-object v0
.end method

.method public setAllowAdaptiveSelections(Z)V
    .registers 3

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->g:Z

    if-eq v0, p1, :cond_9

    iput-boolean p1, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->g:Z

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->c()V

    :cond_9
    return-void
.end method

.method public setAllowMultipleOverrides(Z)V
    .registers 4

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->h:Z

    if-eq v0, p1, :cond_21

    iput-boolean p1, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->h:Z

    if-nez p1, :cond_1e

    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->f:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1e

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v0

    sub-int/2addr v0, v1

    :goto_16
    if-lez v0, :cond_1e

    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->remove(I)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_16

    :cond_1e
    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->c()V

    :cond_21
    return-void
.end method

.method public setShowDisableOption(Z)V
    .registers 3

    if-eqz p1, :cond_4

    const/4 p1, 0x0

    goto :goto_6

    :cond_4
    const/16 p1, 0x8

    :goto_6
    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->c:Landroid/widget/CheckedTextView;

    invoke-virtual {v0, p1}, Landroid/widget/CheckedTextView;->setVisibility(I)V

    return-void
.end method

.method public setTrackNameProvider(Lcom/google/android/exoplayer2/ui/k;)V
    .registers 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->i:Lcom/google/android/exoplayer2/ui/k;

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->c()V

    return-void
.end method

###### Class com.google.android.exoplayer2.ui.TrackSelectionView.a (com.google.android.exoplayer2.ui.TrackSelectionView$a)
.class public final Lcom/google/android/exoplayer2/ui/TrackSelectionView$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final synthetic a:Lcom/google/android/exoplayer2/ui/TrackSelectionView;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/ui/TrackSelectionView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView$a;->a:Lcom/google/android/exoplayer2/ui/TrackSelectionView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 14

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView$a;->a:Lcom/google/android/exoplayer2/ui/TrackSelectionView;

    iget-object v1, v0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->f:Landroid/util/SparseArray;

    iget-object v2, v0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->c:Landroid/widget/CheckedTextView;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne p1, v2, :cond_11

    iput-boolean v3, v0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->n:Z

    invoke-virtual {v1}, Landroid/util/SparseArray;->clear()V

    goto/16 :goto_bc

    :cond_11
    iget-object v2, v0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->d:Landroid/widget/CheckedTextView;

    if-ne p1, v2, :cond_1c

    iput-boolean v4, v0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->n:Z

    invoke-virtual {v1}, Landroid/util/SparseArray;->clear()V

    goto/16 :goto_bc

    :cond_1c
    iput-boolean v4, v0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->n:Z

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v2, Lcom/google/android/exoplayer2/ui/TrackSelectionView$b;

    iget v5, v2, Lcom/google/android/exoplayer2/ui/TrackSelectionView$b;->a:I

    iget v2, v2, Lcom/google/android/exoplayer2/ui/TrackSelectionView$b;->b:I

    invoke-virtual {v1, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;

    iget-object v7, v0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->k:Lcom/google/android/exoplayer2/trackselection/c$a;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v6, :cond_53

    iget-boolean p1, v0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->h:Z

    if-nez p1, :cond_45

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result p1

    if-lez p1, :cond_45

    invoke-virtual {v1}, Landroid/util/SparseArray;->clear()V

    :cond_45
    new-instance p1, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-direct {p1, v5, v2}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;-><init>(I[I)V

    invoke-virtual {v1, v5, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto/16 :goto_bc

    :cond_53
    iget v7, v6, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;->c:I

    iget-object v6, v6, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;->b:[I

    check-cast p1, Landroid/widget/CheckedTextView;

    invoke-virtual {p1}, Landroid/widget/CheckedTextView;->isChecked()Z

    move-result p1

    invoke-virtual {v0, v5}, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->a(I)Z

    move-result v8

    if-nez v8, :cond_70

    iget-boolean v9, v0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->h:Z

    if-eqz v9, :cond_6e

    iget-object v9, v0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->m:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget v9, v9, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    if-le v9, v3, :cond_6e

    goto :goto_70

    :cond_6e
    const/4 v9, 0x0

    goto :goto_71

    :cond_70
    :goto_70
    const/4 v9, 0x1

    :goto_71
    if-eqz p1, :cond_99

    if-eqz v9, :cond_99

    if-ne v7, v3, :cond_7b

    invoke-virtual {v1, v5}, Landroid/util/SparseArray;->remove(I)V

    goto :goto_bc

    :cond_7b
    array-length p1, v6

    sub-int/2addr p1, v3

    new-array p1, p1, [I

    array-length v7, v6

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_82
    if-ge v8, v7, :cond_90

    aget v10, v6, v8

    if-eq v10, v2, :cond_8d

    add-int/lit8 v11, v9, 0x1

    aput v10, p1, v9

    move v9, v11

    :cond_8d
    add-int/lit8 v8, v8, 0x1

    goto :goto_82

    :cond_90
    new-instance v2, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;

    invoke-direct {v2, v5, p1}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;-><init>(I[I)V

    invoke-virtual {v1, v5, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_bc

    :cond_99
    if-nez p1, :cond_bc

    if-eqz v8, :cond_b0

    array-length p1, v6

    add-int/2addr p1, v3

    invoke-static {v6, p1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p1

    array-length v6, p1

    sub-int/2addr v6, v3

    aput v2, p1, v6

    new-instance v2, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;

    invoke-direct {v2, v5, p1}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;-><init>(I[I)V

    invoke-virtual {v1, v5, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_bc

    :cond_b0
    new-instance p1, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-direct {p1, v5, v2}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;-><init>(I[I)V

    invoke-virtual {v1, v5, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_bc
    :goto_bc
    invoke-virtual {v0}, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->b()V

    iget-object p1, v0, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->o:Lpg/g;

    if-eqz p1, :cond_143

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->getIsDisabled()Z

    move-result v1

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->getOverrides()Ljava/util/List;

    move-result-object v0

    iget-object v2, p1, Lpg/g;->a:Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    iget v5, p1, Lpg/g;->b:I

    iget-object v6, p1, Lpg/g;->c:Lpc/l;

    iget-object v7, p1, Lpg/g;->d:Lcom/google/android/exoplayer2/trackselection/c$a;

    iget-object v8, p1, Lpg/g;->e:Lpg/e$d;

    iget-object p1, p1, Lpg/g;->f:Landroidx/appcompat/app/g;

    new-instance v9, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;

    invoke-direct {v9, v2}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;-><init>(Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)V

    iget-object v2, v9, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;->H:Landroid/util/SparseArray;

    invoke-virtual {v2, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map;

    if-eqz v10, :cond_f0

    invoke-interface {v10}, Ljava/util/Map;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_ed

    goto :goto_f0

    :cond_ed
    invoke-virtual {v2, v5}, Landroid/util/SparseArray;->remove(I)V

    :cond_f0
    :goto_f0
    iget-object v2, v9, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;->I:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, v5}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v10

    if-ne v10, v1, :cond_f9

    goto :goto_102

    :cond_f9
    if-eqz v1, :cond_ff

    invoke-virtual {v2, v5, v3}, Landroid/util/SparseBooleanArray;->put(IZ)V

    goto :goto_102

    :cond_ff
    invoke-virtual {v2, v5}, Landroid/util/SparseBooleanArray;->delete(I)V

    :goto_102
    const/4 v2, 0x0

    if-eqz v1, :cond_109

    invoke-interface {v6, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_136

    :cond_109
    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_133

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;

    iget-object v1, v7, Lcom/google/android/exoplayer2/trackselection/c$a;->c:[Lcom/google/android/exoplayer2/source/TrackGroupArray;

    aget-object v1, v1, v5

    invoke-virtual {v9, v5, v1, v0}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;->d(ILcom/google/android/exoplayer2/source/TrackGroupArray;Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;)V

    iget v1, v0, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;->a:I

    iget-object v0, v0, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;->b:[I

    aget v0, v0, v4

    new-instance v3, Lqg/d;

    mul-int/lit8 v1, v1, 0x64

    add-int/2addr v1, v0

    const-string v0, ""

    invoke-direct {v3, v0, v1, v0, v2}, Lqg/d;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-interface {v6, v3}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_136

    :cond_133
    invoke-interface {v6, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_136
    iget-object v0, v8, Lpg/e$d;->a:Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;

    new-instance v1, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    invoke-direct {v1, v9}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;-><init>(Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;)V

    invoke-virtual {v0, v1}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;->j(Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)V

    invoke-virtual {p1}, Landroidx/appcompat/app/w;->dismiss()V

    :cond_143
    return-void
.end method

###### Class com.google.android.exoplayer2.ui.TrackSelectionView.b (com.google.android.exoplayer2.ui.TrackSelectionView$b)
.class public final Lcom/google/android/exoplayer2/ui/TrackSelectionView$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final c:Lcom/google/android/exoplayer2/Format;


# direct methods
.method public constructor <init>(IILcom/google/android/exoplayer2/Format;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView$b;->a:I

    iput p2, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView$b;->b:I

    iput-object p3, p0, Lcom/google/android/exoplayer2/ui/TrackSelectionView$b;->c:Lcom/google/android/exoplayer2/Format;

    return-void
.end method
