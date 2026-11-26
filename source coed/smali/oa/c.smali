###### Class oa.c (oa.c)
.class public final Loa/c;
.super Ljava/lang/Object;


# instance fields
.field public final a:Loa/i;

.field public final b:Loa/i;

.field public final c:Z

.field public final d:Loa/f;

.field public final e:Loa/g;


# direct methods
.method public constructor <init>(Loa/f;Loa/g;Loa/i;Loa/i;Z)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loa/c;->d:Loa/f;

    iput-object p2, p0, Loa/c;->e:Loa/g;

    iput-object p3, p0, Loa/c;->a:Loa/i;

    if-nez p4, :cond_10

    sget-object p1, Loa/i;->d:Loa/i;

    iput-object p1, p0, Loa/c;->b:Loa/i;

    goto :goto_12

    :cond_10
    iput-object p4, p0, Loa/c;->b:Loa/i;

    :goto_12
    iput-boolean p5, p0, Loa/c;->c:Z

    return-void
.end method
