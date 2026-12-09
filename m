Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855396;
	b=NeC1KMP4PmZ+uQeSizxqj2UuO5G8BuopWTB5ugf29gBmGB2AURRF+mKi4O7svdAdEY7r
	 nXMfQKIghlxbhMS+oPhwMGgM3toYCcoZZREVyLMx3uQI3R2xedY7eKkfRKnvakj3Kh8IO
	 40HRFypUlEX/wjEH2K5CUjnaq3wt1Sl9BvyPZfCC0pzjSZsjBqq587FtLgL0Lb4dvE/hD
	 wofJRzq7Ak3mXurzFHJ6difcoXXSSAHe1WUnO4Mpal3U9g/eylfK6ZKmQKb0ferArQ+lM
	 cDIDBq2h0NOeSRCFPBoY4i97YHDV60PKXP1uo9sTcoGNQ6tKK/ZRNWCVJBFaxL+RAiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855396;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1Iqubv2DlqYYwV5YnzBgpwEn0NLSDbB8IqOWjLj11AI=;
	b=JWTunpAFPQLXvQVdmxWnI1KdW/FzU6NDQwELCUe0J67SOsfyld7gDHsYS2Kp8IpIF+yZ
	 jRNhElCuNbK9FT+/lSDRiS6PTT263iQNvgJQ5KcgAoExZWnzbtWA+KGPdN+lolAHt3/2+
	 AJjDgW24iv+Nqs/NOFOZ6C79UUZDRRl3gSbxphqz83ZDEwVxyADPCJIZoDSERft+GZqCz
	 xk9a/OuurvHonS+Rf20wd+8aR/tXTnrLSBg8t3eSOmmloI2wvmnPyvbigpBaNCsrdtUmX
	 ZY+9Wp0ZKMoBjt47Q+E/luU6h105WOX4nXd26kzw55hHmmU0VSzeV7mc/ccozm4+LTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bjb6WAeJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A9D9606A31A;
	Wed,  9 Dec 2026 22:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bjb6WAeJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06C071F00936;
	Wed,  9 Dec 2026 22:29:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855396;
	bh=1Iqubv2DlqYYwV5YnzBgpwEn0NLSDbB8IqOWjLj11AI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bjb6WAeJd3Sa7JiyKOGXNCXrsdWYi+14OGRkMRBPuDHxx7CiQlwXTO6oe9iANH7wL
	 hn8PAcYxaELH/bTKgzBGUleEVP4rX6Q7SuTLYkv67orI1XMpCjLOo0aJvc5aTWvnwt
	 MSJI3i/RIbBB16B7B/t+LQBLDFTL+9/tlPvZ59Vo8U1mTaEIBHq4jpH16i+lPS4HNz
	 yaCAko0e+Oq25YK4d2JoEVXpjFJ0EVdmeRUx9qX2tALIs4ursgtiiV/agyYUI2BGQ4
	 yhpGuhA8ioUEOb4DqN7DvzevXWOSHv4DENQXPwYMyR05hOZqMUrc1kHqU10PX9qGu5
	 Hqs2H+v9e2Evw==
Message-ID: <sashiko-outbox-259797@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] landlock: Add "flags" to
 landlock_add_rule_{path_beneath,net_port} trace entry
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tingmao Wang" <m@maowtm.org>
Cc: linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261209222158.105039-1-m@maowtm.org>
References: <20261209222158.105039-1-m@maowtm.org>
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
Date: Wed, 09 Dec 2026 22:29:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/landlock: vacuous ruleset ID check in trace_fs_test.c
--

commit 6243daa0e224a233f61d3764f24dc9fd43ac4b55
Author: Tingmao Wang <m@maowtm.org>

landlock: Add "flags" to landlock_add_rule_{path_beneath,net_port} trace en=
try

This commit adds a flags field to the landlock_add_rule_path_beneath and
landlock_add_rule_net_port trace events so rule flags such as quiet are
explicitly reported.  It also updates the Landlock trace selftests to
check the new flags field and ruleset versions.

> diff --git a/tools/testing/selftests/landlock/trace_fs_test.c b/tools/tes=
ting/selftests/landlock/trace_fs_test.c
> index 64014ade3a0e9..4a521f25e4a71 100644
> --- a/tools/testing/selftests/landlock/trace_fs_test.c
> +++ b/tools/testing/selftests/landlock/trace_fs_test.c

[ ... ]

> @@ -225,21 +226,85 @@ TEST_F(trace_fs, add_rule_path_beneath)
>  	}
> =20
>  	/* Ruleset ID should be non-zero. */
> -	ASSERT_EQ(0, tracefs_extract_field(
> -			     buf, REGEX_ADD_RULE_PATH_BENEATH(TRACE_TASK),
> -			     "ruleset", field_buf, sizeof(field_buf)));
> +	ASSERT_EQ(0, tracefs_extract_field(buf, version_1, "ruleset", field_buf,
> +					   sizeof(field_buf)));
>  	EXPECT_STRNE("0", field_buf);

[ ... ]

> +TEST_F(trace_fs, add_rule_path_beneath_flags)
> +{

[ ... ]

> +	/* Ruleset ID should be non-zero. */
> +	ASSERT_EQ(0, tracefs_extract_field(buf, version_1, "ruleset", field_buf,
> +					   sizeof(field_buf)));
> +	EXPECT_STRNE("0", field_buf);

[Severity: Low]
Can this EXPECT_STRNE("0", field_buf) check ever fail when the ruleset ID is
zero?

landlock_add_rule_path_beneath formats the ruleset field as
ruleset=3D%llx.%llu, so tracefs_extract_field() extracts "<hex_id>.1" into
field_buf.  A zero ruleset ID produces "0.1", which still passes this check
in both add_rule_path_beneath_flags and add_rule_path_beneath.

Comparing against "0.1" (or checking the prefix before '.') would catch a
zero ruleset ID.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209222158.1050=
39-1-m@maowtm.org?part=3D1
