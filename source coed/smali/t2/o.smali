###### Class t2.o (t2.o)
.class public final Lt2/o;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroidx/work/impl/WorkDatabase_Impl;

.field public final b:Lt2/l;

.field public final c:Lt2/m;

.field public final d:Lt2/n;


# direct methods
.method public constructor <init>(Landroidx/work/impl/WorkDatabase_Impl;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt2/o;->a:Landroidx/work/impl/WorkDatabase_Impl;

    new-instance v0, Lt2/l;

    invoke-direct {v0, p1}, Lv1/k;-><init>(Lv1/g;)V

    iput-object v0, p0, Lt2/o;->b:Lt2/l;

    new-instance v0, Lt2/m;

    invoke-direct {v0, p1}, Lv1/k;-><init>(Lv1/g;)V

    iput-object v0, p0, Lt2/o;->c:Lt2/m;

    new-instance v0, Lt2/n;

    invoke-direct {v0, p1}, Lv1/k;-><init>(Lv1/g;)V

    iput-object v0, p0, Lt2/o;->d:Lt2/n;

    return-void
.end method
