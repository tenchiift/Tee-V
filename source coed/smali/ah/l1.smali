###### Class ah.l1 (ah.l1)
.class public final Lah/l1;
.super Lah/i1;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 5

    new-instance v0, Lah/j1;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lah/j1;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lah/k1;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lah/k1;-><init>(Ljava/lang/Object;I)V

    invoke-direct {p0, p1, v0, v1}, Lah/i1;-><init>(Ljava/lang/String;Lpc/p;Lpc/p;)V

    return-void
.end method
