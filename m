Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798338748;
	b=rcLOB3iUwdd1BLn6UW1ZV6Xf4ATsHsLzAJmtcMigX+MqF/ldDaeL5AT36a3146gieskt
	 +Tysg/8lrQOb/Gr3NDyLi1HIwKmGAln9ivEREjO8ojLowN+ORmxqrsniUGBFT/tnH9Wkk
	 0z3XzqF59epiemAIuHD6f+yLhr/6fQzgDVmBW+rvCogBgqlwzE9JCTCFk9/ikOMokWMlY
	 pAK0G9vFQq+w00ynSlKvt+PwLHvQ7YrqwMLxpJLy4qKeZu9Ws3/w8j59k7cMG13Kg9mxu
	 eB/7x+cEGNuoWvRwb/XJuzinwsVzOkWwMLA111aQpCc/fjtYN+TrvTZMgFnpdflWiSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338748;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6C82xoNpBfGP90rw4oE0N2WCPOqKy0w7VIRZlC31n58=;
	b=ABbC00hG+pCuGP2dv1qEgJeV37tv+OG52Ol0CNKq7+LPZzQfIE3TU1Nv7evtM2dxRF25
	 Pgz3iMlihLF0XqpDIH5UkkCZAvevnlYw6lhTBr9ZZi8j0Al95WsKJF+JlnZmuD1h3DVDo
	 TWFIKLUteIUXPX7k9b6qMb+Hz8B6RyNrkYifoEkYb54Kmx6RI6RMYXXgMjNRIfnyEC9nj
	 Hgi6FyIwtWNQ0V4jUQP8M1OEbqivcqxTITrkUkFIQWd1qOPGiCuc3M/61DacnC0NeQT0b
	 9wYiOzZ1CgoXhlO6d9dHrid0JqoNqEcaOKNQ0rB9zqXbzLk7CngloR6tOgPtVPw5inA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9f+0HLG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF96606A31A
	for <linux-trace-kernel@vger.kernel.org>; Sun, 27 Dec 2026 02:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9f+0HLG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 653AE1F000D9;
	Sun, 27 Dec 2026 02:32:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798338748;
	bh=6C82xoNpBfGP90rw4oE0N2WCPOqKy0w7VIRZlC31n58=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T9f+0HLGfLoM9aXq67yxzgHJN4C2iDKKxVvYoveaBi6TT9NBs3dJHZuknW1ajgppO
	 SZa2xoyOmPZczOyyENJQuqfO9QmFmIFhQfGszfO+dbKOa9IopR9egPvqjojBaP3lTe
	 Sl7V7oq+0Xgg9Eadlq4QG1eCViZzZ8oBtbcZFndZ6ixhsIZ8iFeCzQWJUe6ciEZISH
	 gHnQfZJvkvgvpt0qNrKeJUNYPMcqxGD4ZxVPJl5Xt38DeZaFj4cSdSdrOVpKVCUbgW
	 vXC4VkwsJdiXiVeTxYCVFlvQLCsgMkD5R4hQTJEged4Nm2UgowD2B9tuuzIb+tRsl2
	 1dDTAl5ZTwHDw==
Message-ID: <sashiko-outbox-289333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] fs: add RWF_WRITEBACK for early writeback without
 eviction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Omer Oz" <farukozderim@gmail.com>, "Alexander Viro" <viro@zeniv.linux.org.uk>, "Christian
 Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>, =?utf-8?b?TWF0?=
 =?utf-8?b?dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>
Cc: OmerOz007 <44067394+OmerOz007@users.noreply.github.com>, "Jeff Layton" <jlayton@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>, "Mathieu
 Desnoyers" <mathieu.desnoyers@efficios.com>, "Alejandro Colomar" <alx@kernel.org>, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261226023008.542985-1-farukozderim@gmail.com>
References: <20261226023008.542985-1-farukozderim@gmail.com>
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
Date: Sun, 27 Dec 2026 02:32:26 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] fs: missing Signed-off-by trailer in commit message
- [Medium] writeback: per-wb writeback_hint_bytes misestimates
  RWF_WRITEBACK budget
- [Medium] writeback: removed test_bit fast path in
  filemap_kick_early_writeback()
- [Medium] writeback: atomic64_t writeback_hint_bytes causes wb
  cacheline contention
- [Medium] writeback: renaming WB_REASON_DONTCACHE breaks tracepoint ABI
- [Medium] fs: kiocb_set_rw_flags() wrongly gates RWF_WRITEBACK on
  FOP_DONTCACHE
--

commit 84481331132d113c099b00542b7e19d8079a17d2
Author: OmerOz007 <44067394+OmerOz007@users.noreply.github.com>

