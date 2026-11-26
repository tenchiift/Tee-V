###### Class e4.k (e4.k)
.class public final Le4/k;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Le4/o;

.field public final synthetic b:I

.field public final synthetic c:J

.field public final synthetic d:Le4/h;


# direct methods
.method public constructor <init>(Le4/h;Le4/o;IJ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le4/k;->d:Le4/h;

    iput-object p2, p0, Le4/k;->a:Le4/o;

    iput p3, p0, Le4/k;->b:I

    iput-wide p4, p0, Le4/k;->c:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Le4/k;->d:Le4/h;

    iget-object v1, v0, Le4/h;->j:Le4/h$b;

    iget v2, v0, Le4/h;->b:I

    iget-wide v3, p0, Le4/k;->c:J

    const-wide/16 v5, 0x3e8

    div-long v5, v3, v5

    iget-object v3, p0, Le4/k;->a:Le4/o;

    iget v4, p0, Le4/k;->b:I

    invoke-interface/range {v1 .. v6}, Le4/a;->h(ILe4/o;IJ)V

    return-void
.end method
