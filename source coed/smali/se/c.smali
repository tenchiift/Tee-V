###### Class se.c (se.c)
.class public final Lse/c;
.super Ljava/lang/Object;


# instance fields
.field public a:I

.field public b:J


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lse/c;->a:I

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lse/c;->b:J

    return-void
.end method
