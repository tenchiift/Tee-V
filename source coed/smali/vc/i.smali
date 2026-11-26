###### Class vc.i (vc.i)
.class public interface abstract Lvc/i;
.super Ljava/lang/Object;

# interfaces
.implements Lvc/h;
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lvc/h<",
        "TV;>;",
        "Lpc/a<",
        "TV;>;"
    }
.end annotation


# virtual methods
.method public abstract get()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation
.end method

.method public abstract getDelegate()Ljava/lang/Object;
.end method

.method public abstract getGetter()Lvc/i$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lvc/i$a<",
            "TV;>;"
        }
    .end annotation
.end method

###### Class vc.i.a (vc.i$a)
.class public interface abstract Lvc/i$a;
.super Ljava/lang/Object;

# interfaces
.implements Lvc/h$a;
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lvc/h$a<",
        "TV;>;",
        "Lpc/a<",
        "TV;>;"
    }
.end annotation
