###### Class com.google.android.material.transformation.FabTransformationScrimBehavior (com.google.android.material.transformation.FabTransformationScrimBehavior)
.class public Lcom/google/android/material/transformation/FabTransformationScrimBehavior;
.super Lcom/google/android/material/transformation/ExpandableTransformationBehavior;


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Lcom/google/android/material/transformation/ExpandableTransformationBehavior;-><init>()V

    new-instance v0, Lo8/c;

    const-wide/16 v1, 0x4b

    invoke-direct {v0, v1, v2}, Lo8/c;-><init>(J)V

    new-instance v0, Lo8/c;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Lo8/c;-><init>(J)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    invoke-direct {p0, p1, p2}, Lcom/google/android/material/transformation/ExpandableTransformationBehavior;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p1, Lo8/c;

    const-wide/16 v0, 0x4b

    invoke-direct {p1, v0, v1}, Lo8/c;-><init>(J)V

    new-instance p1, Lo8/c;

    const-wide/16 v0, 0x0

    invoke-direct {p1, v0, v1}, Lo8/c;-><init>(J)V

    return-void
.end method


# virtual methods
.method public final b(Landroid/view/View;Landroid/view/View;)Z
    .registers 3

    instance-of p1, p2, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    return p1
.end method

.method public final r(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4

    const/4 p1, 0x0

    return p1
.end method
