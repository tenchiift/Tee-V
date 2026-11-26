###### Class e5.h (e5.h)
.class public final synthetic Le5/h;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Le5/l$a;

.field public final synthetic b:I

.field public final synthetic c:J

.field public final synthetic d:J


# direct methods
.method public synthetic constructor <init>(Le5/l$a;IJJ)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le5/h;->a:Le5/l$a;

    iput p2, p0, Le5/h;->b:I

    iput-wide p3, p0, Le5/h;->c:J

    iput-wide p5, p0, Le5/h;->d:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Le5/h;->a:Le5/l$a;

    iget-object v1, v0, Le5/l$a;->b:Le5/l;

    sget v0, Ld7/j0;->a:I

    iget v2, p0, Le5/h;->b:I

    iget-wide v3, p0, Le5/h;->c:J

    iget-wide v5, p0, Le5/h;->d:J

    invoke-interface/range {v1 .. v6}, Le5/l;->W(IJJ)V

    return-void
.end method
