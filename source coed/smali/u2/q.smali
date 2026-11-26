###### Class u2.q (u2.q)
.class public final Lu2/q;
.super Ljava/lang/Object;


# static fields
.field public static final c:Ljava/lang/String;


# instance fields
.field public final a:Landroidx/work/impl/WorkDatabase;

.field public final b:Lw2/a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "WorkProgressUpdater"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lu2/q;->c:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroidx/work/impl/WorkDatabase;Lw2/b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lu2/q;->a:Landroidx/work/impl/WorkDatabase;

    iput-object p2, p0, Lu2/q;->b:Lw2/a;

    return-void
.end method
