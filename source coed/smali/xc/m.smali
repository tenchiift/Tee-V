###### Class xc.m (xc.m)
.class public final Lxc/m;
.super Ljava/lang/Object;

# interfaces
.implements Lwc/h;


# instance fields
.field public final synthetic a:Ljava/lang/CharSequence;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxc/m;->a:Ljava/lang/CharSequence;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Lxc/c;

    iget-object v1, p0, Lxc/m;->a:Ljava/lang/CharSequence;

    invoke-direct {v0, v1}, Lxc/c;-><init>(Ljava/lang/CharSequence;)V

    return-object v0
.end method
