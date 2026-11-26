###### Class oh.z1 (oh.z1)
.class public final Loh/z1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Loh/p1;


# direct methods
.method public constructor <init>(Loh/p1;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/z1;->a:Loh/p1;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Loh/z1;->a:Loh/p1;

    iget-object v1, v0, Loh/p1;->V:Loh/p1$c;

    if-nez v1, :cond_7

    const/4 v1, 0x0

    :cond_7
    iget-object v1, v1, Loh/p1$c;->j:Lmh/p;

    iget-object v0, v0, Loh/p1;->b0:Ljava/util/List;

    invoke-virtual {v1, v0}, Lmh/p;->i(Ljava/util/List;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
