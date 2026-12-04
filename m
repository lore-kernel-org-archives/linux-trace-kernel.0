Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384764;
	b=xAfjqM8aF0DFwqMVGlqd7w1XPTOQBiv/+wtPOoDU4unc8lVufTD1uEWKaUrjfjjfk+mh
	 gSMLED5tAW56f61fSHmMyglzNqRxfcVjwMwMczHkGat+MKSJvV/G2clmDZ/GJRl3mUm5C
	 /266E+cLxpMc+XeTsR7eywlzbnnqgtsY5RLAqGZDlfXx0U9mhyAaqLMmplHt8L0H3StyH
	 9yVapVPK6EkuWjJ/k31tOE94k9NzlTduuUQt3f+z96F0eEQjnMqmD0TZ+Ag1qC4kaat4J
	 ASPTYL7ntEc05RgPi9l7i74fT78FuwTr+SnfoYMM9dMsrQsjC4cCUQI2lu7/uckXsRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384764;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=WkvnHN0nkF0WQxXq5WheUDUdnlfMyp7OoR1b0UdJ64A=;
	b=yxBxweflRam+sOz9sfi5PmZVFUpP6BjfXAlls+zcWOWaVdcEyRop4/YHpPSTLD/hJ9BW
	 uWLHem+tRZWWUXNBI2+Q9SUf7u+0SmiCCg+QQLxrgLQU+i2OI8ZgMn4PXd7bFCKXApKGv
	 ij4AjLERryIUEwbcCx6tVzIf22niu0mP1X8xYXhPHsoXHkJtdhLj0ra53mMs36T4eX5xw
	 58w8FH9ZECtCnzdr38TiyTVPaI4fVVAJfk3i/+2XQBooVwqCyF0nfKrtBOMIsdCgT9dSE
	 +RsZKuFv0DDDxvUbvNntu8u9KP25n7/WABSkmhwoPtf9rreEbOVcYncXkLqQyzCxi3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b58izJcq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A62D606A32D;
	Fri,  4 Dec 2026 11:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b58izJcq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDDA81F000C2;
	Fri,  4 Dec 2026 11:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796384764;
	bh=WkvnHN0nkF0WQxXq5WheUDUdnlfMyp7OoR1b0UdJ64A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=b58izJcqZvVQubaMHW3UAqJZKDGwv1YsOVtzGS3Zvsprh9ynyjf073XIvovnS4ZP1
	 0C8irGlt6HOhrIVhj0JzGNBL0zs+xknPjdHl8Hk1uTGLM0ZbkS4ntsoKsEQ9JG1NTQ
	 aSPO+26Z/yV+8BJoQS0Z+8bp7aYzxkjSE39gjO6TNK2VMYU3+lXgOKXfOEptXDU9yq
	 lzim1QfFNlSai8P3niDtc+lR+vLwnJesVn8s5joJWwEtMN3CgkBTQd/dphm97uVk7H
	 +dyBbbQL+590fa6ydA++DRoMSfgWmuIIZR6PQCa3n3azaYvGkOpeiFGtZ6FfDviQ0G
	 W8945UsvPiz1w==
Message-ID: <c17e09734126f114317e0dcab9b94597769c7876.camel@kernel.org>
Subject: Re: [PATCH v2] filelock: don't hand out a delegation that is being
 recalled
From: Jeff Layton <jlayton@kernel.org>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: cel@kernel.org, alex.aring@gmail.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, jack@suse.cz, dai.ngo@oracle.com, mjguzik@gmail.com, 
	zhaogongyi@bytedance.com, rostedt@goodmis.org, mhiramat@kernel.org, 
	mathieu.desnoyers@efficios.com, linux-fsdevel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Fri, 04 Dec 2026 06:46:00 -0500
