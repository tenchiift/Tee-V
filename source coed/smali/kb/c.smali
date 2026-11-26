###### Class kb.c (kb.c)
.class public final Lkb/c;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;

.field public final e:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lkb/c;->a:Ljava/lang/String;

    iput-object p3, p0, Lkb/c;->b:Ljava/lang/String;

    iput-object p4, p0, Lkb/c;->c:Ljava/lang/String;

    iput-object p5, p0, Lkb/c;->d:Ljava/lang/String;

    iput-object p1, p0, Lkb/c;->e:Ljava/lang/Integer;

    return-void
.end method
