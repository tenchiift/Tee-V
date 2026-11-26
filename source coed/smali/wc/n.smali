###### Class wc.n (wc.n)
.class public final Lwc/n;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Iterable;
.implements Lqc/a;


# instance fields
.field public final synthetic a:Lxc/b;


# direct methods
.method public constructor <init>(Lxc/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwc/n;->a:Lxc/b;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    new-instance v0, Lxc/b$a;

    iget-object v1, p0, Lwc/n;->a:Lxc/b;

    invoke-direct {v0, v1}, Lxc/b$a;-><init>(Lxc/b;)V

    return-object v0
.end method
