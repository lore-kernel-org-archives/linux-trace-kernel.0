Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607629;
	b=DKji6JtjM6TqJbIDSPC8cWTmSEYQHyRb2tto5yCpWMrqqLaVIWaNUbKOq19QhCBfX5Em
	 ZCTr/VUrREjls366OuhD3+qg70x6uI5Q+8DXd15v4IyrK8VSUEJ93kVnStUg0o6Vt1pWJ
	 Gw6EbbMEUGjjKHKiPQWPvg8q5widOBIqq0tT5JdtRPOqxHGVPlMFf91pbLeNVaOV4ngti
	 431+V1Vak3jDEnWnKxwMMUFcor7jE8A/vCiGUnRFi6sqa8OBkwM/tGpjWMoX36SJbFR8X
	 BuljvogBfEbNB9UzuXvCVss3XuIIt/7/GzmkP0EUfR03lZIIyExHuw7vgSrkd4KWBzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607629;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ZhG1yM98JRNYcb7Tq/c9wzR1LRGR5yo3UKoaMCbUXAY=;
	b=PIG/7qIq7Zdy8oLOFFecpvezLRkxtmQP0jglDGNcsZVd9SisPNMsd++rC/J7ej0Ry2JZ
	 HTlV6k+vWLyL7pZp3i2wtcN10DPbbkFbt5JEetV6DiYVeqM7+rt/giaySDqgWuUCW/u1F
	 /h6+WSWqNoszkIXXE7f02cIWxK/rgILjuGXNmh0GnGJtciuQxDiZnl2iNUxpLq2EftSaa
	 NCnhWmWU6maQyxan7SQb7YH7uDezf4Q337xOZfi3b363ngId24tPOHalixPEeXPpe4RpU
	 Ka2Fn41PnTuVRVsmfZhr4BjPLIgeUoHnAr+BcoQA+0tnnH3lEgRDpf+8/IgaKiUDjDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEHcjpQD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2CAA606A326
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEHcjpQD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEA901F0093B;
	Mon,  7 Dec 2026 01:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796607629;
	bh=ZhG1yM98JRNYcb7Tq/c9wzR1LRGR5yo3UKoaMCbUXAY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fEHcjpQDhUgn5ILrrzGTF7mDO8n8fDg6/vr+JmoPN2V974e5iYcOXhkakaxV5zsSx
	 TMb9C/yMBY1q4tJoTJhIy0XMAu6iZ2HBXxhIsKWHlOkspLaYpYpNvbzuW6agoKsQcv
	 NelgVMvRPE2UqYhnjimRgxHkANfJ7zL+wCWQoczo3T/mbyeaO+tcIGy305wX1eAv3L
	 4s8X/DdiLo25cLjlEMKtN9eZm5M0+RVvI+cGSgN6+aEL4cXb4KtuslUFmKERUtTlrz
	 /A5dITReYf7C9tD6FnUYpHCjYwTHL0U+iqzUNeI/EslWiYYDPdUZtX8iQ2NVrLcHAM
	 vcXL2dScG1AKw==
Message-ID: <sashiko-outbox-253093@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 3/7] treewide: Prepare for expanding comm length
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261205-tonyk-long_name-v9-3-98244983d8b3@igalia.com>
References: <20261205-tonyk-long_name-v9-0-98244983d8b3@igalia.com>
 <20261205-tonyk-long_name-v9-3-98244983d8b3@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 01:40:28 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] stm: strscpy_pad() in stm_char_write() omits current->comm and
  breaks build
- [Medium] drm/i915: intel_display_driver_check_access() misses
  allowed_task comm cap
- [Low] drbd: drbd_thread_setup() caps current->comm to TASK_COMM_LEN
- [Low] treewide: commit message has \n typo and inaccurately describes
  changes
- [Low] blktrace: redundant strscpy_pad() under raw spinlock in
  trace_note_tsk()
--

commit 78cf69b4efad616f2cbe2d0c0640f37b21fd0a13
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

> treewide: Prepare for expanding comm length
>
> A lot of code make assumes correctly that current->comm has a length of
> TASK_COMM_LEN. Before expanding struct task_struct::comm, prepare the code
> to work with only the TASK_COMM_LEN subset of it.
>
> Use the optional size argument for snprintf to make sure the copy will
> match the destination size. For strncmps, set the compare to one less byt=
e,
> so the compare can work if one string is capped by TASK_COMM_LEN and have
> a \n as the final byte, while the other string has a character on this
> position.
>
> Signed-off-by: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

[Severity: Low]
Is this commit message accurate?  A TASK_COMM_LEN-capped string ends with a
NUL byte (\0), not \n.  Also, snprintf() does not have an optional size
argument; the i915 and nouveau hunks add a %.*s precision specifier to the
format string instead.

The changelog also omits the changes in kernel/trace/blktrace.c,
kernel/trace/trace_events_filter.c, and drivers/hwtracing/stm/core.c.

> diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_mai=
n.c
> index 890d1c898f239..c2f4929a10282 100644
> --- a/drivers/block/drbd/drbd_main.c
> +++ b/drivers/block/drbd/drbd_main.c
> @@ -304,7 +304,7 @@ static int drbd_thread_setup(void *arg)
>  	unsigned long flags;
>  	int retval;
> =20
> -	snprintf(current->comm, sizeof(current->comm), "drbd_%c_%s",
> +	snprintf(current->comm, TASK_COMM_LEN, "drbd_%c_%s",
>  		 thi->name[0],
>  		 resource->name);

[Severity: Low]
Should this keep sizeof(current->comm) instead of shrinking the bound to
TASK_COMM_LEN?

drbd_thread_start() creates the thread with kthread_create() using the same
format string, so copy_process() populates current->comm up to
sizeof(current->comm).  Once task_struct::comm is expanded, writing only
TASK_COMM_LEN bytes here truncates names for longer resource->name values a=
nd
leaves stale non-zero bytes past index 15, breaking the zero-padding invari=
ant
of task_struct::comm.  Keeping sizeof(current->comm) or using set_task_comm=
()
avoids both.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_display_driver.c b/driver=
s/gpu/drm/i915/display/intel_display_driver.c
> index 204810a11e463..782d1590e7c67 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_driver.c
> +++ b/drivers/gpu/drm/i915/display/intel_display_driver.c
> @@ -443,8 +443,8 @@ bool intel_display_driver_check_access(struct intel_d=
isplay *display)
>  	    display->access.allowed_task =3D=3D current)
>  		return true;
> =20
> -	snprintf(current_task, sizeof(current_task), "%s[%d]",
> -		 current->comm, task_pid_vnr(current));
> +	snprintf(current_task, sizeof(current_task), "%.*s[%d]",
> +		 TASK_COMM_LEN - 1, current->comm, task_pid_vnr(current));
> =20
>  	if (display->access.allowed_task)
>  		snprintf(allowed_task, sizeof(allowed_task), "%s[%d]",

[Severity: Medium]
Should the sibling snprintf() for allowed_task also cap
display->access.allowed_task->comm with %.*s and TASK_COMM_LEN - 1?

allowed_task has the same TASK_COMM_LEN + 16 size as current_task, and
display->access.allowed_task is a struct task_struct whose comm will expand
too.  Since drivers/gpu/drm/i915/Makefile enables -Wformat-truncation
unconditionally (and -Werror under CONFIG_DRM_I915_WERROR), leaving this
call unbounded will trigger a build warning or error once task_struct::comm
is expanded and truncate the [pid] suffix in the debug message.

[ ... ]

> diff --git a/drivers/hwtracing/stm/core.c b/drivers/hwtracing/stm/core.c
> index c7715439964e8..387f7596c0a9f 100644
> --- a/drivers/hwtracing/stm/core.c
> +++ b/drivers/hwtracing/stm/core.c
> @@ -634,7 +634,7 @@ static ssize_t stm_char_write(struct file *file, cons=
t char __user *buf,
>  		char comm[sizeof(current->comm)];
>  		char *ids[] =3D { comm, "default", NULL };
> =20
> -		strscpy_pad(comm, current->comm);
> +		strscpy_pad(comm, TASK_COMM_LEN);

[Severity: High]
Does this drop current->comm and break the build when CONFIG_STM is enabled?

The two-argument strscpy_pad(dst, src) treats its second argument as the
const char * source string and enforces __must_be_cstr(src), so passing
TASK_COMM_LEN fails to compile.  If the policy lookup is meant to use only
the TASK_COMM_LEN prefix, declaring char comm[TASK_COMM_LEN] and keeping
strscpy_pad(comm, current->comm) also avoids leaving uninitialized tail byt=
es
in comm once task_struct::comm is expanded.

[ ... ]

> diff --git a/kernel/trace/blktrace.c b/kernel/trace/blktrace.c
> index 8cd2520b4c99e..edc1377c3e3cb 100644
> --- a/kernel/trace/blktrace.c
> +++ b/kernel/trace/blktrace.c
> @@ -214,12 +214,14 @@ static void trace_note_tsk(struct task_struct *tsk)
>  {
>  	unsigned long flags;
>  	struct blk_trace *bt;
> +	char comm[TASK_COMM_LEN];
> =20
>  	tsk->btrace_seq =3D blktrace_seq;
>  	raw_spin_lock_irqsave(&running_trace_lock, flags);
>  	list_for_each_entry(bt, &running_trace_list, running_list) {
> -		trace_note(bt, tsk->pid, BLK_TN_PROCESS, tsk->comm,
> -			   sizeof(tsk->comm), 0);
> +		strscpy_pad(comm, tsk->comm);
> +		trace_note(bt, tsk->pid, BLK_TN_PROCESS, comm,
> +			   sizeof(comm), 0);
>  	}
>  	raw_spin_unlock_irqrestore(&running_trace_lock, flags);
>  }

[Severity: Low]
Can strscpy_pad(comm, tsk->comm) be hoisted out of the loop and before
raw_spin_lock_irqsave()?  tsk->comm does not depend on bt or
running_trace_lock, so copying it once beforehand avoids repeating the copy
inside the IRQ-disabled global raw spinlock when multiple block devices are
traced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-tonyk-long=
_name-v9-0-98244983d8b3@igalia.com?part=3D3
