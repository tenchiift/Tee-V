###### Class q9.k0 (q9.k0)
.class public abstract Lq9/k0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public k()Lq9/k0;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S:TT;>()",
            "Lq9/k0<",
            "TS;>;"
        }
    .end annotation

    new-instance v0, Lq9/p0;

    invoke-direct {v0, p0}, Lq9/p0;-><init>(Lq9/k0;)V

    return-object v0
.end method
