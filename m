Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354046;
	b=jI8bq2beRsWp0K1LmRII3XPmCyzQ3T1cPeUgjdOT1yAj2EFXrO9OoVfWiDuLIjAX41me
	 cEceF7YGZjv6Z+AEl57Hv5eX1qZwBXhAUzaYoa57NI05IB8TqM/ZQlj1FTkh6q+k8ZAxj
	 gyLHMhYWkTvv70WG7wdMk//iOGDQwXV5+KXNR54PjGQfPdKwUWRkkkcYTIhEzT2EfXyJL
	 QItUjjoO2P0n0PC6WqqislsbRwJTc74j7oO59onIAFIql0GGSCQgg1/jrgA61TscISCSi
	 fp+QkjTJdwtogJ+VxU/SkODgpHDQ1avS/J0u3EWWyIdXrryZ3F7DG6l78LiUkSbDbFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354046;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=w+6EBX8T0BAHimUoEPuZnl1f6XJrCvT58JgXQ608yEY=;
	b=NFr1azYvsg8CrnxKYbIijAGMcIldlkhhc9ctKdU2BdngGQgwSuY0i8LLds15Qe6k4jqR
	 5Dta7XwDKZ7pDxtbSKrDQsNqxdRA5RDyH7Ve45alo+lUoSn5MiYziGL4NBf84g3pfI7Gq
	 TWFgiE2rk4X1MLAzYdqgiVafVBtL6cA7QsGXgM85se9hIxNb6nKmWLLyNyk1GXcCMeEPQ
	 nuvV1v5v3eoOEZLkAEMJmIXva2IIP0D3R/9nVVBor0tD7MgSuoFKMVlBxF0f5B3NKCFVu
	 z/tTOYBAn24dAVFsCPHu1s4zhYQBYBBCfWVk70TldwjM1B7hH/R2SO2IHnPm00/oX/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHfdg1Pc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B20606A322
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 03:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHfdg1Pc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEF261F000C2;
	Fri,  4 Dec 2026 03:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796354045;
	bh=w+6EBX8T0BAHimUoEPuZnl1f6XJrCvT58JgXQ608yEY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BHfdg1Pcaz+VrRTdpUTttJphWJnHjz8gptlShatQWh2PBZUeH4OLGR5PIWa1xfzKd
	 EiFuYahoHCp2JuZXotGOmGt7d46uprWtsbgFUBp2swZ5FNeZvAUFGyPGmPRo5jOKXM
	 iKqB387urnK6+EvO+H4tyFr1qYz372Hhf3mogfdlDI/3ESysF6O+FjNgnuCYI//dQY
	 j/EfCQw1GoYOxLXy3hRxwaFHMQ43HvaAK+tvIXss925C7Nmjz1dqw9NduMFLI4BwBF
	 qmhNJejMKy6EhNhOZhzJ9PSHneQ5FmduPV8h+3l4fauTdFO/xLvIiExDQhT4uvCi2h
	 vRP13fYLmrkFw==
Message-ID: <sashiko-outbox-249027@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] filelock: don't hand out a delegation that is being
 recalled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261204024948.26010-1-dennylin0707@gmail.com>
References: <20261204024948.26010-1-dennylin0707@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 03:14:05 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] filelock: __break_lease() skips delegation block when
  FL_UNLOCK_PENDING is set
- [Medium] filelock: di_waited in struct delegated_inode triggers retry
  across inodes
- [Medium] filelock: __break_lease() and try_break_deleg() miss open(3)
  and nfsd
- [Medium] filelock: __break_lease() rescans all leases on every wakeup
  (O(N^2))
--

commit df9b5ca846e82763521dadf099ffefce3e79aadd
Author: Hungyu Lin <dennylin0707@gmail.com>

filelock: don't hand out a delegation that is being recalled

This commit changes __break_lease() to loop back and break leases added whi=
le
waiting, and blocks new userland F_SETDELEG delegations on the inode for
twice lease_break_time when a breaker encounters a conflicting delegation on
retry.

> diff --git a/fs/locks.c b/fs/locks.c
> index 6e4ff7fcec053..2c7af1b7b9c63 100644
> --- a/fs/locks.c
> +++ b/fs/locks.c

[ ... ]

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

[Severity: High]
Can an unprivileged file owner bypass ctx->flc_deleg_blocked_until because =
it
is set after the FL_UNLOCK_PENDING and lease_breaking() continue statements?

