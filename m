Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831101;
	b=aVfswMvJMDHbT38Q2skFZ6AZCXXwcKf5jG8yt+FIUtnL086+Hq5xBxTAIcO/QswwE8cC
	 c6mTf9paI0TKClkKJcAKsF6bIg3uN0tyd/SBHFSNteHl0tgzWjVbAz0fs5yOMyDNi8tmn
	 xKDqM0tr/moivy77Vg6HaPol6udvIuYfn9I5sAK3xh+ZvcliptAp4XPiQJ0hS71NSGeDE
	 cbNByPtZPdaKng/FqKwEXpMNdkfV9YEK/NJ/SdL/KD1A2KjeH2pK4aEKQEb399EFicUwT
	 8gG4tnAD7RuFkK9UHIfxWn0dwl7O8eiZWi6c42KrI2lasRdU08cKgifmrGlWKJPkL5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831101;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=faCBgqt32lxuHKF1SlrSGFHVaDVUnma43CdPJX4DPCo=;
	b=0RKqTBmX2/Iq2VkJLarKxoQdj6FSh/Xtp2wPXJAXmCj/oq3XCcfAdeFqR1pF0KcFPlwy
	 Up9W+Ummb+esemq+mld2+5dBSOKAwOtnCpgIDCNwoUzpr4hWQxn1kfhIFncKsmOVBllLt
	 8mHHCKifgBkNcpOWGeDZXMhKH1GoaqK3PW3e0ZAZV64uh2Ps3Sar5j47ACm+JChuPgmDy
	 C75agr30dOMWLZ5yCwYRQ2uHE5E+lEycJkeywq6kYKj6wwDvRPu4nGMs9Li+2wQi8wggr
	 XZoGZsuwAWWrG5v8PVGyZj1fc+GXNeNkWgIK0TJrFSqWl3Un6nF0yr1PVG4XdLfuDIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXKPcFVV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D718E606A333
	for <linux-trace-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXKPcFVV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0C1E1F000DA;
	Mon, 21 Dec 2026 05:31:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831101;
	bh=faCBgqt32lxuHKF1SlrSGFHVaDVUnma43CdPJX4DPCo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UXKPcFVVnTwMqX3Zd4MMdptkGJZq9abWjaMIgAoJrB7FOH9IqcWISsd1zmV2adR3q
	 vFnQNjehv4oNhjOSj2l3gAmTScRtVXNwRy/bPzpz2rltDk/f4vKU4PdqnbfBvd395G
	 HdhjhURGHpyPnbcdmcSWDKMAF3BSGzvppftxcULPOTMJdDRK1zoGsqYaABbqkVjx73
	 AiM2p1zYl+WDxJTe5gmH5wQntCFaP1Ega17bnK9L14u/Mgheo13cteprf+hdlkNX5Q
	 x/MqCGfPKoriFg5/LOrkd2H7HeOWoDav46twLmBtzMos5SxU2RDbJ5qOqTzZOD0795
	 4YYSYV5tDEOmg==
Message-ID: <sashiko-outbox-280961@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracing: replace smp_mb__after_atomic() with smp_rmb()
 after atomic_read() in trace_recursion_record.c
Reply-To: sashiko-reviews@lists.linux.dev
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <179782992659.3852368.12015866900263678465@otcaix.iscas.ac.cn>
References: <179782992659.3852368.12015866900263678465@otcaix.iscas.ac.cn>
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
Date: Mon, 21 Dec 2026 05:31:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tracing: misplaced smp_rmb() and missing smp_mb() in
  ftrace_record_recursion()
- [Low] tracing: missing Fixes trailer for commit 773c16705058
--

commit cc701dec1f3c9674ad7048c5a27ce51ec4f200fc
Author: wangyang <wangyang25@otcaix.iscas.ac.cn>

