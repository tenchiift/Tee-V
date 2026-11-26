###### Class dc.f (dc.f)
.class public abstract Ldc/f;
.super Ljava/util/AbstractList;

# interfaces
.implements Ljava/util/List;
.implements Lqc/c;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    return-void
.end method


# virtual methods
.method public final bridge remove(I)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Ldc/f;->w(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final bridge size()I
    .registers 2

    invoke-virtual {p0}, Ldc/f;->v()I

    move-result v0

    return v0
.end method

.method public abstract v()I
.end method

.method public abstract w(I)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation
.end method
