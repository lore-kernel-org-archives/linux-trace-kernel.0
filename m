Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607631;
	b=G6WSvdfR+VAet/pjOweIZ893nUDxkHVPvaFe2BFFY46tzpNvWbLuyVq/gamTmsvWl1Dg
	 2w/+i546XIuqoNj5qlaGSoAL8oxOFKCwfzXh//ZDNnljPPT4+WFP96ed/d7OMqfSrCX+k
	 f/SqJFvFVBTY1LNrazvHnFtpWluvHinX/On344sUDJYo2q26UViLp5UcghUmLku/wPPxP
	 ac8RXolK2AiK6lgnR3PYGa6r2R1MfS6AgN/4ugZVjmYSjIrJ1UKBtOtu0zzkJDaFFEo6P
	 +2XdnBJ2RjgMNyKFJhL/GQIuIzX+kFNvSCTu1IBueTvZpDQeLYvrXK0qEZaEZ0YT6kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607631;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=kzPuEmNFgYAtdUgaey9L7CsbUYUbrmiYF1q7oRs9W0g=;
	b=308Qmt5hMRtbOARgVLWWu67WWPGQBvUFpAvnXe4Kp9PM8zt6LtWYOCE3OrOQd0d3bgPL
	 sfbLJKq0jAEzVA/uQwaQQbOmMr6VcJtGceYKALiLe4AcFXYGyo1taf9ODms8tY1sP8SFV
	 ZoOrrjcefd7MSyVS2xQmUM0Z+f+Q4KL99EAJUWSCp1H74wM3HCTSz5jVW91y5Y58pi0dK
	 xXXzOx/pBcT/PySgSnx0ZHQhDCH1uts8TAmCl5aLn0U9K4ddMC/Y23TX/Srmt60RXqNYi
	 uDSxhVyBLqMwa2sR6hD/OGWrh37wcSxklwETXLOpSz35L4OmmAXFQL4IuUo97h7woHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0cdpUKs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 125C9606A321
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0cdpUKs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC5CC1F00936;
	Mon,  7 Dec 2026 01:40:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796607630;
	bh=kzPuEmNFgYAtdUgaey9L7CsbUYUbrmiYF1q7oRs9W0g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C0cdpUKskasxYdgxlN+UtxLsknSGsySGO+QWZP5hfUp4Vqv8+41lga4f4hz+zUwye
	 prz1X8xgObwPmfTklQRWzV0GKqP+kca6ejSq9wKejGnhmUAC9cTC49A8V2A+ME/WDt
	 HfR+TJPDx7GKfHqMIHrlq9kd0oDvB4x1l+h+8t3sU/1/4owUI+68N8C9QCaqW+YZVB
	 rchX74pHkHQC+fVu+pfmhDue6zJfznnrIF5l8ipg55QGJTKYCIfc6RGIQDpFFqjFQ5
	 M8eZFz1rrDxcmuySD2QeCn1DBELLh1lZyF5FRam7DjXqyypM99Z7FGpOs+7oVjU2st
	 9k52NGS45/IGw==
Message-ID: <sashiko-outbox-253094@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 4/7] lib/string_kunit: Add test for copy_task_comm()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261205-tonyk-long_name-v9-4-98244983d8b3@igalia.com>
References: <20261205-tonyk-long_name-v9-0-98244983d8b3@igalia.com>
 <20261205-tonyk-long_name-v9-4-98244983d8b3@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 01:40:29 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] lib/string_kunit: pre-zeroed bigger_buf makes
  string_copy_task_comm() vacuous
- [Low] lib/string_kunit: string_copy_task_comm() breaks string_test_*
  convention
--

commit eb77bd007ac0ce885744628ed7b0a7dbd7e2f50c
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

lib/string_kunit: Add test for copy_task_comm()

This commit adds a KUnit test for copy_task_comm() in string_kunit.c,
covering equal, smaller, and larger destination buffers.

