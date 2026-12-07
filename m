Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607633;
	b=qPrQdNir5EP799qLWSgoXN8skbHqYYIGLVeg9WmhGMppBk5OJuYfMhHBth8hllBcTkKy
	 +289uHa/+899B4JUD+FkQMOs9tXslswRQ/4sKqCMupJi8hUHJHgfqJL7MKI9xVyorIWRY
	 Rv5S7tVQFN7MYvBniF60Vm/Wj41+LUz9+nYedjsMLjUERNW5p5mMHO3k3GhF4BGlXowBj
	 c1dEZtqu+PBX04UL/ioVzwUeW7c4q8wRXI/ss26Iov3NVv0t2pn2hGYXz9nl59EERsH9C
	 5tYl7lPy6LF49s5NBrY477LWTQda4TvA2HIIVX5F0nm4HQOId+kJJ0aY5Nzl4u35Z+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607633;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ETYuIkZsgRJtmVHNwVV9yu7kC2ivXVF/klbH7pTNWU0=;
	b=n63cQebJux9Ny6AgZ0I9oU2WSA/EKN46mG6wNpbTIEoaPCqqwKc5Gjl6TU+koFivbcJ6
	 bYWvgYJIrsiYI2dGJNE2OAr16Ui4hUGwAmEdX8BC0GFr7FavQn2cAgffKuw9HwtXPAV1u
	 K/kgru/YdMW9BOEOPca1W3rygqe0sSfGB04tcL3LIPREDxz1ZhBPa/RHfGJO8zzW14f5Q
	 MKpxwyzs57QkguXBw+WhEMRk76g7VqRwedC6D4Vp4zuPd9LQ1MtjUAOvGxog+RRduSBtQ
	 Uc/5j24ggrPo26LPcNRTf9FweOwC2gwjjv0LhBfEDWqkJVtvgG/KG9k3FQDhfdVhpJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mV9Q54iv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B063606A330
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mV9Q54iv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C4EF1F00936;
	Mon,  7 Dec 2026 01:40:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796607633;
	bh=ETYuIkZsgRJtmVHNwVV9yu7kC2ivXVF/klbH7pTNWU0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mV9Q54ivNQ9UXipsAgGx01SP3+0W1ic+oeQfwztjc3ZkAxe2Vc06cpzyan24pah5U
	 E6ZyrlnGWQyfCxAdpM8bH7HoW/NhSMIFB7wXRSyUkhgFxmDcaUGUYbZrrRNGJJ27bR
	 jfwm9WmvQQcwUr+fLDG6jH8xHx/avRxnS7iaXDjtA1cfhYHKbUPrJ0a1K3ipRRcmds
	 +TX3BveKhabaccD6LCspFoEplPZAzUl8gp3A/QvLiD2fbR3clSt1wlG/5DQ46809kF
	 ICBYBlsoFaa4m2ANIyd4uvb7dngMmmh11IJOIwdKJhKRJ8bcVJlJzWRtvAZJJtw/bb
	 on6kl4n3hyRqQ==
Message-ID: <sashiko-outbox-253096@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 6/7] prctl: Add support for long user thread names
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261205-tonyk-long_name-v9-6-98244983d8b3@igalia.com>
References: <20261205-tonyk-long_name-v9-0-98244983d8b3@igalia.com>
 <20261205-tonyk-long_name-v9-6-98244983d8b3@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 01:40:32 +0000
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
- [High] prctl: TASK_COMM_EXT_LEN macro in uapi prctl.h collides with
  sched.h enum
- [Medium] prctl: PR_GET_EXT_NAME omits buffer length and hardcodes
  64-byte copy
- [Medium] prctl: PR_GET_EXT_NAME skips zero-padding on fortified
  strscpy_pad() race
- [Low] prctl: commit message omits new UAPI contract and sched.h change
--

commit bd547218cb27b5beda78669f9265e97944d0a7a1
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

> prctl: Add support for long user thread names
>
> Add support for getting and setting long user thread names with
> PR_{SET,GET}_EXT_NAME.
>
> Signed-off-by: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

[Severity: Low]
Could the commit message describe the new UAPI contract and the
set_task_comm() change?

It currently only restates the subject, without explaining why a new
prctl pair is added, the expected arguments and 64-byte truncation or
NUL-padding behavior, or why include/linux/sched.h relaxes the
BUILD_BUG_ON() in set_task_comm() from !=3D to <.

[ ... ]

> diff --git a/include/uapi/linux/prctl.h b/include/uapi/linux/prctl.h
> index b6ec6f6937195..b536c2fe382b6 100644
> --- a/include/uapi/linux/prctl.h
> +++ b/include/uapi/linux/prctl.h
> @@ -56,6 +56,11 @@
>  #define PR_SET_NAME    15		/* Set process name */
>  #define PR_GET_NAME    16		/* Get process name */
> =20
> +#define PR_SET_EXT_NAME    17		/* Set extended process name */
> +#define PR_GET_EXT_NAME    18		/* Get extended process name */
> +
> +#define TASK_COMM_EXT_LEN 64

