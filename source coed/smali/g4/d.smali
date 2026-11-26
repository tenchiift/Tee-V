###### Class g4.d (g4.d)
.class public final Lg4/d;
.super Ljava/lang/Object;

# interfaces
.implements Lb5/h$c;


# instance fields
.field public final a:J

.field public final b:J

.field public final c:Z

.field public final d:J

.field public final e:J

.field public final f:Lg4/k;

.field public final g:Ljava/lang/String;

.field public final h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lg4/f;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(JJZJJLg4/k;Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 13

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lg4/d;->a:J

    iput-wide p3, p0, Lg4/d;->b:J

    iput-boolean p5, p0, Lg4/d;->c:Z

    iput-wide p6, p0, Lg4/d;->d:J

    iput-wide p8, p0, Lg4/d;->e:J

    iput-object p10, p0, Lg4/d;->f:Lg4/k;

    iput-object p11, p0, Lg4/d;->g:Ljava/lang/String;

    iput-object p12, p0, Lg4/d;->h:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lg4/d;->g:Ljava/lang/String;

    return-object v0
.end method

.method public final b(I)Lg4/f;
    .registers 3

    iget-object v0, p0, Lg4/d;->h:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lg4/f;

    return-object p1
.end method
