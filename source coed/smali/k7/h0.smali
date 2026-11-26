###### Class k7.h0 (k7.h0)
.class public final Lk7/h0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/util/HashSet;

.field public final b:J

.field public final c:Lk7/g0;

.field public d:Z

.field public final synthetic e:Lk7/d;


# direct methods
.method public constructor <init>(Lk7/d;J)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk7/h0;->e:Lk7/d;

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lk7/h0;->a:Ljava/util/HashSet;

    iput-wide p2, p0, Lk7/h0;->b:J

    new-instance p1, Lk7/g0;

    invoke-direct {p1, p0}, Lk7/g0;-><init>(Lk7/h0;)V

    iput-object p1, p0, Lk7/h0;->c:Lk7/g0;

    return-void
.end method
