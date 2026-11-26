###### Class r6.c (r6.c)
.class public final Lr6/c;
.super Lr6/i;


# instance fields
.field public final f:Lc5/u;


# direct methods
.method public constructor <init>(Lc5/u;)V
    .registers 2

    invoke-direct {p0}, Lr6/i;-><init>()V

    iput-object p1, p0, Lr6/c;->f:Lc5/u;

    return-void
.end method


# virtual methods
.method public final h()V
    .registers 3

    iget-object v0, p0, Lr6/c;->f:Lc5/u;

    iget-object v0, v0, Lc5/u;->a:Ljava/lang/Object;

    check-cast v0, Lr6/b;

    move-object v1, p0

    check-cast v1, Lr6/i;

    invoke-virtual {v0, v1}, Lf5/j;->releaseOutputBuffer(Lf5/i;)V

    return-void
.end method