In-Reply-To: <20261204024948.26010-1-dennylin0707@gmail.com>
References: <20261204024948.26010-1-dennylin0707@gmail.com>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-04 at 02:49 +0000, Hungyu Lin wrote:
> An operation that finds a conflicting delegation gets -EWOULDBLOCK from
> try_break_deleg(), drops its locks, waits in break_deleg_wait() and then
> retries. Nothing stops a new delegation from being set on the inode in
> the meantime.
>=20
> With F_SETDELEG the owner of a file can do that from userspace: remove
> the delegation when it is recalled and request it again right away. The
> waiter in __break_lease() then finds a delegation that was never asked
> to be returned. It has no break time, so it never times out and its
> holder is not signalled again, and the waiter keeps waiting for it.
>=20
> As a result unlink(), rename(), chmod() and chown() of the file hang
> until they are interrupted, no matter who calls them and what
> lease-break-time is set to. A delegation on a directory does the same
> to a create in that directory.
>=20
> When __break_lease() wakes up and still finds a conflicting lease, go
> back and break the ones that were set while it was waiting, the same
> way as the ones it found on entry.
>=20
> That alone is not enough, because the holder can keep returning the
> delegation and requesting it again. So when a breaker that has already
> waited once finds a new delegation, either on waking up or when its
> caller retries after break_deleg_wait(), stop handing out userland
> delegations on that inode for twice the lease break time. That leaves
> the breaker enough time to get the last one back and to go through.
>=20
> As long as no delegation is set while one is being recalled, nothing
> changes: a delegation can be requested again as soon as the conflicting
> operation went through. nfsd already keeps track of recalled delegations
> by itself and is left alone.
>=20
> Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> ---
> Changes in v2:
> - v1 lifted the block as soon as any non-blocking delegation break found
>   nothing left to break. The holder could cause that itself, for example
>   with futimens() on the file, and take the delegation again. The block
>   is no longer lifted early. Instead it is only set once a breaker has
>   to wait a second time.
> - Break the leases that are set while __break_lease() is waiting.
>=20
> v1: https://lore.kernel.org/all/20261116061502.44674-1-dennylin0707@gmail=
.com/
>=20
>  fs/locks.c                      | 21 ++++++++++++++++++---
>  include/linux/filelock.h        |  9 ++++++++-
>  include/trace/events/filelock.h |  3 ++-
>  3 files changed, 28 insertions(+), 5 deletions(-)
>=20
> diff --git a/fs/locks.c b/fs/locks.c
> index 6e4ff7fcec05..2c7af1b7b9c6 100644
> --- a/fs/locks.c
> +++ b/fs/locks.c
> @@ -190,6 +190,7 @@ locks_get_lock_context(struct inode *inode, int type)
>  	INIT_LIST_HEAD(&ctx->flc_flock);
>  	INIT_LIST_HEAD(&ctx->flc_posix);
>  	INIT_LIST_HEAD(&ctx->flc_lease);
> +	ctx->flc_deleg_blocked_until =3D 0;
> =20
>  	/*
>  	 * Assign the pointer if it's not already assigned. If it is, then
> @@ -1681,6 +1682,7 @@ int __break_lease(struct inode *inode, unsigned int=
 flags)
>  	unsigned int type;
>  	LIST_HEAD(dispose);
>  	bool want_write =3D !(flags & LEASE_BREAK_OPEN_RDONLY);
> +	bool retry =3D flags & LEASE_BREAK_RETRY;
>  	int error =3D 0;
> =20
>  	trace_break_lease(inode, flags);
> @@ -1708,6 +1710,7 @@ int __break_lease(struct inode *inode, unsigned int=
 flags)
>  	if (!first_visible_lease(inode, new_fl, flags))
>  		goto out;
> =20
> +restart:
>  	break_time =3D 0;
>  	if (lease_break_time > 0) {
>  		break_time =3D jiffies + lease_break_time * HZ;
> @@ -1731,6 +1734,9 @@ int __break_lease(struct inode *inode, unsigned int=
 flags)
>  			fl->c.flc_flags |=3D FL_DOWNGRADE_PENDING;
>  			fl->fl_downgrade_time =3D break_time;
>  		}
> +		if (retry && type =3D=3D FL_DELEG && lease_break_time > 0)
> +			ctx->flc_deleg_blocked_until =3D get_jiffies_64() +
> +				2 * (u64)lease_break_time * HZ;
>  		if (fl->fl_lmops->lm_break(fl))
>  			locks_delete_lock_ctx(&fl->c, &dispose);
>  	}
> @@ -1745,7 +1751,6 @@ int __break_lease(struct inode *inode, unsigned int=
 flags)
>  		goto out;
>  	}
> =20
> -restart:
>  	break_time =3D fl->fl_break_time;
>  	if (break_time !=3D 0) {
>  		if (time_after(jiffies, break_time)) {
> @@ -1776,9 +1781,10 @@ int __break_lease(struct inode *inode, unsigned in=
t flags)
>  		 */
>  		if (error =3D=3D 0)
>  			time_out_leases(inode, &dispose);
> -		fl =3D first_visible_lease(inode, new_fl, flags);
> -		if (fl)
> +		if (first_visible_lease(inode, new_fl, flags)) {
> +			retry =3D true;
>  			goto restart;
> +		}
>  		error =3D 0;
>  	}
>  out:
> @@ -1968,6 +1974,15 @@ generic_add_lease(struct file *filp, int arg, stru=
ct file_lease **flp, void **pr
>  	if (!leases_enable)
>  		goto out;
> =20
> +	/*
> +	 * Don't hand out a new delegation while __break_lease() is having
> +	 * trouble getting the previous ones returned.
> +	 */
> +	error =3D -EAGAIN;
> +	if (is_deleg && lease->fl_lmops =3D=3D &lease_manager_ops &&
> +	    time_before64(get_jiffies_64(), ctx->flc_deleg_blocked_until))
> +		goto out;
> +
>  	locks_insert_lock_ctx(&lease->c, &ctx->flc_lease);
>  	/*
>  	 * The check in break_lease() is lockless. It's possible for another
> diff --git a/include/linux/filelock.h b/include/linux/filelock.h
> index e909db319067..6b5ec34c9b6e 100644
> --- a/include/linux/filelock.h
> +++ b/include/linux/filelock.h
> @@ -37,6 +37,7 @@
>  #define LEASE_BREAK_DIR_CREATE		BIT(5)  // dir deleg create event
>  #define LEASE_BREAK_DIR_DELETE		BIT(6)  // dir deleg delete event
>  #define LEASE_BREAK_DIR_RENAME		BIT(7)  // dir deleg rename event
> +#define LEASE_BREAK_RETRY		BIT(8)	// retry after waiting for a break
> =20
>  struct file_lock;
>  struct file_lease;
> @@ -158,6 +159,7 @@ struct file_lock_context {
>  	struct list_head	flc_flock;
>  	struct list_head	flc_posix;
>  	struct list_head	flc_lease;
> +	u64			flc_deleg_blocked_until;
>  };
> =20
>  #ifdef CONFIG_FILE_LOCKING
> @@ -515,6 +517,7 @@ static inline int break_deleg(struct inode *inode, un=
signed int flags)
> =20
>  struct delegated_inode {
>  	struct inode *di_inode;
> +	bool di_waited;
>  };
> =20
>  static inline bool is_delegated(struct delegated_inode *di)
> @@ -541,7 +544,10 @@ static inline int try_break_deleg(struct inode *inod=
e, unsigned int flags,
>  {
>  	int ret;
> =20
> -	ret =3D break_deleg(inode, flags | LEASE_BREAK_NONBLOCK);
> +	flags |=3D LEASE_BREAK_NONBLOCK;
> +	if (di && di->di_waited)
> +		flags |=3D LEASE_BREAK_RETRY;
> +	ret =3D break_deleg(inode, flags);
>  	if (ret =3D=3D -EWOULDBLOCK && di) {
>  		di->di_inode =3D inode;
>  		ihold(inode);
> @@ -561,6 +567,7 @@ static inline int break_deleg_wait(struct delegated_i=
node *di)
>  	iput(inode);
>  	deactivate_super(sb);
>  	di->di_inode =3D NULL;
> +	di->di_waited =3D true;
>  	return ret;
>  }
> =20
> diff --git a/include/trace/events/filelock.h b/include/trace/events/filel=
ock.h
> index f11284be01ea..02b0f0687afc 100644
> --- a/include/trace/events/filelock.h
> +++ b/include/trace/events/filelock.h
> @@ -129,7 +129,8 @@ DEFINE_EVENT(filelock_lock, flock_lock_inode,
>  		{ LEASE_BREAK_OPEN_RDONLY,	"OPEN_RDONLY" },	\
>  		{ LEASE_BREAK_DIR_CREATE,	"DIR_CREATE" },		\
>  		{ LEASE_BREAK_DIR_DELETE,	"DIR_DELETE" },		\
> -		{ LEASE_BREAK_DIR_RENAME,	"DIR_RENAME" })
> +		{ LEASE_BREAK_DIR_RENAME,	"DIR_RENAME" },		\
> +		{ LEASE_BREAK_RETRY,		"RETRY" })
> =20
>  TRACE_EVENT(break_lease,
>  	TP_PROTO(struct inode *inode, unsigned int flags),
>=20
> base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb

I'm not sure I like plumbing this logic into file locking layer. We've
never made this guarantee at this level. In nfsd this is handled by
higher-level logic it has a bloom filter that prevents delegs from
being handed out too quickly after recall.

I'll ponder this, but for the moment I don't see a compelling reason to
do this here.

Thanks,
--=20
Jeff Layton <jlayton@kernel.org>
