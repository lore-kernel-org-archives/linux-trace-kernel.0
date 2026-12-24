Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115180;
	b=rgeQfNLNgokqKRwi7Q1aMyANyFjuGWJo/IJtZs7UGQO/tBtFpJvG6HPRU8LoY5eVBVph
	 U8I+7nPe5Vm6GJJuJmnwfRzsMz2beBMrGD+46Caqhd135y+b8PZm8POLYsVzB2sch1xdK
	 gCm9DkkbwNJ4YBVZVNCXK9Sycf8QuySBnL2zBsewdR7dAqdXM0dJdXu4skUnb0p5592JX
	 acC0GvlK99c1wgbnwk60rn/pEvww17CnIFSIwR1Ct8TfOKHQkHhD5aX9BJ4UlmLty3SM9
	 B7RylLyxAzu6Bxi0QpUThFqtv7dAokkPJ/fe1Poowx94h63U7Q2e+kdT1IgpyhrvXUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115180;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=boHzdVye3U1I50SIPtxyFMI9tz8q3nP9/L8z/UdB2LI=;
	b=YzYNteQf8KQc/qpseLqXXv83Ux2WE/J0PUvfjNhDsXsAEIbd/LGoq2FFBr3kWRW/sP8H
	 o7EKkN0KoPi1yvt5/En296vdaq0lpemFOfJch0qdLZ4VpBHr86I4jUAvukp0J+pbuB1I7
	 Dl2QcczQ1zq1DxKusm8kHRPQIffKbLsPXcbDuLX2v+/AJQtlluwb23vqtoT3GPtoQaw9G
	 HmKNtRMO3BdItvm6XJ4HcwP1F+SFcrNfNpIUsJBOH1WqYY+zhwJUQTN3KY0K1+p93L8kG
	 MpItleWppS+AQursSiDAIj5cjGoc2q1thFouIPlQIItldHE9xNJ1Lzvi+HioCa7AmQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckhKRlqg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3107B606A31A
	for <linux-trace-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckhKRlqg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE02E1F000D9;
	Thu, 24 Dec 2026 12:26:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115180;
	bh=boHzdVye3U1I50SIPtxyFMI9tz8q3nP9/L8z/UdB2LI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ckhKRlqgv/z8m9K/Z5m/SwXwGfU5YuAeXPkfa6C2ijVV5E0kEjpMuDvNxd41NG0l6
	 6vBxUW0LoQGIZQ8pra2v2T6GTwKIZbOyo2X4sZ275ZWCjdBBXye92knjDiOPgYnGwJ
	 4TL1GhrpulidaEp5lB8pHon4M69raCTrGiDogZgWY90FySuBTEfwpgIM/iXYSxyYyx
	 koCpt7TzDM6IV4NdxRWAPgTVV1pRN3V6nwQMwrcVcJzmPdA40id7cQ2ZSHiG5yxmUT
	 t8wf+Qve+KIB+f1JGgqBkoP92XGpyQUwJUWByUxw4xqv/cq7WWZ4p5E4wMDNXuMEsS
	 J4HKb9LlfLQMg==
Message-ID: <sashiko-outbox-287308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] proc: bootconfig: Track the output length without
 advancing a NULL pointer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qijun Xie" <xqjun0315@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261224122017.968448-1-xqjun0315@gmail.com>
References: <20261224122017.968448-1-xqjun0315@gmail.com>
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
Date: Thu, 24 Dec 2026 12:26:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] proc: bootconfig: missing Fixes tag for
  copy_xbc_key_value_list() UB fix
--

commit 11e9f7a14194a0046209e59782bf4d7147260391
Author: Qijun Xie <xqjun0315@gmail.com>

> proc: bootconfig: Track the output length without advancing a NULL pointer
>
> proc_boot_config_init() calls copy_xbc_key_value_list(NULL, 0) to
> measure the text for /proc/bootconfig. The formatter advances dst by
> each snprintf() return value and subtracts pointers to recover the
> length, even though the sizing pass has no destination buffer.
>
> Count bytes separately, as xbc_snprint_cmdline_filter() does. Only
> form a pointer into the destination while space remains. Otherwise
> use snprintf(NULL, 0, ...) to keep counting.
>
> Made with an AI coding assistant, reviewed by the submitter.
>
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>

[Severity: Low]
This fixes undefined behavior from NULL and out-of-bounds pointer arithmetic
in copy_xbc_key_value_list(), which was introduced with /proc/bootconfig.
Should this include a Fixes tag?

  Fixes: c1a3c36017d4 ("proc: bootconfig: Add /proc/bootconfig to show boot=
 config list")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224122017.9684=
48-1-xqjun0315@gmail.com?part=3D1
