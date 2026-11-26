###### Class j$.time.format.c (j$.time.format.c)
.class public final Lj$/time/format/c;
.super Ljava/lang/Object;


# static fields
.field public static final b:Lj$/time/format/r;


# instance fields
.field public final synthetic a:Lj$/time/format/s;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x2

    const/16 v3, 0x10

    invoke-direct {v0, v3, v1, v2}, Lj$/util/concurrent/ConcurrentHashMap;-><init>(IFI)V

    new-instance v0, Lj$/time/format/r;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lj$/time/format/c;->b:Lj$/time/format/r;

    return-void
.end method

.method public constructor <init>(Lj$/time/format/s;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/time/format/c;->a:Lj$/time/format/s;

    return-void
.end method
