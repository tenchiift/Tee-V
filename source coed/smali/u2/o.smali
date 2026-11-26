###### Class u2.o (u2.o)
.class public final Lu2/o;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lw2/a;

.field public final b:Ls2/a;

.field public final c:Lt2/q;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "WMFgUpdater"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroidx/work/impl/WorkDatabase;Ll2/c;Lw2/b;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lu2/o;->b:Ls2/a;

    iput-object p3, p0, Lu2/o;->a:Lw2/a;

    invoke-virtual {p1}, Landroidx/work/impl/WorkDatabase;->n()Lt2/q;

    move-result-object p1

    iput-object p1, p0, Lu2/o;->c:Lt2/q;

    return-void
.end method
