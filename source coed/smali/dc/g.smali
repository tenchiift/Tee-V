###### Class dc.g (dc.g)
.class public abstract Ldc/g;
.super Ljava/util/AbstractSet;

# interfaces
.implements Ljava/util/Set;
.implements Lqc/b;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    return-void
.end method


# virtual methods
.method public final bridge size()I
    .registers 2

    invoke-virtual {p0}, Ldc/g;->v()I

    move-result v0

    return v0
.end method

.method public abstract v()I
.end method
