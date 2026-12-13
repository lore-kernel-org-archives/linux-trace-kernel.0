Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797130540;
	b=I6uoeLwFw6tSOUL7J7jaDsXcbIHePNO5n/4TVJ1XoCfQ3MfwuP4MvYW2jdOe822jhqvG
	 69SCwRhQSiBaXa7yWj6j+o3vcDmTrbwEuLRvOTx8U+f2VCiyb7LDim7MHFJkIpiX/EDJn
	 Fruf28iOgiXEW0VryjUs7UkkR+ogV5S3owwfw3Xe+TvNjkCnJFR+YmKmbGmQ+MoIrk6is
	 yWc6BnqeHgSBGDhd9yTjBHg+W72uYljSkUxxkHvInL08XL0PdK9S0xYKNLe+GxrmbZB3U
	 AkiewddhjZO4PdBSvU1LOcgazt6AImuGN/YkCqoBNVGHYVA6C9Z+GibHNFr6EMzOB1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797130540;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JWgzTSXJpgYwdaqM4+ZMa/0CNBMdwxuTk7sr9apKh24=;
	b=kQgsc2YTmj1765U+SPk5TiuHPn0aR7rbrijh20YzIczT4bB6yeeCAzUdcIGw3yTFUtaz
	 iKSdbrXOPGi3+dvo0lPc/rlGDl4tDmqOFVoDw3EzYjtkuCynbNQqbNLWp5mRU61AchD6w
	 e4xMmh2KQxbifZuHVQduJlO2KcSE5ULIGK6uFCe2IN2lfFEUqvq0M04UuvU4mHsAfOP5T
	 PcfKNdhPAHqlQ5RAitDSJCkcLyum/UZrT6GiRUw1JHgGQ2t6Zjp/iX21fjkXjDBOZW+Hx
	 2V6c0FYyQX2rZjSCsuk3xfqTbS/YfjFnRojfBxS1yZwWtJgKm3fIuSHcIqyLeXeip6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUdvKBqW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E35606A31D
	for <linux-trace-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUdvKBqW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6A8B1F00936;
	Sun, 13 Dec 2026 02:55:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797130540;
	bh=JWgzTSXJpgYwdaqM4+ZMa/0CNBMdwxuTk7sr9apKh24=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cUdvKBqWq3CE/VR8TAJaDuhIHoXvXqEXnkzqsRGzLvs3jWDvmXx/wVomMkhZehaBw
	 TCVP4ANK6fCzH0RCMI71sEDLOCObfApezOialCktki+jB51SmNeMhDtvgpFKKBxAdJ
	 AC+dFhWXWeeL4vUjhNQ5+N6sMpQz/PxrdaRuFHfVyvCtW4PSR9ZKJ3XCT8/e+IQJ/I
	 rfIWmNwlqB2x/diAqk1wyKgrpgJHnYBZohCrqxcIK0mT1iZaOGINiq6ZHjFJ0f2j46
	 Tp+D1yUVzeqOx6nIJWytuU0iPS0KiPA3xXv19FpTaSNxuI7+XxBYGBccEqMes2h7v+
	 gbsRwUDyhlABQ==
Message-ID: <sashiko-outbox-266243@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracefs: Avoid racy redundant owner updates in
 permission checks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brahmajit Das" <listout@listout.xyz>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <ax4E-Hhvkx5E5JuH@listout.xyz>
References: <6b1db2b0.77af066b.f53e0.00f6.GAE@google.com>
 <20261213015441.3072547-1-listout@listout.xyz>
 <20261212211555.463129cb@robin> <ax4E-Hhvkx5E5JuH@listout.xyz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 02:55:39 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] tracefs: missing top-level Signed-off-by trailer in commit
  message
- [Medium] tracefs: unedited mailing-list reply committed as log
  contradicting diff
- [Medium] tracefs: incomplete KCSAN data-race fix in
  set_tracefs_inode_owner()
- [Low] tracefs: missing top-level Fixes trailer for commit 8186fff7ab64
--

commit 258ef053e2991ae103dccf65a65494b229554a15
Author: Brahmajit Das <listout@listout.xyz>

> tracefs: Avoid racy redundant owner updates in permission checks
>
> On Sat, Dec 12, 2026 at 21:15:55 -0500, Steven Rostedt wrote:
> > On Sun, 13 Dec 2026 07:24:41 +0530
> > Brahmajit Das <listout@listout.xyz> wrote:
> >
> > > From: Brahmajit Das <bdas@suse.de>
> > >
> > > set_tracefs_inode_owner() is called from tracefs_permission() and
> > > tracefs_getattr() without any lock. On every call it unconditionally
> > > stores inode->i_uid and inode->i_gid for inodes whose ownership was
> > > not explicitly set, even when the value is unchanged. These stores
> > > race with each other and with lockless readers in the VFS such as
> > > inode_permission() and may_delete_dentry(), which KCSAN reports:
> > >
> > >   BUG: KCSAN: data-race in HAS_UNMAPPED_ID / tracefs_permission
> > >
> > >   write to 0xffff88811bc3d534 of 4 bytes by task 11605 on cpu 1:
> > >    set_tracefs_inode_owner fs/tracefs/inode.c:189 [inline]
> > >    tracefs_permission+0x158/0x190 fs/tracefs/inode.c:195
> > >    inode_permission+0x2b4/0x3c0 fs/namei.c:653
> > >    may_open+0x25b/0x350 fs/namei.c:4275
> > >
> > >   read to 0xffff88811bc3d534 of 4 bytes by task 11309 on cpu 0:
> > >    i_gid_into_vfsgid include/linux/fs.h:1502 [inline]
> > >    HAS_UNMAPPED_ID+0x90/0xd0 include/linux/fs.h:2191
> > >    may_delete_dentry+0x389/0x4b0 fs/namei.c:3711
> > >    vfs_unlink+0x43/0x4c0 fs/namei.c:5645
> > >
> > > The owner only actually changes after a remount with uid=3D/gid=3D or=
 a
