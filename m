Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542539;
	b=Dn5nUX0uiNW1TNzTfVItqIqvnA1nkGGDsOVXN8+uPuHkqWTExGkdyLyYGelT43/rM6fx
	 Zaq9KPmph/QpXVddmyG79FdsWcCPImkeBM6E+aN5gmJRHZ7aZWfcbqsz6lw/O0J3XMlZw
	 gcpQYYKrY2muLy+hTJW8ZFxg5Ba+IMQ+3zW45lHcLLSAQCVyCNiuhhZbhTf/IRIQ/Rf6q
	 l+6+Xy8PFLCUYLQQS9QeCuLQG/o00U48KAYeDGJI5X33BOOSJdH0nnYbEqxU2nKMV13V0
	 kvhHrvGZC81XPrGJNGyndRDHrekA/7+Hlyd77G2jQ9Md+1gY/+BXCYFD9CEyUhmcAzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542539;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jDDm8gc8aeqDn8y0z78JJ0/XiU7sKuLzBR4obu8goho=;
	b=XSGM/VZbXqxiq7exMoqv0A5ATziRh5S3fF6uy2Vau2WnvYYmWQjWq/63qJd458aH+36I
	 H5/6Qt3f0NJDtUg36b6AkaeJe6NZAmPHud+TxOK81V7Dw5PAVJkwVVfJSC9CxPqlfsQTm
	 KYgwL2I12Sz8oNe+PPpivB32yoUW7UouD/oNpUfkEBz1LnsFjQ/Uu5P8u8MA0BIloSnIR
	 ehgZgAfSYP786oABHKqCPSg+fCw4veKdit3DQ67hTwAhgd5mYjeRvikRzNgK7MN+W+npC
	 lCUUsmkqLiU+9xxOpGQz1l87hB+DFIGGngi7s6VQWkCeV/LMdFA+gKXxFdVwpSYxr/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BU9UJ9aT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE63606A323
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BU9UJ9aT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7B491F000DC;
	Thu, 17 Dec 2026 21:22:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542539;
	bh=jDDm8gc8aeqDn8y0z78JJ0/XiU7sKuLzBR4obu8goho=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BU9UJ9aTD6iof99aw2YqDbFSqje6kLPFg0rJ6VymQ126+9pW0D5n32paRD7FRry9o
	 YPUURzivoqfn45euj/3EF5Jr6Dj5nD8evX78wlq48btxwk4/GsSxsXIsFVAiaiX/5h
	 c4S9n16cAWYlxMdPtlv5xiVRAF/TR6FBYNopAMO5eNibAGpdSbYSqH45BcHIoedKz2
	 5NdclFff2uDZCVBVSlIbigyAuTumSV2yU7CIViozp8GNqcBPsBG3zqtbHzxmMV4mqr
	 y82mweVja2WKQghWVSezCf0fc+lO3T/DQlvWlpKrELCC4QgD4gEaDQV5nBpvIDgPEP
	 jDW7zkzul8vRQ==
Message-ID: <sashiko-outbox-276236@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 6/9] prctl: Add support for long user thread names
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216-tonyk-long_name-v10-6-84c6c6e7172c@igalia.com>
References: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
 <20261216-tonyk-long_name-v10-6-84c6c6e7172c@igalia.com>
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
Date: Thu, 17 Dec 2026 21:22:16 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] prctl: PR_{SET,GET}_EXT_NAME backfill skipped UAPI numbers 17
  and 18
- [Medium] prctl: PR_GET_EXT_NAME omits buffer length and unguarded size
  coupling
- [Low] prctl: unnecessary top-level 64-byte comm zero-init in
  sys_prctl()
--

commit 2314bda6691221924661599ad01d45ca88a27c16
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

prctl: Add support for long user thread names

This commit adds the PR_SET_EXT_NAME and PR_GET_EXT_NAME prctl options to
set and retrieve thread names up to 64 bytes, relaxes the set_task_comm()
size assertion, and enlarges and zero-initializes the comm buffer in
sys_prctl().

> diff --git a/include/uapi/linux/prctl.h b/include/uapi/linux/prctl.h
> index b6ec6f6937195..7fe4afd30926d 100644
> --- a/include/uapi/linux/prctl.h
> +++ b/include/uapi/linux/prctl.h
> @@ -56,6 +56,10 @@
>  #define PR_SET_NAME    15		/* Set process name */
>  #define PR_GET_NAME    16		/* Get process name */
> =20
> +#define PR_SET_EXT_NAME    17		/* Set extended process name */
> +#define PR_GET_EXT_NAME    18		/* Get extended process name */

[Severity: Medium]
Should PR_SET_EXT_NAME and PR_GET_EXT_NAME be appended after PR_SET_CFI
instead of backfilling 17 and 18?

Those numbers have been unused since commit 651d765d0b2c ("[PATCH] Add a
prctl to change the endianness of a process."), and newer options have
been allocated sequentially at the end of the range.

Reusing 17 and 18 lets existing seccomp-BPF policies that filter prctl
options by numeric range (such as option <=3D PR_SET_ENDIAN) silently
permit the new calls, and collides with tooling expecting unassigned low
numbers to return -EINVAL.

[ ... ]

> diff --git a/kernel/sys.c b/kernel/sys.c
> index 6a72c7e644e70..019e64841fc58 100644
> --- a/kernel/sys.c
> +++ b/kernel/sys.c
> @@ -2538,7 +2538,7 @@ SYSCALL_DEFINE5(prctl, int, option, unsigned long, =
arg2, unsigned long, arg3,
>  		unsigned long, arg4, unsigned long, arg5)
>  {
>  	struct task_struct *me =3D current;
> -	unsigned char comm[TASK_COMM_LEN];
> +	unsigned char comm[TASK_COMM_EXT_LEN] =3D {0};
>  	long error;

[Severity: Low]
Does comm need to be zero-initialized at the top level of sys_prctl()?

The commit message says =3D {0} prevents PR_GET_EXT_NAME from leaking stack
memory without CONFIG_INIT_STACK_ALL_ZERO, but strscpy_pad() already
writes all TASK_COMM_EXT_LEN bytes (zero-padding after the NUL, and
writing every byte on truncation).

Keeping a 64-byte zero-initialized array here adds 48 bytes of stack
frame and redundant zeroing to all unrelated prctl options.  Moving the
PR_{SET,GET}_{EXT_,}NAME handlers into static helpers (like
prctl_get_auxv()) and dropping =3D {0} avoids both.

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
> +		strscpy_pad(comm, me->comm, TASK_COMM_EXT_LEN);
> +		if (copy_to_user((char __user *)arg2, comm, TASK_COMM_EXT_LEN))
> +			return -EFAULT;
> +		break;

[Severity: Medium]
Should PR_GET_EXT_NAME take a buffer length in arg3 instead of
unconditionally copying TASK_COMM_EXT_LEN bytes?

Permanently binding arg3 =3D=3D 0 to a fixed 64-byte write repeats the
extensibility limitation of PR_GET_NAME instead of taking (addr, len)
like prctl_get_auxv() and returning the full length.  PR_SET_EXT_NAME
likewise rejects arg3 and silently truncates names past 63 bytes.

In addition, PR_TASK_COMM_EXT_LEN in include/uapi/linux/prctl.h is only
linked to internal TASK_COMM_EXT_LEN by a comment, with no static_assert
or BUILD_BUG_ON.  If TASK_COMM_EXT_LEN is ever increased, PR_GET_EXT_NAME
will compile cleanly and overflow 64-byte userspace buffers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tonyk-long=
_name-v10-0-84c6c6e7172c@igalia.com?part=3D6
