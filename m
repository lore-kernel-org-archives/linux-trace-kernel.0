Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542535;
	b=AVa7DRZfiuPW6ef/ZmtbCZMSYMFg8UgnoE7RPdELbDTjguzVOEfadCJ15qE7avONFLm1
	 iRvsmImKuBWtgI9GOK0BiSP5uOt5FLR1sTKeoSgKttbkE2OAqIY3FnOZ3lac41FCLhiJ8
	 G8RSHWG4K9e20GQQhMAYbCE6jk0BpNNQWQIN66jcEdzMPvZX6MN30wbCdltpGoffZ8cmi
	 9qDJ72Emc6eLubPenpk2NKcsjjlx8Oc/G4kgBWBBtTfB2maBs8aWCkPGG+aOzglzrSRDH
	 vunXS9BN1/M/tYKy9OB8yjrFY/msbCV/Yr5JaWNgHKA+ED0k+uguSFgTzEDKuoXjlUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542535;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r7RupVjknlhsjTuMzV3+DuLn1D929a8pQm0ii/b2NPE=;
	b=QxxXMHXBbeMda5Hn5fqj5eSXmBNd+MOLo0qKVHGI2/GrlZ3aUH50x87UIJx8WAKgVl3E
	 3xj12Lfu8HzeQ27AV3IV/JcGnaCugqMEpnEGztmMaL2EZ2RrhbrA4g0hN51h6AzhfzTfN
	 9HetMQWfLBgMZ3SVi537dD/fgEqQ6PTqqexxPlXae4f2GRSNKy1J+oioNL0DIOyT62gS9
	 4iLB2x2CcdfcRvh0IPxBiWZNgaQhevD20SkY73tAKCXyV6fUYsdWS3Sys2SCXEvqPa4Bc
	 NSe/p45YSFc1ZVIV7Zc66Z2NLaKEw6PudCdQirk4gPx5UM1m0gP7OUGdoOp22sFIiyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NurSdTEK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D443606A31D
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NurSdTEK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68BFF1F000D9;
	Thu, 17 Dec 2026 21:22:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542535;
	bh=r7RupVjknlhsjTuMzV3+DuLn1D929a8pQm0ii/b2NPE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NurSdTEKCALJT42MhsB5SZ2lKXiaXu1SK1bY7BU3uKmR2CHy70r9bc6cotJpd9OR6
	 a0kWPhA0aPJ5W0Luw2yrwEKvKnQ8YkLZ85EJFvfJF1RhdUGoFGShfj4/JQmOblZuUA
	 On7Slel4FIlRfeWjcP4sV5R4jkT+6Rsdh7agAcWw91ymMT6lAvNOgQxoz5Rj+jCvv9
	 LdxVdLbYX+lMplY8hX6Y3g2F5fADGEjCVFHg7QLJ5ZPu6t6ct7FE18nH4N0ARf1AJy
	 aLIr42h9iDGyTO10A7ZvtdYnzNWui5s4VNmo/nY8+Z0bIAPwfBBhIP0R5QvO+S2qgs
	 sGMtULKumyDLw==
Message-ID: <sashiko-outbox-276234@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 4/9] lib/string_kunit: Add test for copy_task_comm()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216-tonyk-long_name-v10-4-84c6c6e7172c@igalia.com>
References: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
 <20261216-tonyk-long_name-v10-4-84c6c6e7172c@igalia.com>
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
Date: Thu, 17 Dec 2026 21:22:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] lib/string_kunit: static task_struct in
  string_test_copy_task_comm()
--

commit ddbb13bfaeea27931c56d7e1a50e784632d86b4b
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

lib/string_kunit: Add test for copy_task_comm()

This commit adds a KUnit test for copy_task_comm() covering equal,
smaller, and larger destination buffer sizes.

> diff --git a/lib/tests/string_kunit.c b/lib/tests/string_kunit.c
> index 0819ace5b0275..caa407b360736 100644
> --- a/lib/tests/string_kunit.c
> +++ b/lib/tests/string_kunit.c
> @@ -881,6 +881,51 @@ static void string_bench_strrchr(struct kunit *test)
>  	STRING_BENCH_BUF(test, buf, len, strrchr, buf, '\0');
>  }
> =20
> +#define TASK_NAME "task_name"
> +#define TASK_NAME_LEN 9
> +#define TASK_MAX_LEN TASK_COMM_LEN
> +#define SMALLER_LEN (TASK_NAME_LEN - 3)
> +#define BIGGER_LEN (TASK_MAX_LEN + 3)
> +
> +static void string_test_copy_task_comm(struct kunit *test)
> +{
> +	char str[TASK_MAX_LEN] =3D TASK_NAME, copy[TASK_MAX_LEN],
> +	     smaller_buf[SMALLER_LEN], bigger_buf[BIGGER_LEN];
> +	static struct task_struct task, *tsk =3D &task;

[Severity: Low]
Should tsk be allocated with kunit_kzalloc() instead of declaring a
static struct task_struct?

Declaring task and tsk as static keeps a full struct task_struct
(several kilobytes) in .bss and a pointer in .data for the lifetime of
the kernel when CONFIG_STRING_KUNIT_TEST=3Dy.  Allocating it with
kunit_kzalloc() lets KUnit free the memory when the test finishes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tonyk-long=
_name-v10-0-84c6c6e7172c@igalia.com?part=3D4
