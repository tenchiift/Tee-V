###### Class androidx.lifecycle.h0 (androidx.lifecycle.h0)
.class public final Landroidx/lifecycle/h0;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/lifecycle/p;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Landroidx/lifecycle/f0;

.field public c:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroidx/lifecycle/f0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/lifecycle/h0;->a:Ljava/lang/String;

    iput-object p2, p0, Landroidx/lifecycle/h0;->b:Landroidx/lifecycle/f0;

    return-void
.end method


# virtual methods
.method public final onStateChanged(Landroidx/lifecycle/r;Landroidx/lifecycle/k$a;)V
    .registers 4

    sget-object v0, Landroidx/lifecycle/k$a;->ON_DESTROY:Landroidx/lifecycle/k$a;

    if-ne p2, v0, :cond_e

    const/4 p2, 0x0

    iput-boolean p2, p0, Landroidx/lifecycle/h0;->c:Z

    invoke-interface {p1}, Landroidx/lifecycle/r;->getLifecycle()Landroidx/lifecycle/k;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroidx/lifecycle/k;->c(Landroidx/lifecycle/q;)V

    :cond_e
    return-void
.end method
