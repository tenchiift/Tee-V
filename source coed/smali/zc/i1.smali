###### Class zc.i1 (zc.i1)
.class public final Lzc/i1;
.super Lzc/o1;


# instance fields
.field public final e:Lzc/f1;


# direct methods
.method public constructor <init>(Lzc/f1;)V
    .registers 2

    invoke-direct {p0}, Lzc/o1;-><init>()V

    iput-object p1, p0, Lzc/i1;->e:Lzc/f1;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Throwable;)V
    .registers 3

    iget-object v0, p0, Lzc/i1;->e:Lzc/f1;

    invoke-interface {v0, p1}, Lzc/f1;->a(Ljava/lang/Throwable;)V

    return-void
.end method
