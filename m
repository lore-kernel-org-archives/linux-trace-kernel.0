Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607634;
	b=ZcTUKuPaSYmzM+6B0f2EyKArDWaGHR95Cf/sdBQImz7DVEthDnJ//BDHc/tSpUuINI8u
	 QBVkLHcwMMO64Po0plJuP5q7sUm7TR7pn9AKomeMUPAE+KoREmNxrDi4WeX++2Vn2eIuI
	 1KyNnLpGpsGY9NtE7NquFLQd6jWwoI91YjRn2jrpF2PNf2aeVzx4gVZy3EdDnA5+sbCHc
	 5pn02qcYsyQ6VNtwYT9b8ZO4giaLsSc/3OD9MYFPv8It0dJE9LjoIw1XticA2sjDRBqgE
	 FMfkyb9MDHu32Dy35MJYN6UrQQRTqXGlv9QHM9zGCdoeYxOvUqFefGEXO4TtKqo1BIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607634;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3REQtsb2DR5c7y//hbLeNmiBX/a40+sJ/wVBcfFhuzo=;
	b=g6Ky+SHdQwCOiBKMCMaV6+NTbTHi61kNImI1tyk+ZgYy+q+4EvSoMsmgQ6ikR56zdNGM
	 9tDW/UBxp49RSX953q6fOnP7ZHVjesaxKGt8Wqoz90cKH7vAQFIOSBMzsnIN4FubMX9g5
	 3UgC5nEl323GwoMplUVN1XQi3cDQVfXhHm3jxPkB0V5hlYvq6UQhcp55yPTOAaVm0ro5e
	 tK4H+8ZgxxsBxzp4ubkTqXtwRdfHqZSbp8Nrr74RPM3UA6v9hNbc9YDTqEcHw/xOgpUWc
	 j2GHoeSpodJV8fnD+q9xU+lBWmBSsLtMdsxVl4uJML7MtyGYu9n+DDJP9gW9zwi0HIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRrWj0oB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC997606A321
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRrWj0oB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCDEB1F00936;
	Mon,  7 Dec 2026 01:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796607634;
	bh=3REQtsb2DR5c7y//hbLeNmiBX/a40+sJ/wVBcfFhuzo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hRrWj0oBU/tHr0j0wXSk5O4rsU5Kmteks+P/5waUHd6vwDzS4emAhbu19FFnjbKni
	 p756fEoT8WQ9l3cNVDCii24pL1J/bott2Mlb1gnqmMNJWXiOAnXGNTO0rwJiOK2EJN
	 3mvXSQ+NqVyWOJy4YY0Ae93iitt9aJyPOAkQNsluiBM8n5vfKbLZIa27j0BTFJGWCN
	 eyCoGhCUpbHjDSt+nH6yHKJ1GNfbouzeqJjKrijG7TeN/PtLC+8toDt/Omd7Z3qMmG
	 jm4ESi52qaV98Ud+XnSgN52Kuu6cXLELBeEnI4hgNvETT6blFZW0idTRVEJbEhtuW9
	 Nuoc6mArKgBIQ==
Message-ID: <sashiko-outbox-253097@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 7/7] selftests: prctl: Add test for long thread names
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261205-tonyk-long_name-v9-7-98244983d8b3@igalia.com>
References: <20261205-tonyk-long_name-v9-0-98244983d8b3@igalia.com>
 <20261205-tonyk-long_name-v9-7-98244983d8b3@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 01:40:33 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests/prctl: missing feature probing and SKIP for
  PR_SET_EXT_NAME
- [Low] selftests/prctl: incomplete UAPI edge-case coverage for
  PR_SET_EXT_NAME
- [Low] selftests/prctl: incomplete changelog and missing Fixes tags for
  return fix
--

commit 1963f3e7e81aecb11464107535b00458fb480db6
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

> selftests: prctl: Add test for long thread names
>
> Add tests for the new interface to set and get long thread names. The
> kernel should accept the LONG_NAME and returning it accordingly. For the
> old PR_GET_NAME interface, the kernel should truncate the name up to 16
> chars. /proc/<task>/comm should return the same string ad PR_GET_NAME.
>
> While here, fix the check_is_name_correct() logic. It currently returns 1
> for success, or a negative number for error. EXPECT_TRUE() evaluates any
> non-zero value as true, so the error will be evaluated as a success. Make
> the logic more robust and straightforward by returning the results of
> strcmp() and expecting zero as success.
>
> Signed-off-by: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

[Severity: Low]
The return-value fix also applies to check_name(), which had the same
error-masking bug as check_is_name_correct(), though the commit message
only mentions check_is_name_correct().

Would it make sense to split the return-logic fix for both functions
into a separate preceding patch with Fixes tags so it can be backported
independently of PR_SET_EXT_NAME?

  Fixes: e0606daeaab4 ("selftests: prctl: Add new prctl test for PR_SET_NAM=
E")
  Fixes: d837813ff42e ("selftests: prctl: Add prctl test for PR_GET_NAME")

> diff --git a/tools/testing/selftests/prctl/set-process-name.c b/tools/tes=
ting/selftests/prctl/set-process-name.c
> index 3f7b146d36dfe..f05053aaba853 100644
> --- a/tools/testing/selftests/prctl/set-process-name.c
> +++ b/tools/testing/selftests/prctl/set-process-name.c

[ ... ]

> @@ -74,21 +112,26 @@ int check_name(void)
>  	if (res < 0)
>  		return -errno;
> =20
> -	return !strcmp(output, name);
> +	return strcmp(output, name);
>  }
> =20
>  TEST(rename_process) {
> =20
>  	EXPECT_GE(set_name(CHANGE_NAME), 0);
> -	EXPECT_TRUE(check_is_name_correct(CHANGE_NAME));
> +	EXPECT_FALSE(check_is_name_correct(CHANGE_NAME));
> +
> +	EXPECT_GE(set_ext_name(LONG_NAME), 0);
> +	EXPECT_FALSE(check_is_ext_name_correct(LONG_NAME));
> +	EXPECT_FALSE(check_is_name_correct(LONG_NAME_CAP));
> +	EXPECT_FALSE(check_name());

[Severity: Low]
Will this fail the existing rename_process test on kernels without
PR_SET_EXT_NAME support?

Because set_ext_name() passes NULL for arg3..arg5, an unsupported kernel
returns -EINVAL.  Moving the extended-name checks into a separate
TEST() case that calls SKIP(return, ...) with a reason string on -EINVAL
would preserve baseline PR_SET_NAME coverage and follow kselftest policy.

> =20
>  	EXPECT_GE(set_name(EMPTY_NAME), 0);
> -	EXPECT_TRUE(check_is_name_correct(EMPTY_NAME));
> +	EXPECT_FALSE(check_is_name_correct(EMPTY_NAME));

[Severity: Low]
Should this also cover the edge cases and error paths of
PR_SET_EXT_NAME and PR_GET_EXT_NAME?

LONG_NAME is 33 bytes, so truncation at TASK_COMM_EXT_LEN (64 bytes) is
never exercised.  Non-zero arg3..arg5 (-EINVAL) and NULL pointer
(-EFAULT) checks are also untested for both new prctl options.

In addition, check_is_ext_name_correct() is not called after set_name()
to verify that PR_SET_NAME clears the trailing extended bytes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-tonyk-long=
_name-v9-0-98244983d8b3@igalia.com?part=3D7
