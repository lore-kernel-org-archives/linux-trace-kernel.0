Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542540;
	b=uElQdCleWH88g6k41MfqdYFxRcoqsCIv5fzZdFOSh2Mu9zAL2gXCCdc30PHyMOcNmPC5
	 zcdh71Icn4dMZvo71Vh4Smb1McDxfSnqRIvPt9IaWG8utslAaOEqKmPd2K8amVSKVxGni
	 L3swwyTMQhSleccwpWZOw3V+jIdyBzd4jTYYXpgy/TXQjHw2wfgU2Xty1L4ZKHcG2KqBc
	 Aa5xjYNwXI/C2TscunpO17S9tZCQKPBYcF/bA6yt/o+/rNeaCANpNOp3QJ8TOl6jUDi47
	 WUhJQ19olC9ZjU6JScED6nbrGRyCKQI/Hbpgpr6YySbDATn9RdaKZduk247SP64zy/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542540;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VokB5l2DvQVus0uTWQJ/A/lH0nA3KBCm4mCTRFy3yio=;
	b=UW/qowbkhfW953iv+mIDVxecWDs/Z2VzOVIhobgK8R0yBpdQINU/gOoMYwNH/jibMGsR
	 +UjOxukgGN6LHCg57XkUHBYaoiCxo16aQG6RTBxNAG0WRzZxS1Hp0QGw0T0XsWPbdiv3b
	 TdYKEapz50j/M11z/oGCLQRoAozoU2Uce+17NJobBwuuz2c1S4f/12EnRMRC4GuwgdmdY
	 be8SzsIe79HIV9zTrECbwJOtwfARkwhOWl4wdupDol92DLTclwZOpR/6cN069EhR3k11j
	 9WhTrpVBeBQhXlIUeJ6h/wDsHbTotmfVnpoCGNfV/Nmzkp94amC4Ek4H0THqFJMUdTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VlDLgk51;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A336E606A31D
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VlDLgk51
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A15011F000DD;
	Thu, 17 Dec 2026 21:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542540;
	bh=VokB5l2DvQVus0uTWQJ/A/lH0nA3KBCm4mCTRFy3yio=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VlDLgk51n0ohoxXfVNmJKy5i51WfavS4y+3Zydn892qrL8r6a5EFtffZ23065CCd/
	 604/ywUdLKD1wYfZ3r9Y/6CfjgNg/6rIKHEiFbvwQJIDmAUjn8ADiwxodDvcLlWpbl
	 c4i/Cd0b83NtgQkWj+Y+RYVjAQoIcF8HotYPye5qzD1vZyUn+KwT5qesIBN2gsSHgp
	 wte/oFNnZ0hTnzJfprgQRNcMWxLIaPuckeVg9AwhnmRabcuAyo52hRtjj7khO90GEx
	 Fi1SCzS+EeOtnVrHa8LHQ0F88HJ9q1FhJvl/i28cOHu9WVpvKWlsjb1HrwwEONRBwv
	 arozB+T7+6SNw==
Message-ID: <sashiko-outbox-276237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 7/9] selftests: prctl: Fix check_is_name_correct()
 logic
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216-tonyk-long_name-v10-7-84c6c6e7172c@igalia.com>
References: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
 <20261216-tonyk-long_name-v10-7-84c6c6e7172c@igalia.com>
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
Date: Thu, 17 Dec 2026 21:22:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/prctl: check_is_name_correct() still returns
  !strcmp()
--

commit 3c429b1ec9fe850bfeb7c0ce2b7940a1869249e3
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

selftests: prctl: Fix check_is_name_correct() logic

This patch changes check_name() to return 0 on success instead of 1 and
switches the assertions in TEST(rename_process) from EXPECT_TRUE() to
EXPECT_FALSE().

> diff --git a/tools/testing/selftests/prctl/set-process-name.c b/tools/tes=
ting/selftests/prctl/set-process-name.c
> index 3f7b146d36dfe..843500051b13f 100644
> --- a/tools/testing/selftests/prctl/set-process-name.c
> +++ b/tools/testing/selftests/prctl/set-process-name.c
> @@ -74,21 +74,21 @@ int check_name(void)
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
> =20
>  	EXPECT_GE(set_name(EMPTY_NAME), 0);
> -	EXPECT_TRUE(check_is_name_correct(EMPTY_NAME));
> +	EXPECT_FALSE(check_is_name_correct(EMPTY_NAME));

[Severity: Medium]
Does check_is_name_correct() still return !strcmp(name, check_name)?

Because the negation was not removed from check_is_name_correct(), it
still returns 1 on a match and 0 on a mismatch.  With both assertions
switched to EXPECT_FALSE(), the rename_process test fails on a working
kernel and passes on a mismatch, breaking bisect and standalone backports.

The change to check_is_name_correct() ended up in commit "selftests:
prctl: Add test for long thread names" instead and should be moved into
this patch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tonyk-long=
_name-v10-0-84c6c6e7172c@igalia.com?part=3D7
