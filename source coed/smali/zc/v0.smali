###### Class zc.v0 (zc.v0)
.class public final Lzc/v0;
.super Ljava/lang/Object;

# interfaces
.implements Lzc/d1;


# instance fields
.field public final a:Z


# direct methods
.method public constructor <init>(Z)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lzc/v0;->a:Z

    return-void
.end method


# virtual methods
.method public final c()Lzc/s1;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final isActive()Z
    .registers 2

    iget-boolean v0, p0, Lzc/v0;->a:Z

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Empty{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lzc/v0;->a:Z

    if-eqz v1, :cond_e

    const-string v1, "Active"

    goto :goto_10

    :cond_e
    const-string v1, "New"

    :goto_10
    const/16 v2, 0x7d

    invoke-static {v0, v1, v2}, Landroidx/appcompat/widget/x;->e(Ljava/lang/StringBuilder;Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
