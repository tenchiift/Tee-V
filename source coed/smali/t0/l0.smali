###### Class t0.l0 (t0.l0)
.class public final Lt0/l0;
.super Ljava/lang/Object;

# interfaces
.implements Lwc/h;


# instance fields
.field public final synthetic a:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt0/l0;->a:Landroid/view/ViewGroup;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    new-instance v0, Lt0/m0;

    iget-object v1, p0, Lt0/l0;->a:Landroid/view/ViewGroup;

    invoke-direct {v0, v1}, Lt0/m0;-><init>(Landroid/view/ViewGroup;)V

    return-object v0
.end method
