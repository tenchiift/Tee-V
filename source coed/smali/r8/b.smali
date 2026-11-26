###### Class r8.b (r8.b)
.class public final Lr8/b;
.super Landroid/animation/AnimatorListenerAdapter;


# instance fields
.field public a:Z

.field public final synthetic b:Landroidx/appcompat/widget/ActionMenuView;

.field public final synthetic c:I

.field public final synthetic d:Z

.field public final synthetic e:Lcom/google/android/material/bottomappbar/BottomAppBar;


# direct methods
.method public constructor <init>(Lcom/google/android/material/bottomappbar/BottomAppBar;Landroidx/appcompat/widget/ActionMenuView;IZ)V
    .registers 5

    iput-object p1, p0, Lr8/b;->e:Lcom/google/android/material/bottomappbar/BottomAppBar;

    iput-object p2, p0, Lr8/b;->b:Landroidx/appcompat/widget/ActionMenuView;

    iput p3, p0, Lr8/b;->c:I

    iput-boolean p4, p0, Lr8/b;->d:Z

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationCancel(Landroid/animation/Animator;)V
    .registers 2

    const/4 p1, 0x1

    iput-boolean p1, p0, Lr8/b;->a:Z

    return-void
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .registers 6

    iget-boolean p1, p0, Lr8/b;->a:Z

    if-nez p1, :cond_10

    iget p1, p0, Lr8/b;->c:I

    iget-boolean v0, p0, Lr8/b;->d:Z

    iget-object v1, p0, Lr8/b;->e:Lcom/google/android/material/bottomappbar/BottomAppBar;

    iget-object v2, p0, Lr8/b;->b:Landroidx/appcompat/widget/ActionMenuView;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, p1, v0, v3}, Lcom/google/android/material/bottomappbar/BottomAppBar;->E(Landroidx/appcompat/widget/ActionMenuView;IZZ)V

    :cond_10
    return-void
.end method
