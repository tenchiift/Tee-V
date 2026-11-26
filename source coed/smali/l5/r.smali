###### Class l5.r (l5.r)
.class public final Ll5/r;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ld7/x;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ld7/x;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Ld7/x;-><init>(I)V

    iput-object v0, p0, Ll5/r;->a:Ld7/x;

    return-void
.end method
