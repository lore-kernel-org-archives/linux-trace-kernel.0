Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679658;
	b=VyRToqrIws5pC14GGbNIbxafkxkGmtb+OQ73GfGuvoUkWRuTT66i3l2YzrU7ej2duCaG
	 f40tIPL6RbfoUACNLvmsnbQulPP6Q+1FC0/ukYGOCZBmsMKvUjEr4gF31XI+PR3Vj4YJ4
	 /Yh+PRO9ySn/JeZbxx1Jl9FFI3rHISG8J41t2JeEmtMJ49g856Lt6+rnXlE8aGr8Fprx3
	 wVO9YuCXW2zZp3hhHjLl1UPQmMv365zAsLXpft0fBX3OMuxBi1FhBPD7V4FzFkir2l7Yk
	 u6z6BfnvkNwi9M+NrbvxAtGuKeFDv8LcKdUjLwfzI0IYhjXa4FcTCJz2rqXhU8ut4rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679658;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ez2JdtkdUtl2pq9RE2lT1og333gJAUPnmT2Z9N2AuZE=;
	b=TvRbFT9JjxUzWpruC7Oq5cESjzClew363/skXySEnqPdY6inF9jOyi8LBHDXsu6wpTeO
	 OjmFs6kXxITuYhfdXOBA5KQgrxjGXJfD9G5JKzE2UtPGNu8XXv9C+Tn+zcv7gGJeCEK3G
	 LcpIhEXJ7u4wZhb1f8tADrfdw0bL/PjeXg00r7OD2r7ziaDHd8fHSiRUGYIwxopVPOx5g
	 XnwpygbZB6ih3q0mVpP3t5IptGujeJp4+SCm6ROz3VD7mJ/XtqrgIYJFpV1QuS8b/VvT6
	 3LNi+Y+5q/Pd5zqHpZLvFfsQwRALh0l/9yIZZikXKnoGs9eD0fk40vECb3+BYX40Blg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U77P6tbA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D802C606A334
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U77P6tbA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A181F1F00936;
	Mon,  7 Dec 2026 21:40:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679658;
	bh=ez2JdtkdUtl2pq9RE2lT1og333gJAUPnmT2Z9N2AuZE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U77P6tbACQrZmBAAmlENw2XBkqoDZwUQq6Rl2X6kRO2SWcTWhwGijnB2n803zwLP2
	 k1MXu8TMDEUqNFxINXAOla4mUKiOmMn7NbR55paB6Np8mHYrCx5xJEU1rprr/MQi5T
	 9tN3fHxjQpnnLbMAlBDNdkbrzkD1bsygj0ifndJB5a1t1oW01og6/uaArZVJ5epAPo
	 eU50ZyYg+5ea+S8wks0WI/3zYb23R+SNlB+fHIPDrvx7p80xKJPuMJHh8mGVzALaUg
	 TrxgTpeB82BU9gsY+n02B4Q5RCCQ3brLwK+5a58pwuVrfG4mfyjwGfJFEdnYLR3eqH
	 vcVbknvxgeM6g==
Message-ID: <sashiko-outbox-255191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 20/40] tracing/timer: Split clock ID decoding into a new
 header
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-20-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-20-0cd360894879@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:40:58 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tracing/timer: trailing comma in decode_clockid() breaks
  print fmt
--

commit 2cca741ac6de147edb94b181221b197e6eb510c9
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

tracing/timer: Split clock ID decoding into a new header

This commit moves decode_clockid() from include/trace/events/timer.h into a
new include/trace/misc/timekeeping.h header, updates MAINTAINERS, and
reformats the macro.

> diff --git a/include/trace/misc/timekeeping.h b/include/trace/misc/timeke=
eping.h
> new file mode 100644
> index 0000000000000..28b23a23d385f
> --- /dev/null
> +++ b/include/trace/misc/timekeeping.h
> @@ -0,0 +1,14 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +/*
> + * Display helpers for timekeeping structures
> + */
> +
> +#include <uapi/linux/time.h>
> +
> +#define decode_clockid(type)						\
> +	__print_symbolic(type,						\
> +		{ CLOCK_REALTIME,	"CLOCK_REALTIME"	},	\
> +		{ CLOCK_MONOTONIC,	"CLOCK_MONOTONIC"	},	\
> +		{ CLOCK_BOOTTIME,	"CLOCK_BOOTTIME"	},	\
> +		{ CLOCK_TAI,		"CLOCK_TAI"		},	\
> +	)

[Severity: Medium]
Does the trailing comma after the CLOCK_TAI entry in decode_clockid() break
tracefs print fmt parsing?

In include/trace/stages/stage7_class_define.h, __print_symbolic is undefined
and TP_printk() stringifies its arguments verbatim, so the trailing comma is
emitted into /sys/kernel/tracing/events/timer/hrtimer_setup/format.

When libtraceevent-based tools such as perf or trace-cmd parse that format
file, they expect another { value, "string" } entry after the comma and emit
parse error warnings ("Error: expected type 4 but read 5"), while stricter
parsers reject the event format altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D20
