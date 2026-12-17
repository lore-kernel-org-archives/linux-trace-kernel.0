Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542534;
	b=lraB0nxi/x++1XIesopWtAvt0LHMeuOokW9dYzBCzlo/INbkb2An1KnhrxE2hwQ01wzC
	 PGjfpoP/1h+JLoNmogpNgxjB9YUCVXCEO//TC0ctwgnyxgi3oFZBiuw5SPc08LMfarTYc
	 o0Ge+Fbur03E0dq8vmUSytpJnJk9YzyHxAam6W6ZjMbs7WfieZ4leq7oQmoZ+02fwRsmv
	 hoDGXcAvzmdDtMBTRwyDNGkJs76D5tETAnjw8KR6LrDlkvPqylTFWdysntUsB8lgSlgwJ
	 C3bL1JnascLmBQZTNEsVB7flLpBZ5tKTwY4hZDZAsmv1ydNjve6rKhsJFpXXJADiObQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542534;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Tt30XK8AjRTvQeONRIEJjN+1B2Xqoo+woHQk+Ea9HIY=;
	b=mFJ68gAB7F7A6AWODw/UYDAiAZq3ocdyCpmbS2m+MaA67NfdM4z0KEvCKhkRZ5nhqvON
	 re5QAzJEUkrcJrKAgxGdXAOHx8TeJrGcufX2joakwKr1dRJOCjs6Oinya9Fwl+lyqIkc9
	 GIROf7O1JLQ32G9qIDyCumH85lrgoVDoQ7NW2fBSWBQwvPLMKKf3gYQTr1zUoXgrKRAdw
	 LjX3nexmFVJebsfCJMhlvT2fVcMQrWR8+y9UaehJ9tlgs5Bpmy7uLxsqUHZJaBfVNrcT6
	 r58S0x4Da7qxNhtZ6KitAUXPgKO8ELwIxnqjtle0RRgUXMrieJPsSw9noPqskwWkCLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEa6S6dB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 464E1606A31D
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEa6S6dB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25A251F000D9;
	Thu, 17 Dec 2026 21:22:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542534;
	bh=Tt30XK8AjRTvQeONRIEJjN+1B2Xqoo+woHQk+Ea9HIY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MEa6S6dBxTJVk+E76xoBHSq4L6rdBIlfXcLPKzVE27OH+RB11Li5treWs4lgfVpHH
	 gxnL1tavXIIBf2VuD7i0HNBuPD/KR1uyOM3KwmHk9MV/ZKShvSi5oAuqbVDPESid87
	 32qHtt3YnJSLj0UMLr54mTtJWowSMZFUeMmWTRVWKnZ8oGdv6X7ro357QCIUDKOAmF
	 cdSh5WeKnqZRF9r45L+GJA6R3teBZzWiCDUUvhnI9bs2zIlamCzP8zDOy8dbylY0Nd
	 Ajb/eWPTQrmgBZ8IzQW11yI7XotIChrqld2EZnewP/5AEbCJW2sgyRO9ClnOxqMZuQ
	 tkUYu72bh9GLA==
Message-ID: <sashiko-outbox-276233@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 3/9] treewide: Prepare for expanding comm length
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216-tonyk-long_name-v10-3-84c6c6e7172c@igalia.com>
References: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
 <20261216-tonyk-long_name-v10-3-84c6c6e7172c@igalia.com>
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
Date: Thu, 17 Dec 2026 21:22:12 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: oss: off-by-one comm length limit in snd_task_name()
- [Low] treewide: commit message states TASK_COMM_LEN instead of
  TASK_COMM_LEN - 1
- [Low] blktrace: uninitialized stack leak in trace_note_tsk() via
  strscpy_pad()
--

commit 7b11ee9a4fffac86ecad44c5e6704de56513a218
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

treewide: Prepare for expanding comm length

This commit prepares various subsystems for expanding task_struct::comm
beyond TASK_COMM_LEN by capping comm formatting, copies, and comparisons
to the existing TASK_COMM_LEN subset.

> Use `%.*s` with TASK_COMM_LEN to specify how many characters should be
> printed, to match the current buffer length.

