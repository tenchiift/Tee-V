###### Class v4.a (v4.a)
.class public final Lv4/a;
.super Lf5/a;


# instance fields
.field public final b:B

.field public final c:B


# direct methods
.method public constructor <init>(BB)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lf5/a;-><init>(I)V

    iput-byte p1, p0, Lv4/a;->b:B

    iput-byte p2, p0, Lv4/a;->c:B

    return-void
.end method