> > > chown of an instance or events root. Only store the new owner when it
> > > differs from the current one, so the common path is reduced to reads,
> > > and annotate the remaining accesses with READ_ONCE()/WRITE_ONCE().
> >
> > What's wrong with writing all the time? It doesn't happen often.
>
> It runs on every ->permission() and ->getattr() call, so every path
> walk, open and stat under tracefs stores to i_uid/i_gid. Those stores
> race with the VFS reading them without locks (HAS_UNMAPPED_ID(),
> generic_permission(), ...), which is what syzbot flags. Marking the
> write with WRITE_ONCE() alone doesn't help, since the VFS reads are
> plain. Skipping the store when nothing changed leaves only reads in
> the common case.
>
> If you'd rather keep the unconditional stores, I can wrap them in
> data_race() instead, but that would also hide the case where the
> owner really changes.
>
> > >
> > > This patch was developed with assistance from Claude (claude-opus-5-5=
).
> >
> > Obviously.
> >
> > >
> > > Fixes: 8186fff7ab64 ("tracefs/eventfs: Use root and instance inodes a=
s default ownership")
> > > Reported-by: syzbot+2001d5c1c7b202318c13@syzkaller.appspotmail.com
> > > Closes: https://syzkaller.appspot.com/bug?extid=3D2001d5c1c7b202318c13
> > > Signed-off-by: Brahmajit Das <bdas@suse.de>
> > > ---
> > >  fs/tracefs/inode.c | 26 +++++++++++++++++---------
> > >  1 file changed, 17 insertions(+), 9 deletions(-)
> > >
> > > diff --git a/fs/tracefs/inode.c b/fs/tracefs/inode.c
> > > index 5020365ca704..7cd556beb695 100644
> > > --- a/fs/tracefs/inode.c
> > > +++ b/fs/tracefs/inode.c
> > > @@ -157,8 +157,13 @@ static void set_tracefs_inode_owner(struct inode=
 *inode)
> > >     kuid_t uid;
> > >     kgid_t gid;
> > >
> > > -   uid =3D root_inode->i_uid;
> > > -   gid =3D root_inode->i_gid;
> > > +   /*
> > > +    * This runs from ->permission() and ->getattr() without any lock,
> > > +    * so the owner of any of these inodes can be read and updated
> > > +    * concurrently by other callers and by the VFS.
> > > +    */
> >
> > AI loves to add very verbose comments where much simpler (and easier to
> > read) ones would suffice.
> >
> >       /* These values are read locklessly */
> >
> > There, simple and to the point :-p
> >
> >
>
> Fair point, will use your comment in v3.
> > > +   uid =3D READ_ONCE(root_inode->i_uid);
> > > +   gid =3D READ_ONCE(root_inode->i_gid);
> > >
> > >     /*
> > >      * If the root is not the mount point, then check the root's
> > > @@ -172,21 +177,24 @@ static void set_tracefs_inode_owner(struct inod=
e *inode)
> > >             root_inode =3D d_inode(root_inode->i_sb->s_root);
> > >
> > >             if (!(rti->flags & TRACEFS_UID_PERM_SET))
> > > -                   uid =3D root_inode->i_uid;
> > > +                   uid =3D READ_ONCE(root_inode->i_uid);
> > >
> > >             if (!(rti->flags & TRACEFS_GID_PERM_SET))
> > > -                   gid =3D root_inode->i_gid;
> > > +                   gid =3D READ_ONCE(root_inode->i_gid);
> > >     }
> > >
> > >     /*
> > >      * If this inode has never been referenced, then update
> > > -    * the permissions to the superblock.
> > > +    * the permissions to the superblock. Only store when the
> > > +    * owner actually changes.
> >
> > Why?
> >
> > -- Steve
> >
>
> I'm guessing this is the same as the first question.
>
> Steven, I came up with this, does this look right to you?

[Severity: High]
This commit is missing a top-level Signed-off-by trailer.  The only
Signed-off-by line is nested inside quoted email text and will not be
recognized as a valid sign-off.

[Severity: Medium]
This commit message is an unedited mailing-list reply rather than a
standalone commit log, and its quoted inline diff contradicts the actual
change in fs/tracefs/inode.c (for example, the quoted diff shows a
five-line comment and READ_ONCE(root_inode->i_uid), while the committed
diff uses a one-line comment and KUIDT_INIT(READ_ONCE(root_inode->i_uid.val=
))).
The Reported-by and Closes trailers are also trapped inside email quote
prefixes instead of being top-level commit trailers.

[Severity: Low]
This is a bug fix for the lockless ownership updates in
set_tracefs_inode_owner(), but the Fixes trailer is buried inside quoted
email text rather than present as a top-level trailer.  Should this
include:

  Fixes: 8186fff7ab64 ("tracefs/eventfs: Use root and instance inodes as de=
fault ownership")

> diff --git a/fs/tracefs/inode.c b/fs/tracefs/inode.c
> index 8412a661a147c..4d6a5772a29d4 100644
> --- a/fs/tracefs/inode.c
> +++ b/fs/tracefs/inode.c
> @@ -157,8 +157,9 @@ static void set_tracefs_inode_owner(struct inode *ino=
de)
>  	kuid_t uid;
>  	kgid_t gid;
> =20
> -	uid =3D root_inode->i_uid;
> -	gid =3D root_inode->i_gid;
> +	/* These values are read locklessly */
> +	uid =3D KUIDT_INIT(READ_ONCE(root_inode->i_uid.val));
> +	gid =3D KGIDT_INIT(READ_ONCE(root_inode->i_gid.val));
> =20
>  	/*
>  	 * If the root is not the mount point, then check the root's
> @@ -172,21 +173,24 @@ static void set_tracefs_inode_owner(struct inode *i=
node)
>  		root_inode =3D d_inode(root_inode->i_sb->s_root);
> =20
>  		if (!(rti->flags & TRACEFS_UID_PERM_SET))
> -			uid =3D root_inode->i_uid;
> +			uid =3D KUIDT_INIT(READ_ONCE(root_inode->i_uid.val));
> =20
>  		if (!(rti->flags & TRACEFS_GID_PERM_SET))
> -			gid =3D root_inode->i_gid;
> +			gid =3D KGIDT_INIT(READ_ONCE(root_inode->i_gid.val));
>  	}
> =20
>  	/*
>  	 * If this inode has never been referenced, then update
> -	 * the permissions to the superblock.
> +	 * the permissions to the superblock. Skip redundant stores,
> +	 * as they race with lockless readers in the VFS.
>  	 */
> -	if (!(ti->flags & TRACEFS_UID_PERM_SET))
> -		inode->i_uid =3D uid;
> +	if (!(ti->flags & TRACEFS_UID_PERM_SET) &&
> +	    !uid_eq(KUIDT_INIT(READ_ONCE(inode->i_uid.val)), uid))
> +		WRITE_ONCE(inode->i_uid.val, __kuid_val(uid));
> =20
> -	if (!(ti->flags & TRACEFS_GID_PERM_SET))
> -		inode->i_gid =3D gid;
> +	if (!(ti->flags & TRACEFS_GID_PERM_SET) &&
> +	    !gid_eq(KGIDT_INIT(READ_ONCE(inode->i_gid.val)), gid))
> +		WRITE_ONCE(inode->i_gid.val, __kgid_val(gid));
>  }

