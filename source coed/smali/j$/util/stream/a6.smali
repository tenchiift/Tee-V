###### Class j$.util.stream.a6 (j$.util.stream.a6)
.class public abstract Lj$/util/stream/a6;
.super Lj$/util/stream/i5;


# instance fields
.field public final b:Ljava/util/Comparator;

.field public c:Z


# direct methods
.method public constructor <init>(Lj$/util/stream/m5;Ljava/util/Comparator;)V
    .registers 3

    invoke-direct {p0, p1}, Lj$/util/stream/i5;-><init>(Lj$/util/stream/m5;)V

    iput-object p2, p0, Lj$/util/stream/a6;->b:Ljava/util/Comparator;

    return-void
.end method


# virtual methods
.method public final e()Z
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lj$/util/stream/a6;->c:Z

    const/4 v0, 0x0

    return v0
.end method
