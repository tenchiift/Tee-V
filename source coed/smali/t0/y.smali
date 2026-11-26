###### Class t0.y (t0.y)
.class public final Lt0/y;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lt0/y$c;


# direct methods
.method public constructor <init>(Landroidx/core/widget/NestedScrollView;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_11

    new-instance v0, Lt0/y$a;

    invoke-direct {v0, p1}, Lt0/y$a;-><init>(Landroidx/core/widget/NestedScrollView;)V

    iput-object v0, p0, Lt0/y;->a:Lt0/y$c;

    return-void

    :cond_11
    new-instance p1, Lt0/y$b;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt0/y;->a:Lt0/y$c;

    return-void
.end method

###### Class t0.y.a (t0.y$a)
.class public final Lt0/y$a;
.super Ljava/lang/Object;

# interfaces
.implements Lt0/y$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/view/ScrollFeedbackProvider;


# direct methods
.method public constructor <init>(Landroidx/core/widget/NestedScrollView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Landroid/view/ScrollFeedbackProvider;->createProvider(Landroid/view/View;)Landroid/view/ScrollFeedbackProvider;

    move-result-object p1

    iput-object p1, p0, Lt0/y$a;->a:Landroid/view/ScrollFeedbackProvider;

    return-void
.end method


# virtual methods
.method public final onScrollLimit(IIIZ)V
    .registers 6

    iget-object v0, p0, Lt0/y$a;->a:Landroid/view/ScrollFeedbackProvider;

    invoke-interface {v0, p1, p2, p3, p4}, Landroid/view/ScrollFeedbackProvider;->onScrollLimit(IIIZ)V

    return-void
.end method

.method public final onScrollProgress(IIII)V
    .registers 6

    iget-object v0, p0, Lt0/y$a;->a:Landroid/view/ScrollFeedbackProvider;

    invoke-interface {v0, p1, p2, p3, p4}, Landroid/view/ScrollFeedbackProvider;->onScrollProgress(IIII)V

    return-void
.end method

###### Class t0.y.b (t0.y$b)
.class public final Lt0/y$b;
.super Ljava/lang/Object;

# interfaces
.implements Lt0/y$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# virtual methods
.method public final onScrollLimit(IIIZ)V
    .registers 5

    return-void
.end method

.method public final onScrollProgress(IIII)V
    .registers 5

    return-void
.end method

###### Class t0.y.c (t0.y$c)
.class public interface abstract Lt0/y$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation


# virtual methods
.method public abstract onScrollLimit(IIIZ)V
.end method

.method public abstract onScrollProgress(IIII)V
.end method
