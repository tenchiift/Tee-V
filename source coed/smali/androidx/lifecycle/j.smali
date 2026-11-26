###### Class androidx.lifecycle.j (androidx.lifecycle.j)
.class public final Landroidx/lifecycle/j;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/lifecycle/p;


# instance fields
.field public final synthetic a:Landroidx/lifecycle/k;

.field public final synthetic b:Ly1/c;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/k;Ly1/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/lifecycle/j;->a:Landroidx/lifecycle/k;

    iput-object p2, p0, Landroidx/lifecycle/j;->b:Ly1/c;

    return-void
.end method


# virtual methods
.method public final onStateChanged(Landroidx/lifecycle/r;Landroidx/lifecycle/k$a;)V
    .registers 3

    sget-object p1, Landroidx/lifecycle/k$a;->ON_START:Landroidx/lifecycle/k$a;

    if-ne p2, p1, :cond_e

    iget-object p1, p0, Landroidx/lifecycle/j;->a:Landroidx/lifecycle/k;

    invoke-virtual {p1, p0}, Landroidx/lifecycle/k;->c(Landroidx/lifecycle/q;)V

    iget-object p1, p0, Landroidx/lifecycle/j;->b:Ly1/c;

    invoke-virtual {p1}, Ly1/c;->d()V

    :cond_e
    return-void
.end method
