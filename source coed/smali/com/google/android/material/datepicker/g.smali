###### Class com.google.android.material.datepicker.g (com.google.android.material.datepicker.g)
.class public final Lcom/google/android/material/datepicker/g;
.super Lcom/google/android/material/datepicker/z;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<S:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/google/android/material/datepicker/z<",
        "TS;>;"
    }
.end annotation


# instance fields
.field public W:I

.field public X:Lcom/google/android/material/datepicker/DateSelector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/material/datepicker/DateSelector<",
            "TS;>;"
        }
    .end annotation
.end field

.field public Y:Lcom/google/android/material/datepicker/CalendarConstraints;

.field public Z:Lcom/google/android/material/datepicker/DayViewDecorator;

.field public a0:Lcom/google/android/material/datepicker/Month;

.field public b0:Lcom/google/android/material/datepicker/g$d;

.field public c0:Lcom/google/android/material/datepicker/b;

.field public d0:Landroidx/recyclerview/widget/RecyclerView;

.field public e0:Landroidx/recyclerview/widget/RecyclerView;

.field public f0:Landroid/view/View;

.field public g0:Landroid/view/View;

.field public h0:Landroid/view/View;

.field public i0:Landroid/view/View;

.field public j0:Lcom/google/android/material/button/MaterialButton;

.field public k0:Landroid/view/accessibility/AccessibilityManager;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/google/android/material/datepicker/z;-><init>()V

    return-void
.end method


# virtual methods
.method public final E(Landroid/os/Bundle;)V
    .registers 4

    const-string v0, "THEME_RES_ID_KEY"

    iget v1, p0, Lcom/google/android/material/datepicker/g;->W:I

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "GRID_SELECTOR_KEY"

    iget-object v1, p0, Lcom/google/android/material/datepicker/g;->X:Lcom/google/android/material/datepicker/DateSelector;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v0, "CALENDAR_CONSTRAINTS_KEY"

    iget-object v1, p0, Lcom/google/android/material/datepicker/g;->Y:Lcom/google/android/material/datepicker/CalendarConstraints;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v0, "DAY_VIEW_DECORATOR_KEY"

    iget-object v1, p0, Lcom/google/android/material/datepicker/g;->Z:Lcom/google/android/material/datepicker/DayViewDecorator;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v0, "CURRENT_MONTH_KEY"

    iget-object v1, p0, Lcom/google/android/material/datepicker/g;->a0:Lcom/google/android/material/datepicker/Month;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    return-void
.end method

