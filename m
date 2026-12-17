Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473360;
	b=SWxWI03gHcQGO5885JpgBO6vRBTb4/VQj0/9nY99YmG4LGSCw34gprt4XI+GSGzaZlLc
	 Bl1nFkGwFqgbWeA0EKellPVKRs1eXjW5wZtKdCQzfBfgwbRNiWGnHXMckAXefBKH55k55
	 9Tdf8StsnhkBSa6yhz0lxzLdD4CqPzzVPvG176hOJE+nFHbYjaUYHxcBtCT7X9+6jE49K
	 uwSN4e5J0MALzCBCiRsoYiH8FItrq/YuLcuzPPgqhvqUlRQ5MIPcUWXL0WHsOff4/1IM2
	 +cQ2HkJRh7v1DYAkXW56QQQ0Cwy+4RhppR6aSl70f82S4Ms7y/5WUtwvZXJYfpaew8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473360;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=myIP1nWLoj1HVP8FbUHAXyxWza6CGXMUVeyFS3fA8qA=;
	b=UY1vSUi4Bs7zy6ARTuW3Hg+LcmVKHoafmF79fvciXBIvxLIX5/qVXWH9k8HAWhBW483i
	 x66pnInORFj2tlpbowTNK8G7XlOe7UGQJnNUqwoI6+pkE96drUrtjUl+8ziPez3+/kpy0
	 JNrPORCOPaXiVw5T7Up1g7YHrV85qy78uG6aAOEFexUt8cTUQKIH45TpD+h/uac81dvu0
	 hKz+4O4wL/a5FYACUo0/R9QBOCR+s8N6vJfKfMx5lJERyO2DEjvIfC3hQrMQhl2blW4LK
	 Ipx/bVKBEstmLxaPdF951JEllHHurP/EGy3eeKflzPC2F3JqTF4d6my8XbKWxxs1Jjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=esMDiuac;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC54606A321;
	Thu, 17 Dec 2026 02:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=esMDiuac
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 247901F01565;
	Thu, 17 Dec 2026 02:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797473360;
	bh=myIP1nWLoj1HVP8FbUHAXyxWza6CGXMUVeyFS3fA8qA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=esMDiuac3PGFbyXPWU38GlBlFkIkh5/SOTHiSuacm2clZJQhfjPQQe7wwW0cp+m0a
	 ayNIoOsrGkBngHsuJ81ZZpLKiLxbwpkCmwL9KjeM+DAhDROduW3qW+j5OZjZaTeVQQ
	 LP+fYJmTE4pby34ztdEfckq6236a/PaF+avGU5cw9POUHHY3H9nwO8ym9xpbFJk2qr
	 olc1GVdQaKj8TTxZuvuHxDYayF6t1M1fZpwnvGE8hzpDtlIuucDXMvlygAoYBOY1cB
	 NroYEkKh3k1iR+Eq/gro1h6AWUdARvflcYPaRnLT96x+sVj4GmNMLPFoINypRQU4+Q
	 TD9ricAnqv1jA==
Message-ID: <sashiko-outbox-274351@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 1/4] bpf: Fix uprobe_multi pid filter once
 the thread group leader exits
Reply-To: sashiko-reviews@lists.linux.dev
To: "Odin Bjerke" <od.bjerke@gmail.com>
Cc: bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261217015555.30191-2-od.bjerke@gmail.com>
References: <20261217015555.30191-1-od.bjerke@gmail.com>
 <20261217015555.30191-2-od.bjerke@gmail.com>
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
Date: Thu, 17 Dec 2026 02:09:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: O(N) thread scan in uprobe_multi_link_filter() under
  global locks
--

commit 313c47c319c37cdfebdf1cbbc86e86b630c85c3e
Author: Odin Bjerke <od.bjerke@gmail.com>

bpf: Fix uprobe_multi pid filter once the thread group leader exits

This commit changes uprobe_multi_link_filter() to walk the target's thread
list under rcu_read_lock() and compare mm against the first thread with a
non-NULL mm, instead of checking only uprobe->link->task->mm.

Link: https://lore.kernel.org/all/20240827104052.GD30765@redhat.com/ # [1]

> diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
> index 4d59b1b1c6d26..f20f5f7c30ba4 100644
> --- a/kernel/trace/bpf_trace.c
> +++ b/kernel/trace/bpf_trace.c
> @@ -3200,9 +3200,27 @@ static bool
>  uprobe_multi_link_filter(struct uprobe_consumer *con, struct mm_struct *=
mm)
>  {
>  	struct bpf_uprobe *uprobe;
> +	struct task_struct *t;
> +	bool ret =3D false;
> =20
>  	uprobe =3D container_of(con, struct bpf_uprobe, consumer);
> -	return uprobe->link->task->mm =3D=3D mm;
> +
> +	/*
> +	 * The leader's ->mm is NULL once it has exited, so compare with
> +	 * the first thread that still has one.
> +	 */
> +	rcu_read_lock();
> +	for_each_thread(uprobe->link->task, t) {
> +		struct mm_struct *t_mm =3D READ_ONCE(t->mm);
> +
> +		if (t_mm) {
> +			ret =3D t_mm =3D=3D mm;
> +			break;
> +		}
> +	}
> +	rcu_read_unlock();

[Severity: Medium]
Can this for_each_thread() scan turn uprobe_multi_link_filter() into an O(N)
walk under global uprobe locks?

Ptraced sub-threads do not autoreap in exit_notify(), so they stay on
signal->thread_head as zombies with a NULL mm ahead of newer live threads
appended by copy_process().  Once the leader exits, every call to
uprobe_multi_link_filter() traverses all of those leading zombie threads.

If a privileged tracer attaches a large pid-filtered uprobe_multi link to an
unprivileged process on a shared library, that user can ptrace their own
process, accumulate unreaped zombie threads up to RLIMIT_NPROC, and
repeatedly mmap() the library.

uprobe_mmap() calls filter_chain() for every uprobe on the inode under the
global uprobes_mmap_hash(inode) mutex without calling cond_resched().  This
turns each mmap() into an O(K * N) pointer chase that stalls mmap() and
execve() on that library or hash-colliding inodes system-wide.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217015555.3019=
1-1-od.bjerke@gmail.com?part=3D1