[Severity: Low]
Should this say TASK_COMM_LEN - 1 instead of TASK_COMM_LEN?  All six
%.*s format sites in the diff pass TASK_COMM_LEN - 1, which is the right
precision since TASK_COMM_LEN includes the NUL terminator.

[ ... ]

> diff --git a/kernel/trace/blktrace.c b/kernel/trace/blktrace.c
> index 8cd2520b4c99e..1bf122e7bf893 100644
> --- a/kernel/trace/blktrace.c
> +++ b/kernel/trace/blktrace.c
> @@ -214,12 +214,14 @@ static void trace_note_tsk(struct task_struct *tsk)
>  {
>  	unsigned long flags;
>  	struct blk_trace *bt;
> +	char comm[TASK_COMM_LEN];
> =20
>  	tsk->btrace_seq =3D blktrace_seq;
> +	strscpy_pad(comm, tsk->comm);
>  	raw_spin_lock_irqsave(&running_trace_lock, flags);
>  	list_for_each_entry(bt, &running_trace_list, running_list) {
> -		trace_note(bt, tsk->pid, BLK_TN_PROCESS, tsk->comm,
> -			   sizeof(tsk->comm), 0);
> +		trace_note(bt, tsk->pid, BLK_TN_PROCESS, comm,
> +			   sizeof(comm), 0);
>  	}
>  	raw_spin_unlock_irqrestore(&running_trace_lock, flags);
>  }

[Severity: Low]
Can this leak uninitialized stack bytes from comm[] into blktrace
events?

With CONFIG_FORTIFY_SOURCE=3Dy, sized_strscpy() computes len with
strnlen(tsk->comm, 16) and then passes len to __real_strscpy().  Because
__set_task_comm() updates tsk->comm locklessly, a sibling thread writing
a longer name can race in between:

CPU0                              CPU1
trace_note_tsk()
  strscpy_pad(comm, tsk->comm)
    sized_strscpy()
      len =3D strnlen(tsk->comm, 16)
                                  __set_task_comm()
                                    writes longer name into tsk->comm
      __real_strscpy(..., len)
        returns -E2BIG
    sized_strscpy_pad()
      skips trailing memset()
  trace_note(..., comm, 16, 0)  <-- copies uninit tail bytes

When sized_strscpy() returns -E2BIG, sized_strscpy_pad() skips the
trailing memset() and leaves comm[len..15] uninitialized.  trace_note()
then copies all sizeof(comm) bytes verbatim into the blktrace buffer,
exposing up to 15 stack bytes to privileged trace readers.

Zero-initializing comm (char comm[TASK_COMM_LEN] =3D {};) and using
strscpy() would avoid this.

[ ... ]

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 35a5fa67d6f9b..a85729ee62546 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c
> @@ -2486,7 +2486,7 @@ static int snd_task_name(struct task_struct *task, =
char *name, size_t size)
> =20
>  	if (snd_BUG_ON(!task || !name || size < 2))
>  		return -EINVAL;
> -	for (idx =3D 0; idx < sizeof(task->comm) && idx + 1 < size; idx++)
> +	for (idx =3D 0; idx < TASK_COMM_LEN && idx + 1 < size; idx++)
>  		name[idx] =3D task->comm[idx];
>  	name[idx] =3D '\0';
>  	return 0;

[Severity: Medium]
Should this bound be TASK_COMM_LEN - 1 instead of TASK_COMM_LEN?

snd_pcm_oss_open() passes a 32-byte task_name buffer to snd_task_name(),
so idx + 1 < size stays true at idx =3D=3D 15.  Once task->comm expands
beyond 16 bytes, a process with a 16+ character name has a non-NUL byte
at task->comm[15], causing this loop to copy 16 characters before
terminating at name[16].

snd_pcm_oss_look_for_setup() then compares task_name with strcmp(), so
existing 15-character procfs OSS setup entries will fail to match.
Bounding the loop at TASK_COMM_LEN - 1 (or using strscpy() with
min_t(size_t, size, TASK_COMM_LEN)) would preserve the 15-character
limit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tonyk-long=
_name-v10-0-84c6c6e7172c@igalia.com?part=3D3