> tracing: replace smp_mb__after_atomic() with smp_rmb() after atomic_read(=
) in trace_recursion_record.c
>
> Replace `smp_mb__after_atomic()` with `smp_mb()` after `atomic_set(&nr_re=
cords, -1)` and with `smp_rmb()` after `atomic_read(&nr_records)` in `kerne=
l/trace/trace_recursion_record.c`.
>
> Affected Location:
> - Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
> - File: `kernel/trace/trace_recursion_record.c:189`
>
> ```c
>         guard(mutex)(&recursed_function_lock);
>
>         /* If this file was opened for write, then erase contents */
>         if ((file->f_mode & FMODE_WRITE) && (file->f_flags & O_TRUNC)) {
>                 /* disable updating records */
>                 atomic_set(&nr_records, -1);
>                 smp_mb__after_atomic();
>                 memset(recursed_functions, 0, sizeof(recursed_functions));
>                 smp_wmb();
>                 /* enable them again */
>                 atomic_set(&nr_records, 0);
>         }
>         if (file->f_mode & FMODE_READ)
> ```
>
> Analysis:
> LKMM combinator misbinding across writer/reader paths in `kernel/trace/tr=
ace_recursion_record.c:38,110,189`.
>
> Verification:
> Verified directly against the target source tree; full project build and =
hardware test were not executed in this environment.
>
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

[Severity: Low]
This fixes invalid smp_mb__after_atomic() usage after non-read-modify-write
atomic operations.  Should this include:

  Fixes: 773c16705058 ("ftrace: Add recording of functions that caused recu=
rsion")

> diff --git a/kernel/trace/trace_recursion_record.c b/kernel/trace/trace_r=
ecursion_record.c
> index 0452c9c4c558e..fb562d1bce99e 100644
> --- a/kernel/trace/trace_recursion_record.c
> +++ b/kernel/trace/trace_recursion_record.c

[ ... ]

> @@ -108,7 +108,7 @@ void ftrace_record_recursion(unsigned long ip, unsign=
ed long parent_ip)
>  	 * be recorded again.
>  	 */
>  	i =3D atomic_read(&nr_records);
> -	smp_mb__after_atomic();
> +	smp_rmb();
>  	if (i < 0)
>  		cmpxchg(&recursed_functions[index].ip, ip, 0);
>  	else if (i <=3D index)

[Severity: Medium]
Should this be smp_mb() before atomic_read(&nr_records) instead of smp_rmb()
after it?

There are no subsequent plain loads for smp_rmb() to order here: the
function either returns or runs a cmpxchg() or atomic_cmpxchg() dependent
on i.  Meanwhile, the earlier store to recursed_functions[index].parent_ip
has no barrier separating it from atomic_read(&nr_records).

Store-load reordering can let atomic_read(&nr_records) execute before the
parent_ip store becomes visible.  If another CPU has already claimed slot 1
and advanced nr_records to 2 while CPU1 is populating slot 0, CPU1 can race
with recursed_function_open() truncating the table:

CPU0 (recursed_function_open)     CPU1 (ftrace_record_recursion)
                                  cmpxchg(&...[0].ip, 0, ip)
                                  /* parent_ip store buffered */
                                  i =3D atomic_read(&nr_records) /* 2 */
                                  smp_rmb()
                                  /* i > index (2 > 0), returns */
atomic_set(&nr_records, -1)
smp_mb()
memset(recursed_functions, 0, ...)
smp_wmb()
atomic_set(&nr_records, 0)
                                  recursed_functions[0].parent_ip =3D
                                    parent_ip  <-- stale data

Because CPU1's buffered store drains after memset(), a cleared slot is left
with a stale non-zero parent_ip.  Placing smp_mb() before
atomic_read(&nr_records) pairs with the smp_mb() between
atomic_set(&nr_records, -1) and memset() in recursed_function_open().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179782992659.385236=
8.12015866900263678465@otcaix.iscas.ac.cn?part=3D1