CPU0 (victim)                     CPU1 (delegation holder)
try_break_deleg() -> -EWOULDBLOCK
break_deleg_wait() -> sleeps
                                  fcntl(F_SETDELEG, F_UNLCK)
                                  fcntl(F_SETDELEG, F_RDLCK) [D2]
                                  open(O_WRONLY | O_NONBLOCK)
                                    sets FL_UNLOCK_PENDING on D2
wakes, retry=3Dtrue, goto restart
  FL_UNLOCK_PENDING -> continue
  flc_deleg_blocked_until stays 0  <-- sleeps on D2 again

Because open(O_WRONLY | O_NONBLOCK) enters do_dentry_open() -> break_lease()
with retry =3D=3D false, it marks the freshly re-acquired delegation D2 with
FL_UNLOCK_PENDING without arming flc_deleg_blocked_until and returns
-EWOULDBLOCK immediately.  When the victim wakes or retries with retry =3D=
=3D
true, the loop hits continue and skips setting flc_deleg_blocked_until,
allowing the holder to hang unlink(), rename(), chmod(), or chown() until
interrupted.

Separately, break_deleg_wait() calls break_deleg(inode, 0) without passing
LEASE_BREAK_RETRY when di->di_waited is already true, so if D2 is replaced
before break_deleg_wait() runs, retry starts false again.  Updating
flc_deleg_blocked_until before the continue skips (or after
first_visible_lease() succeeds) and forwarding LEASE_BREAK_RETRY from
break_deleg_wait() would close both gaps.

[Severity: Medium]
Should this check fl->c.flc_flags & FL_DELEG rather than type =3D=3D FL_DEL=
EG?

break_lease() passes LEASE_BREAK_LEASE (type =3D=3D FL_LEASE), so it never =
sets
flc_deleg_blocked_until when breaking a userland delegation.  An open() with
O_ACCMODE =3D=3D 3 (O_WRONLY | O_RDWR) leaves f->f_mode =3D=3D 0, so do_den=
try_open()
increments neither i_readcount nor i_writecount before calling break_lease(=
),
letting the holder unlock on SIGIO and re-acquire the delegation indefinite=
ly
without hitting lease_open_conflict() and hanging open(path, 3).

Separately, try_break_deleg() only sets LEASE_BREAK_RETRY when di &&
di->di_waited is true, so nfsd callers that pass a NULL delegated_inode (su=
ch
as nfsd_unlink() -> vfs_unlink(..., NULL)) never arm flc_deleg_blocked_until
across retries.  A local file owner can repeatedly unlock and re-acquire an
F_SETDELEG delegation on recall and starve remote NFS clients with
NFS4ERR_DELAY/NFS3ERR_JUKEBOX.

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

[Severity: Medium]
Does jumping back to restart above list_for_each_entry_safe() turn
multi-holder recalls into O(N^2) scanning under ctx->flc_lock?

When N shared read leases or delegations are returned in order, each wakeup
discards the first_visible_lease() result, rescans all remaining entries on
ctx->flc_lease under spin_lock(&ctx->flc_lock) (calling leases_conflict() on
each before skipping FL_UNLOCK_PENDING), and calls first_visible_lease() a
second time.  For NFSv4 delegations, where nfsd_break_deleg_cb() sets
fl->fl_break_time =3D 0 and waiters wake every jiffy, this also adds a seco=
nd
full-list scan on top of time_out_leases() every tick.

Tracking insertions with a generation counter in struct file_lock_context
(incremented in generic_add_lease()) would let __break_lease() rescan only
when a new lease was actually inserted while waiting.

[ ... ]

> diff --git a/include/linux/filelock.h b/include/linux/filelock.h
> index e909db319067f..6b5ec34c9b6e6 100644
> --- a/include/linux/filelock.h
> +++ b/include/linux/filelock.h

[ ... ]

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

[Severity: Medium]
Can di_waited apply LEASE_BREAK_RETRY to an unrelated inode in multi-inode
operations?

vfs_rename(), vfs_link(), and vfs_unlink() reuse a single struct
delegated_inode across distinct inodes (for example old_dir, new_dir, sourc=
e,
and target in vfs_rename()).  Once break_deleg_wait() waits on the first
inode and sets di->di_waited =3D true, the very first try_break_deleg() on =
the
next inode passes LEASE_BREAK_RETRY and immediately arms
flc_deleg_blocked_until on it.

Even when all holders return their delegations promptly without re-acquirin=
g,
subsequent F_SETDELEG requests on that surviving file or directory then fail
with -EAGAIN for 2 * lease_break_time (90 seconds by default).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204024948.2601=
0-1-dennylin0707@gmail.com?part=3D1
