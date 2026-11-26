###### Class gd.g (gd.g)
.class public abstract Lgd/g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public a:J

.field public b:Lcom/unity3d/scar/adapter/common/a;


# direct methods
.method public constructor <init>()V
    .registers 4

    const-wide/16 v0, 0x0

    sget-object v2, Lgd/i;->g:Lcom/unity3d/scar/adapter/common/a;

    invoke-direct {p0, v0, v1, v2}, Lgd/g;-><init>(JLcom/unity3d/scar/adapter/common/a;)V

    return-void
.end method

.method public constructor <init>(JLcom/unity3d/scar/adapter/common/a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lgd/g;->a:J

    iput-object p3, p0, Lgd/g;->b:Lcom/unity3d/scar/adapter/common/a;

    return-void
.end method
