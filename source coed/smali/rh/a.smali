###### Class rh.a (rh.a)
.class public final Lrh/a;
.super Ljava/lang/Object;

# interfaces
.implements Lh3/g$b;


# instance fields
.field public final synthetic b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

.field public final synthetic c:Lng/c;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;Lng/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrh/a;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    iput-object p2, p0, Lrh/a;->c:Lng/c;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    sget v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->e:I

    iget-object v0, p0, Lrh/a;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    iget-object v1, p0, Lrh/a;->c:Lng/c;

    invoke-virtual {v0, v1}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->f(Lng/c;)V

    return-void
.end method

.method public final onSuccess()V
    .registers 1

    return-void
.end method
