###### Class q4.o (q4.o)
.class public final Lq4/o;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Le4/o;

.field public final synthetic b:J

.field public final synthetic c:Lq4/p;


# direct methods
.method public constructor <init>(Lq4/p;Le4/o;J)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq4/o;->c:Lq4/p;

    iput-object p2, p0, Lq4/o;->a:Le4/o;

    iput-wide p3, p0, Lq4/o;->b:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Lq4/o;->c:Lq4/p;

    iget-object v1, v0, Lq4/p;->h:Lq4/p$a;

    iget v2, v0, Lq4/p;->e:I

    iget-wide v3, p0, Lq4/o;->b:J

    const-wide/16 v5, 0x3e8

    div-long v5, v3, v5

    iget-object v3, p0, Lq4/o;->a:Le4/o;

    const/4 v4, 0x0

    invoke-interface/range {v1 .. v6}, Le4/a;->h(ILe4/o;IJ)V

    return-void
.end method
