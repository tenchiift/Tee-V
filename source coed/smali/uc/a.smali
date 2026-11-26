###### Class uc.a (uc.a)
.class public Luc/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Iterable;
.implements Lqc/a;


# instance fields
.field public final a:C

.field public final b:C

.field public final c:I


# direct methods
.method public constructor <init>(CC)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-char p1, p0, Luc/a;->a:C

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Lah/s0;->a(III)I

    move-result p1

    int-to-char p1, p1

    iput-char p1, p0, Luc/a;->b:C

    iput v0, p0, Luc/a;->c:I

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .registers 5

    new-instance v0, Luc/b;

    iget-char v1, p0, Luc/a;->b:C

    iget v2, p0, Luc/a;->c:I

    iget-char v3, p0, Luc/a;->a:C

    invoke-direct {v0, v3, v1, v2}, Luc/b;-><init>(CCI)V

    return-object v0
.end method