.method public final P(Lcom/google/android/material/datepicker/s$a;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/datepicker/z;->V:Ljava/util/LinkedHashSet;

    invoke-virtual {v0, p1}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final Q(Lcom/google/android/material/datepicker/Month;)V
    .registers 8

    iget-object v0, p0, Lcom/google/android/material/datepicker/g;->e0:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$f;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/datepicker/x;

    iget-object v1, v0, Lcom/google/android/material/datepicker/x;->i:Lcom/google/android/material/datepicker/CalendarConstraints;

    iget-object v1, v1, Lcom/google/android/material/datepicker/CalendarConstraints;->a:Lcom/google/android/material/datepicker/Month;

    invoke-virtual {v1, p1}, Lcom/google/android/material/datepicker/Month;->f(Lcom/google/android/material/datepicker/Month;)I

    move-result v1

    iget-object v2, p0, Lcom/google/android/material/datepicker/g;->k0:Landroid/view/accessibility/AccessibilityManager;

    if-eqz v2, :cond_22

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_22

    iput-object p1, p0, Lcom/google/android/material/datepicker/g;->a0:Lcom/google/android/material/datepicker/Month;

    iget-object p1, p0, Lcom/google/android/material/datepicker/g;->e0:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->k0(I)V

    goto :goto_76

    :cond_22
    iget-object v2, p0, Lcom/google/android/material/datepicker/g;->a0:Lcom/google/android/material/datepicker/Month;

    iget-object v0, v0, Lcom/google/android/material/datepicker/x;->i:Lcom/google/android/material/datepicker/CalendarConstraints;

    iget-object v0, v0, Lcom/google/android/material/datepicker/CalendarConstraints;->a:Lcom/google/android/material/datepicker/Month;

    invoke-virtual {v0, v2}, Lcom/google/android/material/datepicker/Month;->f(Lcom/google/android/material/datepicker/Month;)I

    move-result v0

    sub-int v0, v1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x3

    if-le v2, v5, :cond_39

    const/4 v2, 0x1

    goto :goto_3a

    :cond_39
    const/4 v2, 0x0

    :goto_3a
    if-lez v0, :cond_3d

    const/4 v3, 0x1

    :cond_3d
    iput-object p1, p0, Lcom/google/android/material/datepicker/g;->a0:Lcom/google/android/material/datepicker/Month;

    if-eqz v2, :cond_56

    if-eqz v3, :cond_56

    iget-object p1, p0, Lcom/google/android/material/datepicker/g;->e0:Landroidx/recyclerview/widget/RecyclerView;

    add-int/lit8 v0, v1, -0x3

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->k0(I)V

    iget-object p1, p0, Lcom/google/android/material/datepicker/g;->e0:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v0, Lcom/google/android/material/datepicker/f;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, p0}, Lcom/google/android/material/datepicker/f;-><init>(IILjava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_76

    :cond_56
    if-eqz v2, :cond_6b

    iget-object p1, p0, Lcom/google/android/material/datepicker/g;->e0:Landroidx/recyclerview/widget/RecyclerView;

    add-int/lit8 v0, v1, 0x3

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->k0(I)V

    iget-object p1, p0, Lcom/google/android/material/datepicker/g;->e0:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v0, Lcom/google/android/material/datepicker/f;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, p0}, Lcom/google/android/material/datepicker/f;-><init>(IILjava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_76

    :cond_6b
    iget-object p1, p0, Lcom/google/android/material/datepicker/g;->e0:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v0, Lcom/google/android/material/datepicker/f;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, p0}, Lcom/google/android/material/datepicker/f;-><init>(IILjava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :goto_76
    invoke-virtual {p0, v1}, Lcom/google/android/material/datepicker/g;->S(I)V

    return-void
.end method

.method public final R(Lcom/google/android/material/datepicker/g$d;)V
    .registers 6

    iput-object p1, p0, Lcom/google/android/material/datepicker/g;->b0:Lcom/google/android/material/datepicker/g$d;

    sget-object v0, Lcom/google/android/material/datepicker/g$d;->b:Lcom/google/android/material/datepicker/g$d;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-ne p1, v0, :cond_3c

    iget-object p1, p0, Lcom/google/android/material/datepicker/g;->d0:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$o;

    move-result-object p1

    iget-object v0, p0, Lcom/google/android/material/datepicker/g;->d0:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$f;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/datepicker/f0;

    iget-object v3, p0, Lcom/google/android/material/datepicker/g;->a0:Lcom/google/android/material/datepicker/Month;

    iget v3, v3, Lcom/google/android/material/datepicker/Month;->c:I

    iget-object v0, v0, Lcom/google/android/material/datepicker/f0;->i:Lcom/google/android/material/datepicker/g;

    iget-object v0, v0, Lcom/google/android/material/datepicker/g;->Y:Lcom/google/android/material/datepicker/CalendarConstraints;

    iget-object v0, v0, Lcom/google/android/material/datepicker/CalendarConstraints;->a:Lcom/google/android/material/datepicker/Month;

    iget v0, v0, Lcom/google/android/material/datepicker/Month;->c:I

    sub-int/2addr v3, v0

    invoke-virtual {p1, v3}, Landroidx/recyclerview/widget/RecyclerView$o;->C0(I)V

    iget-object p1, p0, Lcom/google/android/material/datepicker/g;->h0:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/google/android/material/datepicker/g;->i0:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/google/android/material/datepicker/g;->f0:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/google/android/material/datepicker/g;->g0:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_3c
    sget-object v0, Lcom/google/android/material/datepicker/g$d;->a:Lcom/google/android/material/datepicker/g$d;

    if-ne p1, v0, :cond_59

    iget-object p1, p0, Lcom/google/android/material/datepicker/g;->h0:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/google/android/material/datepicker/g;->i0:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/google/android/material/datepicker/g;->f0:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/google/android/material/datepicker/g;->g0:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/google/android/material/datepicker/g;->a0:Lcom/google/android/material/datepicker/Month;

    invoke-virtual {p0, p1}, Lcom/google/android/material/datepicker/g;->Q(Lcom/google/android/material/datepicker/Month;)V

    :cond_59
    return-void
.end method

.method public final S(I)V
    .registers 7

    iget-object v0, p0, Lcom/google/android/material/datepicker/g;->g0:Landroid/view/View;

    add-int/lit8 v1, p1, 0x1

    iget-object v2, p0, Lcom/google/android/material/datepicker/g;->e0:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$f;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$f;->getItemCount()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ge v1, v2, :cond_14

    const/4 v1, 0x1

    goto :goto_15

    :cond_14
    const/4 v1, 0x0

    :goto_15
    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, p0, Lcom/google/android/material/datepicker/g;->f0:Landroid/view/View;

    sub-int/2addr p1, v4

    if-ltz p1, :cond_1e

    const/4 v3, 0x1

    :cond_1e
    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method public final w(Landroid/os/Bundle;)V
    .registers 3

    invoke-super {p0, p1}, Landroidx/fragment/app/c;->w(Landroid/os/Bundle;)V

    if-nez p1, :cond_7

    iget-object p1, p0, Landroidx/fragment/app/c;->f:Landroid/os/Bundle;

    :cond_7
    const-string v0, "THEME_RES_ID_KEY"

    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/google/android/material/datepicker/g;->W:I

    const-string v0, "GRID_SELECTOR_KEY"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/datepicker/DateSelector;

    iput-object v0, p0, Lcom/google/android/material/datepicker/g;->X:Lcom/google/android/material/datepicker/DateSelector;

    const-string v0, "CALENDAR_CONSTRAINTS_KEY"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/datepicker/CalendarConstraints;

    iput-object v0, p0, Lcom/google/android/material/datepicker/g;->Y:Lcom/google/android/material/datepicker/CalendarConstraints;

    const-string v0, "DAY_VIEW_DECORATOR_KEY"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/datepicker/DayViewDecorator;

    iput-object v0, p0, Lcom/google/android/material/datepicker/g;->Z:Lcom/google/android/material/datepicker/DayViewDecorator;

    const-string v0, "CURRENT_MONTH_KEY"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/datepicker/Month;

    iput-object p1, p0, Lcom/google/android/material/datepicker/g;->a0:Lcom/google/android/material/datepicker/Month;

    return-void
.end method

.method public final x(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 14

    new-instance v1, Landroid/view/ContextThemeWrapper;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->j()Landroid/content/Context;

    move-result-object p3

    iget v0, p0, Lcom/google/android/material/datepicker/g;->W:I

    invoke-direct {v1, p3, v0}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    new-instance p3, Lcom/google/android/material/datepicker/b;

    invoke-direct {p3, v1}, Lcom/google/android/material/datepicker/b;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/google/android/material/datepicker/g;->c0:Lcom/google/android/material/datepicker/b;

    invoke-virtual {p1, v1}, Landroid/view/LayoutInflater;->cloneInContext(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-virtual {p0}, Landroidx/fragment/app/c;->L()Landroid/content/Context;

    move-result-object p3

    const-string v0, "accessibility"

    invoke-virtual {p3, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/accessibility/AccessibilityManager;

    iput-object p3, p0, Lcom/google/android/material/datepicker/g;->k0:Landroid/view/accessibility/AccessibilityManager;

    iget-object p3, p0, Lcom/google/android/material/datepicker/g;->Y:Lcom/google/android/material/datepicker/CalendarConstraints;

    iget-object p3, p3, Lcom/google/android/material/datepicker/CalendarConstraints;->a:Lcom/google/android/material/datepicker/Month;

    const v6, 0x101020d

    invoke-static {v6, v1}, Lcom/google/android/material/datepicker/s;->T(ILandroid/content/Context;)Z

    move-result v0

    const/4 v2, 0x0

    const/4 v7, 0x1

    if-eqz v0, :cond_38

    const v0, 0x7f0d0155

    const/4 v3, 0x1

    goto :goto_3c

    :cond_38
    const v0, 0x7f0d0150

    const/4 v3, 0x0

    :goto_3c
    invoke-virtual {p1, v0, p2, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0}, Landroidx/fragment/app/c;->L()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f0704ac

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    const v4, 0x7f0704ad

    invoke-virtual {p2, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v4

    add-int/2addr v4, v0

    const v0, 0x7f0704ab

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    add-int/2addr v0, v4

    const v4, 0x7f07049c

    invoke-virtual {p2, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    sget v5, Lcom/google/android/material/datepicker/v;->g:I

    const v8, 0x7f070497

    invoke-virtual {p2, v8}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v8

    mul-int v8, v8, v5

    sub-int/2addr v5, v7

    const v9, 0x7f0704aa

    invoke-virtual {p2, v9}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v9

    mul-int v9, v9, v5

    add-int/2addr v9, v8

    const v5, 0x7f070494

    invoke-virtual {p2, v5}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p2

    add-int/2addr v0, v4

    add-int/2addr v0, v9

    add-int/2addr v0, p2

    invoke-virtual {p1, v0}, Landroid/view/View;->setMinimumHeight(I)V

    const p2, 0x7f0a0cd0

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/GridView;

    new-instance v0, Lcom/google/android/material/datepicker/g$a;

    invoke-direct {v0}, Lt0/a;-><init>()V

    invoke-static {p2, v0}, Lt0/i0;->q(Landroid/view/View;Lt0/a;)V

    iget-object v0, p0, Lcom/google/android/material/datepicker/g;->Y:Lcom/google/android/material/datepicker/CalendarConstraints;

    iget v0, v0, Lcom/google/android/material/datepicker/CalendarConstraints;->e:I

    new-instance v4, Lcom/google/android/material/datepicker/d;

    if-lez v0, :cond_a6

    invoke-direct {v4, v0}, Lcom/google/android/material/datepicker/d;-><init>(I)V

    goto :goto_a9

    :cond_a6
    invoke-direct {v4}, Lcom/google/android/material/datepicker/d;-><init>()V

    :goto_a9
    invoke-virtual {p2, v4}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget p3, p3, Lcom/google/android/material/datepicker/Month;->d:I

    invoke-virtual {p2, p3}, Landroid/widget/GridView;->setNumColumns(I)V

    invoke-virtual {p2, v2}, Landroid/view/View;->setEnabled(Z)V

    const p2, 0x7f0a0cd3

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Lcom/google/android/material/datepicker/g;->e0:Landroidx/recyclerview/widget/RecyclerView;

    new-instance p2, Lcom/google/android/material/datepicker/g$b;

    invoke-direct {p2, p0, v3, v3}, Lcom/google/android/material/datepicker/g$b;-><init>(Lcom/google/android/material/datepicker/g;II)V

    iget-object p3, p0, Lcom/google/android/material/datepicker/g;->e0:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p3, p2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$o;)V

    iget-object p2, p0, Lcom/google/android/material/datepicker/g;->e0:Landroidx/recyclerview/widget/RecyclerView;

    const-string p3, "MONTHS_VIEW_GROUP_TAG"

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    new-instance v0, Lcom/google/android/material/datepicker/x;

    iget-object v2, p0, Lcom/google/android/material/datepicker/g;->X:Lcom/google/android/material/datepicker/DateSelector;

    iget-object v3, p0, Lcom/google/android/material/datepicker/g;->Y:Lcom/google/android/material/datepicker/CalendarConstraints;

    iget-object v4, p0, Lcom/google/android/material/datepicker/g;->Z:Lcom/google/android/material/datepicker/DayViewDecorator;

    new-instance v5, Lcom/google/android/material/datepicker/g$c;

    invoke-direct {v5, p0}, Lcom/google/android/material/datepicker/g$c;-><init>(Lcom/google/android/material/datepicker/g;)V

    invoke-direct/range {v0 .. v5}, Lcom/google/android/material/datepicker/x;-><init>(Landroid/view/ContextThemeWrapper;Lcom/google/android/material/datepicker/DateSelector;Lcom/google/android/material/datepicker/CalendarConstraints;Lcom/google/android/material/datepicker/DayViewDecorator;Lcom/google/android/material/datepicker/g$c;)V

    iget-object p2, p0, Lcom/google/android/material/datepicker/g;->e0:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$f;)V

    invoke-virtual {v1}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f0b0040

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p2

    const p3, 0x7f0a0cd6

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v2, p0, Lcom/google/android/material/datepicker/g;->d0:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v2, :cond_11e

    invoke-virtual {v2, v7}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V

    iget-object v2, p0, Lcom/google/android/material/datepicker/g;->d0:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v3, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-direct {v3, p2, v7}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(II)V

    invoke-virtual {v2, v3}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$o;)V

    iget-object p2, p0, Lcom/google/android/material/datepicker/g;->d0:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Lcom/google/android/material/datepicker/f0;

    invoke-direct {v2, p0}, Lcom/google/android/material/datepicker/f0;-><init>(Lcom/google/android/material/datepicker/g;)V

    invoke-virtual {p2, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$f;)V

    iget-object p2, p0, Lcom/google/android/material/datepicker/g;->d0:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Lcom/google/android/material/datepicker/i;

    invoke-direct {v2, p0}, Lcom/google/android/material/datepicker/i;-><init>(Lcom/google/android/material/datepicker/g;)V

    invoke-virtual {p2, v2}, Landroidx/recyclerview/widget/RecyclerView;->i(Landroidx/recyclerview/widget/RecyclerView$n;)V

    :cond_11e
    const p2, 0x7f0a0c84

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iget-object v3, v0, Lcom/google/android/material/datepicker/x;->i:Lcom/google/android/material/datepicker/CalendarConstraints;

    if-eqz v2, :cond_1ae

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/google/android/material/button/MaterialButton;

    iput-object p2, p0, Lcom/google/android/material/datepicker/g;->j0:Lcom/google/android/material/button/MaterialButton;

    const-string v2, "SELECTOR_TOGGLE_TAG"

    invoke-virtual {p2, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/google/android/material/datepicker/g;->j0:Lcom/google/android/material/button/MaterialButton;

    new-instance v2, Lcom/google/android/material/datepicker/j;

    invoke-direct {v2, p0}, Lcom/google/android/material/datepicker/j;-><init>(Lcom/google/android/material/datepicker/g;)V

    invoke-static {p2, v2}, Lt0/i0;->q(Landroid/view/View;Lt0/a;)V

    const p2, 0x7f0a0c86

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/google/android/material/datepicker/g;->f0:Landroid/view/View;

    const-string v2, "NAVIGATION_PREV_TAG"

    invoke-virtual {p2, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const p2, 0x7f0a0c85

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/google/android/material/datepicker/g;->g0:Landroid/view/View;

    const-string v2, "NAVIGATION_NEXT_TAG"

    invoke-virtual {p2, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/google/android/material/datepicker/g;->h0:Landroid/view/View;

    const p2, 0x7f0a0ccf

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/google/android/material/datepicker/g;->i0:Landroid/view/View;

    sget-object p2, Lcom/google/android/material/datepicker/g$d;->a:Lcom/google/android/material/datepicker/g$d;

    invoke-virtual {p0, p2}, Lcom/google/android/material/datepicker/g;->R(Lcom/google/android/material/datepicker/g$d;)V

    iget-object p2, p0, Lcom/google/android/material/datepicker/g;->j0:Lcom/google/android/material/button/MaterialButton;

    iget-object p3, p0, Lcom/google/android/material/datepicker/g;->a0:Lcom/google/android/material/datepicker/Month;

    invoke-virtual {p3}, Lcom/google/android/material/datepicker/Month;->e()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p2, p0, Lcom/google/android/material/datepicker/g;->e0:Landroidx/recyclerview/widget/RecyclerView;

    new-instance p3, Lcom/google/android/material/datepicker/k;

    invoke-direct {p3, p0, v0}, Lcom/google/android/material/datepicker/k;-><init>(Lcom/google/android/material/datepicker/g;Lcom/google/android/material/datepicker/x;)V

    invoke-virtual {p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->j(Landroidx/recyclerview/widget/RecyclerView$t;)V

    iget-object p2, p0, Lcom/google/android/material/datepicker/g;->j0:Lcom/google/android/material/button/MaterialButton;

    new-instance p3, Lcom/google/android/material/datepicker/l;

    invoke-direct {p3, p0}, Lcom/google/android/material/datepicker/l;-><init>(Lcom/google/android/material/datepicker/g;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p2, p0, Lcom/google/android/material/datepicker/g;->g0:Landroid/view/View;

    new-instance p3, Lcom/google/android/material/datepicker/m;

    invoke-direct {p3, p0, v0}, Lcom/google/android/material/datepicker/m;-><init>(Lcom/google/android/material/datepicker/g;Lcom/google/android/material/datepicker/x;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p2, p0, Lcom/google/android/material/datepicker/g;->f0:Landroid/view/View;

    new-instance p3, Lcom/google/android/material/datepicker/e;

    invoke-direct {p3, p0, v0}, Lcom/google/android/material/datepicker/e;-><init>(Lcom/google/android/material/datepicker/g;Lcom/google/android/material/datepicker/x;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p2, p0, Lcom/google/android/material/datepicker/g;->a0:Lcom/google/android/material/datepicker/Month;

    iget-object p3, v3, Lcom/google/android/material/datepicker/CalendarConstraints;->a:Lcom/google/android/material/datepicker/Month;

    invoke-virtual {p3, p2}, Lcom/google/android/material/datepicker/Month;->f(Lcom/google/android/material/datepicker/Month;)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/google/android/material/datepicker/g;->S(I)V

    :cond_1ae
    invoke-static {v6, v1}, Lcom/google/android/material/datepicker/s;->T(ILandroid/content/Context;)Z

    move-result p2

    if-nez p2, :cond_1be

    new-instance p2, Landroidx/recyclerview/widget/u;

    invoke-direct {p2}, Landroidx/recyclerview/widget/a0;-><init>()V

    iget-object p3, p0, Lcom/google/android/material/datepicker/g;->e0:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p2, p3}, Landroidx/recyclerview/widget/a0;->a(Landroidx/recyclerview/widget/RecyclerView;)V

    :cond_1be
    iget-object p2, p0, Lcom/google/android/material/datepicker/g;->e0:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p3, p0, Lcom/google/android/material/datepicker/g;->a0:Lcom/google/android/material/datepicker/Month;

    iget-object v0, v3, Lcom/google/android/material/datepicker/CalendarConstraints;->a:Lcom/google/android/material/datepicker/Month;

    invoke-virtual {v0, p3}, Lcom/google/android/material/datepicker/Month;->f(Lcom/google/android/material/datepicker/Month;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->k0(I)V

    iget-object p2, p0, Lcom/google/android/material/datepicker/g;->e0:Landroidx/recyclerview/widget/RecyclerView;

    new-instance p3, Lcom/google/android/material/datepicker/h;

    invoke-direct {p3}, Lt0/a;-><init>()V

    invoke-static {p2, p3}, Lt0/i0;->q(Landroid/view/View;Lt0/a;)V

    return-object p1
.end method

###### Class com.google.android.material.datepicker.g.a (com.google.android.material.datepicker.g$a)
.class public final Lcom/google/android/material/datepicker/g$a;
.super Lt0/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final d(Landroid/view/View;Lu0/b;)V
    .registers 5

    iget-object v0, p0, Lt0/a;->a:Landroid/view/View$AccessibilityDelegate;

    iget-object v1, p2, Lu0/b;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {v0, p1, v1}, Landroid/view/View$AccessibilityDelegate;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Lu0/b;->k(Lu0/b$f;)V

    return-void
.end method

###### Class com.google.android.material.datepicker.g.b (com.google.android.material.datepicker.g$b)
.class public final Lcom/google/android/material/datepicker/g$b;
.super Lcom/google/android/material/datepicker/b0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic E:I

.field public final synthetic F:Lcom/google/android/material/datepicker/g;


# direct methods
.method public constructor <init>(Lcom/google/android/material/datepicker/g;II)V
    .registers 4

    iput-object p1, p0, Lcom/google/android/material/datepicker/g$b;->F:Lcom/google/android/material/datepicker/g;

    iput p3, p0, Lcom/google/android/material/datepicker/g$b;->E:I

    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final P0(Landroidx/recyclerview/widget/RecyclerView$z;[I)V
    .registers 6

    iget p1, p0, Lcom/google/android/material/datepicker/g$b;->E:I

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/google/android/material/datepicker/g$b;->F:Lcom/google/android/material/datepicker/g;

    if-nez p1, :cond_19

    iget-object p1, v2, Lcom/google/android/material/datepicker/g;->e0:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    aput p1, p2, v1

    iget-object p1, v2, Lcom/google/android/material/datepicker/g;->e0:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    aput p1, p2, v0

    return-void

    :cond_19
    iget-object p1, v2, Lcom/google/android/material/datepicker/g;->e0:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    aput p1, p2, v1

    iget-object p1, v2, Lcom/google/android/material/datepicker/g;->e0:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    aput p1, p2, v0

    return-void
.end method

###### Class com.google.android.material.datepicker.g.c (com.google.android.material.datepicker.g$c)
.class public final Lcom/google/android/material/datepicker/g$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/google/android/material/datepicker/g;


# direct methods
.method public constructor <init>(Lcom/google/android/material/datepicker/g;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/material/datepicker/g$c;->a:Lcom/google/android/material/datepicker/g;

    return-void
.end method

###### Class com.google.android.material.datepicker.g.d (com.google.android.material.datepicker.g$d)
.class public final enum Lcom/google/android/material/datepicker/g$d;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/google/android/material/datepicker/g$d;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/google/android/material/datepicker/g$d;

.field public static final enum b:Lcom/google/android/material/datepicker/g$d;

.field public static final synthetic c:[Lcom/google/android/material/datepicker/g$d;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lcom/google/android/material/datepicker/g$d;

    const-string v1, "DAY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/google/android/material/datepicker/g$d;->a:Lcom/google/android/material/datepicker/g$d;

    new-instance v1, Lcom/google/android/material/datepicker/g$d;

    const-string v3, "YEAR"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/google/android/material/datepicker/g$d;->b:Lcom/google/android/material/datepicker/g$d;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/google/android/material/datepicker/g$d;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/google/android/material/datepicker/g$d;->c:[Lcom/google/android/material/datepicker/g$d;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/android/material/datepicker/g$d;
    .registers 2

    const-class v0, Lcom/google/android/material/datepicker/g$d;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/google/android/material/datepicker/g$d;

    return-object p0
.end method

.method public static values()[Lcom/google/android/material/datepicker/g$d;
    .registers 1

    sget-object v0, Lcom/google/android/material/datepicker/g$d;->c:[Lcom/google/android/material/datepicker/g$d;

    invoke-virtual {v0}, [Lcom/google/android/material/datepicker/g$d;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/material/datepicker/g$d;

    return-object v0
.end method