> diff --git a/lib/tests/string_kunit.c b/lib/tests/string_kunit.c
> index 0819ace5b0275..30867eef1dc2a 100644
> --- a/lib/tests/string_kunit.c
> +++ b/lib/tests/string_kunit.c
> @@ -881,6 +881,43 @@ static void string_bench_strrchr(struct kunit *test)
>  	STRING_BENCH_BUF(test, buf, len, strrchr, buf, '\0');
>  }
> =20
> +#define TASK_NAME "task_name"
> +#define TASK_NAME_LEN 9
> +#define TASK_MAX_LEN TASK_COMM_LEN
> +#define SMALLER_LEN (TASK_NAME_LEN - 3)
> +#define BIGGER_LEN (TASK_MAX_LEN + 3)
> +
> +static void string_copy_task_comm(struct kunit *test)
> +{
> +	char str[TASK_MAX_LEN] =3D TASK_NAME, copy[TASK_MAX_LEN],
> +	     smaller_buf[SMALLER_LEN], bigger_buf[BIGGER_LEN] =3D {0};
> +	static struct task_struct task, *tsk =3D &task;
> +	int len1, len2, i;
> +
> +	/* set and get task name */
> +	strscpy_pad(tsk->comm, str);
> +	copy_task_comm(copy, tsk, TASK_COMM_LEN);
> +
> +	len1 =3D strlen(str);
> +	len2 =3D strlen(copy);
> +
> +	KUNIT_ASSERT_EQ(test, len1, len2);
> +	KUNIT_ASSERT_EQ(test, len2, TASK_NAME_LEN);
> +	KUNIT_ASSERT_EQ(test, copy[len2], '\0');
> +	KUNIT_ASSERT_TRUE(test, !strcmp(str, copy));
> +
> +	/* copy to a smaller dst buffer */
> +	copy_task_comm(smaller_buf, tsk, sizeof(smaller_buf));
> +	KUNIT_ASSERT_TRUE(test, !strncmp(str, smaller_buf, SMALLER_LEN - 1));
> +	KUNIT_ASSERT_EQ(test, smaller_buf[SMALLER_LEN - 1], '\0');
> +
> +	/* copy to a bigger dst buffer */
> +	copy_task_comm(bigger_buf, tsk, sizeof(bigger_buf));
> +	KUNIT_ASSERT_TRUE(test, !strncmp(str, bigger_buf, TASK_NAME_LEN));
> +	for (i =3D TASK_NAME_LEN; i < BIGGER_LEN; i++)
> +		KUNIT_ASSERT_EQ(test, bigger_buf[i], '\0');
> +}

[Severity: Medium]
Does pre-zeroing bigger_buf make the larger-buffer test pass vacuously?

copy_task_comm() clamps the copy to min(len, TASK_COMM_LEN) and leaves
bytes past TASK_COMM_LEN untouched.  Because bigger_buf and the static
task_struct are zero-initialized, asserting bigger_buf[i] =3D=3D '\0' up to
BIGGER_LEN passes even if the copy skips trailing zeroes or overreads.

Pre-filling copy, smaller_buf, and bigger_buf with a non-zero poison byte
(as string_test_strtomem() does) would catch missing termination under
CONFIG_INIT_STACK_ALL_ZERO=3Dy and verify that bigger_buf is zeroed only up
to TASK_COMM_LEN while trailing bytes keep the poison value.

Also, checking copy[len2] =3D=3D '\0' right after len2 =3D strlen(copy) is
tautological, and the boundary cases len =3D=3D 0, len =3D=3D 1, and a full
TASK_COMM_LEN comm without an early '\0' are not covered.

[ ... ]

> @@ -910,6 +947,7 @@ static struct kunit_case string_test_cases[] =3D {
>  	KUNIT_CASE(string_bench_strnlen),
>  	KUNIT_CASE(string_bench_strchr),
>  	KUNIT_CASE(string_bench_strrchr),
> +	KUNIT_CASE(string_copy_task_comm),
>  	{}
>  };

[Severity: Low]
Should this test be named string_test_copy_task_comm and placed before
the string_bench_* entries?

Commit dde915c5cba1 ("string: Convert KUnit test names to standard
convention") standardized functional tests here to string_test_*, so
KUnit filters like string.string_test_* will skip it.  If this test for a
linux/sched.h helper stays in string_kunit.c, it should follow that rule.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-tonyk-long=
_name-v9-0-98244983d8b3@igalia.com?part=3D4
