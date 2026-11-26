###### Class zc.c1 (zc.c1)
.class public final Lzc/c1;
.super Ljava/lang/Object;

# interfaces
.implements Lzc/d1;


# instance fields
.field public final a:Lzc/s1;


# direct methods
.method public constructor <init>(Lzc/s1;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lzc/c1;->a:Lzc/s1;

    return-void
.end method


# virtual methods
.method public final c()Lzc/s1;
    .registers 2

    iget-object v0, p0, Lzc/c1;->a:Lzc/s1;

    return-object v0
.end method

.method public final isActive()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