[Severity: High]
Does defining TASK_COMM_EXT_LEN as a macro here collide with the
TASK_COMM_EXT_LEN enumerator added to include/linux/sched.h in commit
"sched: Extend task command name with TASK_COMM_EXT_LEN"?

include/linux/sched.h includes <asm/processor.h> before that enum.  On
arm64 (via asm/pointer_auth.h) and riscv, asm/processor.h pulls in
<linux/prctl.h>, expanding TASK_COMM_EXT_LEN =3D 64 into 64 =3D 64 and
unconditionally breaking kernel builds on those architectures.

Exposing an unprefixed TASK_COMM_EXT_LEN macro in
include/uapi/linux/prctl.h also pollutes the userspace prctl.h
namespace, where constants use the PR_ prefix.

[ ... ]

> diff --git a/kernel/sys.c b/kernel/sys.c
> index 6a72c7e644e70..e8867a276752a 100644
> --- a/kernel/sys.c
> +++ b/kernel/sys.c
> @@ -2538,7 +2538,7 @@ SYSCALL_DEFINE5(prctl, int, option, unsigned long, =
arg2, unsigned long, arg3,
>  		unsigned long, arg4, unsigned long, arg5)
>  {
>  	struct task_struct *me =3D current;
> -	unsigned char comm[TASK_COMM_LEN];
> +	unsigned char comm[TASK_COMM_EXT_LEN];
>  	long error;

[ ... ]

> @@ -2616,6 +2616,23 @@ SYSCALL_DEFINE5(prctl, int, option, unsigned long,=
 arg2, unsigned long, arg3,
>  		if (copy_to_user((char __user *)arg2, comm, TASK_COMM_LEN))
>  			return -EFAULT;
>  		break;
> +	case PR_SET_EXT_NAME:
> +		if (arg3 | arg4 | arg5)
> +			return -EINVAL;
> +		comm[TASK_COMM_EXT_LEN - 1] =3D 0;
> +		if (strncpy_from_user(comm, (char __user *)arg2,
> +				      TASK_COMM_EXT_LEN - 1) < 0)
> +			return -EFAULT;
> +		set_task_comm(me, comm);
> +		proc_comm_connector(me);
> +		break;
> +	case PR_GET_EXT_NAME:
> +		if (arg3 | arg4 | arg5)
> +			return -EINVAL;

[Severity: Medium]
Should PR_GET_EXT_NAME take a caller-supplied buffer length in arg3
instead of hardcoding a 64-byte copy?

Rejecting non-zero arg3 commits arg3 =3D=3D 0 to writing 64 bytes into arg2,
repeating the fixed-size ABI limitation of PR_GET_NAME and preventing
future comm length extensions or the len =3D=3D 0 size-query pattern used by
prctl_get_auxv().

Similarly, PR_SET_EXT_NAME rejects arg3 and silently truncates names
longer than 63 bytes rather than accepting a length or flags argument or
returning an error on truncation.

> +		strscpy_pad(comm, me->comm, TASK_COMM_EXT_LEN);
> +		if (copy_to_user((char __user *)arg2, comm, TASK_COMM_EXT_LEN))
> +			return -EFAULT;
> +		break;

[Severity: Medium]
Can this leak up to 63 bytes of uninitialized kernel stack memory to
userspace when CONFIG_FORTIFY_SOURCE=3Dy and CONFIG_INIT_STACK_NONE=3Dy?

comm is left uninitialized on the stack.  Under CONFIG_FORTIFY_SOURCE=3Dy,
sized_strscpy() reads me->comm in two unlocked passes (strnlen() then
__real_strscpy()), while a sibling thread can concurrently grow me->comm
via /proc/self/task/<tid>/comm:

CPU0 (PR_GET_EXT_NAME)            CPU1 (sibling thread)
strscpy_pad(comm, me->comm, 64)
  strnlen(me->comm, 64) =3D=3D 0
  len =3D 1
                                  comm_write() -> __set_task_comm()
                                    me->comm[0] =3D 'a'
  __real_strscpy(comm, ..., 1)
    comm[0] =3D '\0'
    returns -E2BIG
  /* skips memset() on < 0 */
copy_to_user(arg2, comm, 64)      <-- leaks comm[1..63] from stack

Because sized_strscpy_pad() only runs the zero-padding memset() when
sized_strscpy() returns >=3D 0, ignoring the -E2BIG return copies the
unwritten bytes of comm to userspace.  Zero-initializing comm or using
copy_task_comm(comm, me, TASK_COMM_EXT_LEN) avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-tonyk-long=
_name-v9-0-98244983d8b3@igalia.com?part=3D6
