###### Class com.unity3d.scar.adapter.common.h (com.unity3d.scar.adapter.common.h)
.class public abstract Lcom/unity3d/scar/adapter/common/h;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/unity3d/scar/adapter/common/e;


# instance fields
.field public a:Llb/c;

.field public final b:Lj$/util/concurrent/ConcurrentHashMap;

.field public c:Lkb/a;

.field public final d:Lcom/unity3d/scar/adapter/common/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/unity3d/scar/adapter/common/d<",
            "Lcom/unity3d/scar/adapter/common/i;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/unity3d/scar/adapter/common/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/unity3d/scar/adapter/common/d<",
            "Lcom/unity3d/scar/adapter/common/i;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/unity3d/scar/adapter/common/h;->b:Lj$/util/concurrent/ConcurrentHashMap;

    iput-object p1, p0, Lcom/unity3d/scar/adapter/common/h;->d:Lcom/unity3d/scar/adapter/common/d;

    return-void
.end method