[Severity: Medium]
Does skipping redundant stores actually fix the KCSAN data race when
ownership changes?

Under the default CONFIG_KCSAN_REPORT_VALUE_CHANGE_ONLY=3Dy, KCSAN's
skip_report() already suppresses same-value rewrites for non-RCU
functions and reports specifically when the stored value changes.  After
a remount with uid=3D/gid=3D or a chown of the mount root or an instance
directory, set_tracefs_inode_owner() still performs a lockless
WRITE_ONCE() that races with unmarked plain reads in the VFS:

CPU0                                CPU1
tracefs_permission()                vfs_unlink()
  set_tracefs_inode_owner()           may_delete_dentry()
    WRITE_ONCE(inode->i_gid.val,        HAS_UNMAPPED_ID()
               ...)                       i_gid_into_vfsgid()
                                          <-- data race

A marked WRITE_ONCE() racing with an unmarked plain load that observes a
new value still triggers KCSAN, so the reported syzbot race remains
triggerable.

Companion accesses in the same lockless ownership protocol also remain
unmarked: rti->flags and ti->flags are read plainly here while
tracefs_setattr() and tracefs_apply_options() update them with plain
read-modify-write operations, and tracefs_apply_options() writes i_uid
and i_gid without inode_lock or WRITE_ONCE().

Lazily mutating i_uid and i_gid inside ->permission() and ->getattr()
without inode_lock goes against the VFS locking model; propagating
ownership updates eagerly on remount and instance chown would avoid
lockless mutations in those paths.

Separately, the quoted commit text mentions ownership changing after a
chown of an events root, but eventfs_dir_inode_operations defines neither
.permission nor .getattr and never calls set_tracefs_inode_owner().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ax4E-Hhvkx5E5JuH@li=
stout.xyz?part=3D1
