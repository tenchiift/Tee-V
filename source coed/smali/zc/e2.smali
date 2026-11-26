###### Class zc.e2 (zc.e2)
.class public final Lzc/e2;
.super Ljava/util/concurrent/CancellationException;


# instance fields
.field public final transient a:Lzc/j1;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lzc/j1;)V
    .registers 3

    invoke-direct {p0, p1}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lzc/e2;->a:Lzc/j1;

    return-void
.end method
