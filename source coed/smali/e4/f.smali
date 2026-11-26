###### Class e4.f (e4.f)
.class public final Le4/f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:J

.field public final synthetic b:I

.field public final synthetic c:I

.field public final synthetic d:Le4/o;

.field public final synthetic e:J

.field public final synthetic f:J

.field public final synthetic g:Le4/h;


# direct methods
.method public constructor <init>(Le4/h;JIILe4/o;JJ)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le4/f;->g:Le4/h;

    iput-wide p2, p0, Le4/f;->a:J

    iput p4, p0, Le4/f;->b:I

    iput p5, p0, Le4/f;->c:I

    iput-object p6, p0, Le4/f;->d:Le4/o;

    iput-wide p7, p0, Le4/f;->e:J

    iput-wide p9, p0, Le4/f;->f:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 13

    iget-object v0, p0, Le4/f;->g:Le4/h;

    iget-object v1, v0, Le4/h;->j:Le4/h$b;

    iget v2, v0, Le4/h;->b:I

    iget-wide v3, p0, Le4/f;->e:J

    const-wide/16 v5, 0x3e8

    div-long v8, v3, v5

    iget-wide v3, p0, Le4/f;->f:J

    div-long v10, v3, v5

    iget-wide v3, p0, Le4/f;->a:J

    iget v5, p0, Le4/f;->b:I

    iget v6, p0, Le4/f;->c:I

    iget-object v7, p0, Le4/f;->d:Le4/o;

    invoke-interface/range {v1 .. v11}, Le4/a;->j(IJIILe4/o;JJ)V

    return-void
.end method
