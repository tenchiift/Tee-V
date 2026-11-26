###### Class zc.u0 (zc.u0)
.class public final Lzc/u0;
.super Lzc/o1;


# instance fields
.field public final e:Lzc/s0;


# direct methods
.method public constructor <init>(Lzc/s0;)V
    .registers 2

    invoke-direct {p0}, Lzc/o1;-><init>()V

    iput-object p1, p0, Lzc/u0;->e:Lzc/s0;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Throwable;)V
    .registers 2

    iget-object p1, p0, Lzc/u0;->e:Lzc/s0;

    invoke-interface {p1}, Lzc/s0;->d()V

    return-void
.end method
