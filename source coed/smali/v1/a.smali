###### Class v1.a (v1.a)
.class public final Lv1/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lz1/b$c;

.field public final b:Landroid/content/Context;

.field public final c:Ljava/lang/String;

.field public final d:Lv1/g$d;

.field public final e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lv1/g$b;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Ljava/util/concurrent/Executor;

.field public final g:Ljava/util/concurrent/Executor;

.field public final h:Z

.field public final i:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lz1/b$c;Lv1/g$d;Ljava/util/ArrayList;ZLv1/g$c;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;ZZ)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Lv1/a;->a:Lz1/b$c;

    iput-object p1, p0, Lv1/a;->b:Landroid/content/Context;

    iput-object p2, p0, Lv1/a;->c:Ljava/lang/String;

    iput-object p4, p0, Lv1/a;->d:Lv1/g$d;

    iput-object p5, p0, Lv1/a;->e:Ljava/util/List;

    iput-object p8, p0, Lv1/a;->f:Ljava/util/concurrent/Executor;

    iput-object p9, p0, Lv1/a;->g:Ljava/util/concurrent/Executor;

    iput-boolean p10, p0, Lv1/a;->h:Z

    iput-boolean p11, p0, Lv1/a;->i:Z

    return-void
.end method
