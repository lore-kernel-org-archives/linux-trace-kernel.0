Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662343;
	b=kmnPr8/wt/IfGA9l+vYVgaqdLxTq+3KWdukUdrexgkmyEqY08NyqPb6wtsT5LhrmmqEe
	 1E1XNcjz0B9vTOSyQFeICUIHx8UaCDHhmdxNCw4zU6/UkiaDo1jMPoz3RgmSzZCSNgIOG
	 S89I3mNar79J5CYdgZenG+K0dZYq0oOwB76AicTIrasDiYq9nlfoYotggcVtbxitgGR4X
	 hitxnaAn9ABkcqJzqmSWqkDUQWrpE/oIiEHW0zc3gfJzZdToUHzM0SBC4632dx5lIB1Rq
	 CB/dNvffZcn7hFqUWRb+zccC6Y5gDqsYjc2dMJgFpMFBUgvCrrnIxWTQJlXBY1c4bIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662343;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ez8XYFJB8rOrnq7kGYkTrR0hkJ6u8A9hRtUB+KshD2Q=;
	b=fNIQ6kskLd4M//AgdExgIzde14gr5Pn1WUl+0y0M3KF8OAn2sS3Wt7f7pJwxiwKrd1jA
	 Ya4nrop2o62N2gT4wAhNf2sZdmOaunGuYDbNflt3OqZ2Mgo6O3r5GMga+hSZo0uLUQJf2
	 I1Fs77JtovS9oPlwyT9x3YLGal6+msNfRXdOfM9gTn9ODQgzgY08ct9oFZJUWzz+R8+Hy
	 R3vLF5jbLKoPmPWQ3ixlEQ8OTH0NTTVlN4TvO1KthKAgDuJhybj87SMxyx4VxdtxLoZsz
	 PBxJ3fHKTMUA0gpRvOttZCNCpuAPTLGOWD5Ypj56LkSb1li54+A80/karTTcYqfaq1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBXYz4qs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E461D606A32D
	for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBXYz4qs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 798121F000D9;
	Sat, 19 Dec 2026 06:39:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797662342;
	bh=ez8XYFJB8rOrnq7kGYkTrR0hkJ6u8A9hRtUB+KshD2Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eBXYz4qsACJvVnpuakp1grLRyIym/Ah/kyvp2we0+QLXm0wY2/8UpgRYgRikUVvOy
	 BHF/Hplrg5uK5U9fJSY5/4SWFGaXJ9WwaIZkUfFItJeQFHrMalTcd9xvAewj6bFAEt
	 aKXLNUX4s+ms0umOTvW0b4t+5XHYGrUQIAvCTIFcYEiCKn5zAW5jQ6V6LiiMB/RtIT
	 IDRx++bEVGRhxg5eoumsfALlyp7KnuYYiPdh9cOhhbEUB3Npd0ii77oahc5ub9LIbs
	 i6x44CQ9RaoMIMqS0yMDXcuREJoHoByeHWROyb1IhYKJf6ktM+yYNTLIyVcppU1Gyh
	 fDRHAA9Zz3Arw==
Message-ID: <sashiko-outbox-279122@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/3] rtla/tests: Test cleanup on SIGINT and SIGTERM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chaosheng Qu" <chaosheng.qu.linux@gmail.com>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <54b7954622ab517f4099b31ab4fd091f5baebcd0.1797661487.git.chaosheng.qu.linux@gmail.com>
References: <cover.1797661487.git.chaosheng.qu.linux@gmail.com>
 <54b7954622ab517f4099b31ab4fd091f5baebcd0.1797661487.git.chaosheng.qu.linux@gmail.com>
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
Date: Sat, 19 Dec 2026 06:39:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rtla/tests: timeout without --preserve-status masks signal
  shutdown errors
--

commit 2319dff507afdb66e98d4107b981804d5463d0b9
Author: Chaosheng Qu <chaosheng.qu.linux@gmail.com>

rtla/tests: Test cleanup on SIGINT and SIGTERM

This commit adds a set_timeout_signal() helper to engine.sh and uses
timeout to test SIGTERM and SIGINT cleanup in osnoise.t and timerlat.t.

> diff --git a/tools/tracing/rtla/tests/engine.sh b/tools/tracing/rtla/test=
s/engine.sh
> index 1cbc7b9f03882..97114ca4ae0b6 100644
> --- a/tools/tracing/rtla/tests/engine.sh
> +++ b/tools/tracing/rtla/tests/engine.sh
> @@ -179,6 +179,10 @@ set_timeout() {
>  	TIMEOUT=3D"timeout -v -k 15s $1"
>  }
> =20
> +set_timeout_signal() {
> +	TIMEOUT=3D"timeout -v -k 15s -s $2 $1"
> +}

[Severity: Low]
Can invoking timeout without --preserve-status mask shutdown errors in the
new signal cleanup tests in osnoise.t and timerlat.t?

Without --preserve-status, timeout discards rtla's exit code and returns
124 as long as rtla exits before the 15s SIGKILL grace period.  If
ops->main() fails on signal delivery, run_tool() still removes the tracefs
instances and exits with 1, which check() then silently accepts as 124.

Passing --preserve-status to timeout, expecting exit code 0, and matching
the timeout -v signal message would verify both signal delivery and a clean
shutdown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797661487.gi=
t.chaosheng.qu.linux@gmail.com?part=3D3
