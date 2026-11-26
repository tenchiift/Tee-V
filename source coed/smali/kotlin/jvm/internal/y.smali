###### Class kotlin.jvm.internal.y (kotlin.jvm.internal.y)
.class public final Lkotlin/jvm/internal/y;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public a:I


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 2

    iget v0, p0, Lkotlin/jvm/internal/y;->a:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
