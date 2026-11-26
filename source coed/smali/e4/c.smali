###### Class e4.c (e4.c)
.class public abstract Le4/c;
.super Ljava/lang/Object;

# interfaces
.implements La5/p$c;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:Le4/o;

.field public final d:La5/g;

.field public final e:I

.field public final f:La5/e;


# direct methods
.method public constructor <init>(La5/e;La5/g;IILe4/o;I)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Le4/c;->f:La5/e;

    iput-object p2, p0, Le4/c;->d:La5/g;

    iput p3, p0, Le4/c;->a:I

    iput p4, p0, Le4/c;->b:I

    iput-object p5, p0, Le4/c;->c:Le4/o;

    iput p6, p0, Le4/c;->e:I

    return-void
.end method


# virtual methods
.method public abstract e()J
.end method
