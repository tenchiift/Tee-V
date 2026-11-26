###### Class androidx.lifecycle.o0 (androidx.lifecycle.o0)
.class public final Landroidx/lifecycle/o0;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/lifecycle/p;


# instance fields
.field public final a:Landroidx/lifecycle/g;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/g;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/lifecycle/o0;->a:Landroidx/lifecycle/g;

    return-void
.end method


# virtual methods
.method public final onStateChanged(Landroidx/lifecycle/r;Landroidx/lifecycle/k$a;)V
    .registers 3

    iget-object p1, p0, Landroidx/lifecycle/o0;->a:Landroidx/lifecycle/g;

    invoke-interface {p1}, Landroidx/lifecycle/g;->a()V

    invoke-interface {p1}, Landroidx/lifecycle/g;->a()V

    return-void
.end method