> fs: add RWF_WRITEBACK for early writeback without eviction
>
> RWF_DONTCACHE couples early writeback with dropbehind. When readers
> follow closely behind a writer, dropping newly cached folios can force
> them to reread data from disk. The alternative, sync_file_range(),
> requires a separate syscall and submits I/O in the writer's context.
>
> Add RWF_WRITEBACK to reuse the RWF_DONTCACHE flusher wakeup at buffered
> write completion without marking folios for eviction. The hint neither
> targets a specific range nor changes durability guarantees.
>
> These writes do not contribute to WB_DONTCACHE_DIRTY, so estimate their
> share of the per-wb writeback budget from the number of bytes written.
> Cap the combined budget at WB_RECLAIMABLE when adding this estimate.
>
> Link: https://lwn.net/ml/all/20260511-dontcache-v7-3-2848ddce8090@kernel.=
org/

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required by the
Developer's Certificate of Origin before the patch can be applied.

> diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
> index e94a4f8943435..25a6289a412b1 100644
> --- a/fs/fs-writeback.c
> +++ b/fs/fs-writeback.c
> @@ -2545,20 +2545,30 @@ static long wb_check_start_all(struct bdi_writeba=
ck *wb)
>  	return nr_pages;
>  }
> =20
> -static long wb_check_start_dontcache(struct bdi_writeback *wb)
> +static long wb_check_early_writeback(struct bdi_writeback *wb)
>  {
>  	long nr_pages;
> +	u64 bytes;
> =20
> -	if (!test_and_clear_bit(WB_start_dontcache, &wb->state))
> +	if (!test_and_clear_bit(WB_start_early_writeback, &wb->state))
>  		return 0;
> =20
>  	nr_pages =3D wb_stat_sum(wb, WB_DONTCACHE_DIRTY);
> +	/*
> +	 * WB_DONTCACHE_DIRTY counts pages in dirty folios marked for
> +	 * eviction. RWF_WRITEBACK doesn't set that mark, so estimate
> +	 * how many pages to write back from the bytes written instead.
> +	 */
> +	bytes =3D atomic64_xchg(&wb->writeback_hint_bytes, 0);
> +	if (bytes)
> +		nr_pages =3D min_t(u64, nr_pages + DIV_ROUND_UP_ULL(bytes, PAGE_SIZE),
> +				 wb_stat_sum(wb, WB_RECLAIMABLE));

[Severity: Medium]
Can accumulating raw bytes in wb->writeback_hint_bytes misestimate the
writeback budget and over-flush unrelated inodes?

Unlike WB_DONTCACHE_DIRTY, which tracks clean-to-dirty folio transitions
in folio_account_dirtied(), filemap_kick_early_writeback() adds
cached_bytes on every RWF_WRITEBACK write and never decrements it.

Repeated overwrites of an already-dirty range inflate nr_pages up to all
WB_RECLAIMABLE pages on the wb.  Because wb_writeback() walks wb->b_dirty
in oldest-dirty order, this flushes unrelated buffered inodes sharing the
wb and breaks dirty coalescing.

Conversely, scattered sub-page writes under-count dirty pages because
DIV_ROUND_UP_ULL(bytes, PAGE_SIZE) divides the summed bytes.  Stale hint
bytes also remain if the pages are flushed or truncated first, which
seems fragile behind a permanent RWF_WRITEBACK UAPI flag.

[ ... ]

> @@ -2689,11 +2702,14 @@ void filemap_dontcache_kick_writeback(struct addr=
ess_space *mapping)
> =20
>  	/* An inode which was never dirtied has no wb and nothing to flush. */
>  	wb =3D unlocked_inode_to_wb_begin(inode, &cookie);
> -	if (wb && wb_has_dirty_io(wb) &&
> -	    !test_bit(WB_start_dontcache, &wb->state) &&
> -	    !test_and_set_bit(WB_start_dontcache, &wb->state)) {
> -		wb_get(wb);
> -		need_wakeup =3D true;
> +	if (wb && wb_has_dirty_io(wb)) {
> +		if (cached_bytes)
> +			atomic64_add(cached_bytes, &wb->writeback_hint_bytes);
> +
> +		if (!test_and_set_bit(WB_start_early_writeback, &wb->state)) {
> +			wb_get(wb);
> +			need_wakeup =3D true;
> +		}
>  	}
>  	unlocked_inode_to_wb_end(inode, &cookie);

[Severity: Medium]
Does removing the test_bit() fast path before test_and_set_bit() regress
multi-writer RWF_DONTCACHE and RWF_WRITEBACK scalability?

When WB_start_early_writeback is already set, every write completion in
generic_write_sync() now executes an unconditional atomic RMW on
wb->state instead of a read-only cacheline hit.  Under concurrent writers
sharing a wb, this bounces wb->state across CPUs along with wb->b_dirty
and other fields in the same cacheline.

Restoring the !test_bit() guard (with smp_mb__after_atomic() before it
only when cached_bytes is non-zero to order against writeback_hint_bytes)
would preserve the existing fast path.

> diff --git a/include/linux/backing-dev-defs.h b/include/linux/backing-dev=
-defs.h
> index 7713fd60c985d..1f308b3ba31b8 100644
> --- a/include/linux/backing-dev-defs.h
> +++ b/include/linux/backing-dev-defs.h

[ ... ]

> @@ -121,6 +121,7 @@ struct bdi_writeback {
>  	spinlock_t list_lock;		/* protects the b_* lists */
> =20
>  	atomic_t writeback_inodes;	/* number of inodes under writeback */
> +	atomic64_t writeback_hint_bytes;	/* RWF_WRITEBACK bytes since last kick=
 */
>  	struct percpu_counter stat[NR_WB_STAT_ITEMS];
> =20
>  	unsigned long bw_time_stamp;	/* last time write bw is updated */

[Severity: Medium]
Can placing a shared atomic64_t writeback_hint_bytes next to list_lock
cause cacheline contention under concurrent RWF_WRITEBACK writers?

filemap_kick_early_writeback() calls atomic64_add() on every RWF_WRITEBACK
write, dirtying the same 64-byte cacheline as wb->list_lock,
wb->writeback_inodes, and wb->stat[WB_RECLAIMABLE].  Under concurrent
writers this causes false sharing with __mark_inode_dirty() and flushers.

Tracking this with per-CPU accumulation, like wb->stat[], would avoid
per-write shared-cacheline bouncing.

> diff --git a/include/linux/fs.h b/include/linux/fs.h
> index 5fe20b3779317..bab1feccfe922 100644
> --- a/include/linux/fs.h
> +++ b/include/linux/fs.h

[ ... ]

> @@ -3592,7 +3596,13 @@ static inline int kiocb_set_rw_flags(struct kiocb =
*ki, rwf_t flags,
>  		if (!(ki->ki_filp->f_mode & FMODE_CAN_ATOMIC_WRITE))
>  			return -EOPNOTSUPP;
>  	}
> -	if (flags & RWF_DONTCACHE) {
> +	if (flags & RWF_WRITEBACK) {
> +		if (flags & RWF_DONTCACHE)
> +			return -EINVAL;
> +		if (rw_type !=3D WRITE || (ki->ki_flags & IOCB_DIRECT))
> +			return -EOPNOTSUPP;
> +	}
> +	if (flags & (RWF_DONTCACHE | RWF_WRITEBACK)) {
>  		/* file system must support it */
>  		if (!(ki->ki_filp->f_op->fop_flags & FOP_DONTCACHE))
>  			return -EOPNOTSUPP;

[Severity: Medium]
Should RWF_WRITEBACK be gated on FOP_DONTCACHE?

FOP_DONTCACHE advertises dropbehind I/O support and is only set on ext4,
xfs, nfs, and block devices.  Because IOCB_WRITEBACK is handled solely in
generic_write_sync(), this rejects RWF_WRITEBACK with -EOPNOTSUPP on
btrfs, f2fs, and other generic_file_write_iter() filesystems.

The commit message also leaves these new UAPI error conditions (-EINVAL
when combined with RWF_DONTCACHE, and -EOPNOTSUPP for reads, O_DIRECT,
DAX, or filesystems lacking FOP_DONTCACHE) undocumented.

> diff --git a/include/trace/events/writeback.h b/include/trace/events/writ=
eback.h
> index b7dfc9f7bb619..a2b93b3eb4f4e 100644
> --- a/include/trace/events/writeback.h
> +++ b/include/trace/events/writeback.h
> @@ -45,7 +45,7 @@
>  	EM( WB_REASON_FS_FREE_SPACE,		"fs_free_space")	\
>  	EM( WB_REASON_FORKER_THREAD,		"forker_thread")	\
>  	EM( WB_REASON_FOREIGN_FLUSH,		"foreign_flush")	\
> -	EMe(WB_REASON_DONTCACHE,		"dontcache")
> +	EMe(WB_REASON_EARLY_WRITEBACK,		"early_writeback")

[Severity: Medium]
Does renaming WB_REASON_DONTCACHE and its "dontcache" tracepoint string
break userspace tracepoint ABI?

Commit e1bf79628453 ("mm: kick writeback flusher for IOCB_DONTCACHE with
targeted dirty tracking") exported WB_REASON_DONTCACHE and "dontcache"
through TRACE_DEFINE_ENUM and WB_WORK_REASON, and the comment in enum
wb_reason notes these names are userland-visible.

Replacing it in place breaks tracing scripts and filters matching
"dontcache", prevents distinguishing RWF_DONTCACHE from RWF_WRITEBACK
flushes, and is not mentioned in the commit message.  Keeping
WB_REASON_DONTCACHE and appending a new reason value would preserve ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226023008.5429=
85-1-farukozderim@gmail.com?part=3D1
