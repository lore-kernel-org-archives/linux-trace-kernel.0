Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542542;
	b=yXwyIwIl9909bcVcuHtt3IvQKiFeDV2FRO/lNC1WpJtm/rs6DvsPV3UyC5K4ifupgaN0
	 RpMTJp6XIylvwTYl2LUvExh1FcSReFZ1Ph8pAukQeXkvy/VNyF4HhtoT/Jg/dqBJDYm5z
	 sbtfUL0xssfM1bDJZ0BEQ6HVfQ3rdX3vdc8obLHqpZLAcjXRM5vjhGqebpf5uJwbx1QIq
	 ty2jjbSFcF/dn3W41FGSG1pVwn4cDnP7AeApzRkPQtjrZlO1CBmjXsnmIwEdZZUFalf+k
	 Dfli7yFTcR9phjYte+ckD8CFnG5rOmAOY+qk6v8DaEjpYZUKxOIWojpXn3wUEndKl0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542542;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sdW8rIHMRF8sSkWM5QjhMsN8tPhITGD7zIdstkJvwyg=;
	b=U/UkoyF1S5q0IEGJA7qXX6d6pUMf2PVi8CEWUwLirpoE0lxZR1P/QUk0PNuGADjMutrp
	 1ohpihbnObCRYs8+XUfP7HtJ7ntN1TdIAs19KDYaFhNbc/7Dhm4uOCtE5g4IpYLmxstgw
	 1qLCwgXPp3s7SB+SK/JZ171SvJdml5haAR+1wt8FeEW0ubDA8GhxDgGuKTm7pThc6Te3J
	 Twn7lMD5zgXn5bcezur2Hs2C4+C6ZW58R6Maf7QRryp7I3eEHDm17nNY0y8/XEovYh2Wr
	 g2bjUpexWa+PPBh7SnvawufLjpLJqDhI39r6lZb9dPLiQSadfPGM+J8xpRBeOd6PSPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsmedbXA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADCA606A31D
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsmedbXA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03E0D1F000E7;
	Thu, 17 Dec 2026 21:22:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542541;
	bh=sdW8rIHMRF8sSkWM5QjhMsN8tPhITGD7zIdstkJvwyg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bsmedbXA4hCraAzFFu5hhftKIUqBUpUa92o+wuSYBnK4GQdQNaKJDPmrKkC/f/W2k
	 oDHb5ieWZdusHL4y/EDL78omK+2+aJqJQLrzcq9umlDNnJurly/ewv49yAMkcxAKnv
	 Rdwr/dJuP7jzUAHw6s3w5awWuaJC3eXBOU1+KwR55aFUmVUyANq5qxnfkeewESiz0H
	 vYN/jnI/ChnHbom6Vd29/u20Qlk/Zz6Jy99boB6ljl6SyxI3SiS4u+jJMsTlOuBTS8
	 s6DKrT02ViMc8DDWyiZxH+Bnas0s6fLhGXKsc091QbbgMn3SSWKo8g6etKesqflZVD
	 LNmR8RsLI5OGw==
Message-ID: <sashiko-outbox-276238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 8/9] selftests: prctl: Add test for long thread
 names
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216-tonyk-long_name-v10-8-84c6c6e7172c@igalia.com>
References: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
 <20261216-tonyk-long_name-v10-8-84c6c6e7172c@igalia.com>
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
Date: Thu, 17 Dec 2026 21:22:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/prctl: misplaced check_is_name_correct() fix breaks
  bisectability
- [Low] selftests/prctl: ext_process_name() fails to test truncation or
  tail clear
--

commit 8fb908592fdabe4b7817d096afabb6349bfcac1b
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

selftests: prctl: Add test for long thread names

This commit adds the ext_process_name test to set-process-name.c to
exercise the PR_SET_EXT_NAME and PR_GET_EXT_NAME prctl interfaces, and
updates check_is_name_correct() to return 0 on a match.

> diff --git a/tools/testing/selftests/prctl/set-process-name.c b/tools/tes=
ting/selftests/prctl/set-process-name.c
> index 843500051b13f..e97cbaddde1a7 100644
> --- a/tools/testing/selftests/prctl/set-process-name.c
> +++ b/tools/testing/selftests/prctl/set-process-name.c

[ ... ]

> @@ -35,7 +57,23 @@ int check_is_name_correct(char *check_name)
>  	if (res < 0)
>  		return -errno;
> =20
> -	return !strcmp(name, check_name);
> +	return strcmp(name, check_name);
> +}

[Severity: Medium]
Should this change to check_is_name_correct() be folded into commit
"selftests: prctl: Fix check_is_name_correct() logic"?

That earlier patch switched TEST(rename_process) to EXPECT_FALSE(), but left
check_is_name_correct() returning !strcmp(name, check_name).  That makes
TEST(rename_process) fail unconditionally at that commit, breaking git bise=
ct
and any standalone backport of that fix.

[ ... ]

> +	/* PR_SET_NAME truncates to TASK_COMM_LEN and clears the tail */
> +	EXPECT_GE(set_name(CHANGE_NAME), 0);
> +	EXPECT_FALSE(check_is_ext_name_correct(CHANGE_NAME));

[Severity: Low]
Does this actually test PR_SET_NAME truncation or tail clearing?

CHANGE_NAME is only 10 bytes, which is shorter than TASK_COMM_LEN - 1, so
truncation to TASK_COMM_LEN is never exercised.  In addition,
check_is_ext_name_correct() uses strcmp(), which stops at the first '\0' and
never verifies that the remaining bytes of the buffer are zeroed.

Passing LONG_NAME to set_name(), checking against LONG_NAME_CAP, and
verifying that all bytes after the '\0' terminator are zero would cover bot=
h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tonyk-long=
_name-v10-0-84c6c6e7172c@igalia.com?part=3D8
