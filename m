Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928535;
	b=3wxcCMd6mA3o7BAn8+yiYtYFpcHco49Am0Yawbvecj5bi513Wb+v3vv9ApOyxvohAInM
	 vK/7TO6mrIKZx3lQl74uWYUpNSoNKK2nSC4ucoLVEs7X/lFOH0XBBOwV01WcseRl5HY1n
	 eWRIHDsihEFdboEMrSuBoo4jfaVVZP10Fp+7bV5RHX5GDlhEwreDxVuk+kl2ECOabULHf
	 949UjhLqStkQKFO/jPV75A1bDwaFJbMHbfmZQz92Jexkv35LHYP+Dx7V/dd+nDwmvtgHg
	 2n2XbkLIGCX7eez60yRIdfBTnRXRRJI70HtRmdyOcNlHwrvTCDOxj064yPNaTEUua2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928535;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a52lXBoJs7BvcbpEmp7AaKhqR+/ZW4ypt5D5g/VWNq0=;
	b=3fmqVXiAct72RO6vOrcPsornxYzQ+ydnFMkwzr0WGHjbznPbwZWZ+r8/NEiw4BkIlQD/
	 RV29IIO8LERfFfu9A37Gq4uN8XvHimw5zFQi6VDycDUIuHtWCuGd4GEVTezQJOTG+9aE1
	 s97NNhdk9ZlmyD0wloQ5Ee6nkmEtWyzI5W+5sH+ADGf8FTzlE00lhisLDkWubIuZtdrHQ
	 6A4F7aZAzYInV6VjvyAIUxMqZxUXn6siwuIGVncQ5hefUNLYVDLuN7n8aVJoCZuJplBPV
	 vO2WUPqeX1rSpCuhWrobOQg2RCNZCohZBCV4AawwsflAa77hzCvGq0H/TV78/kFxOFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnAmPghG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0264606A6AE
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnAmPghG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 619321F00A12;
	Thu, 10 Dec 2026 18:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928534;
	bh=a52lXBoJs7BvcbpEmp7AaKhqR+/ZW4ypt5D5g/VWNq0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RnAmPghGNagKhMTdMW9Q/FKANe/NqFLCOFrODgGpywPdwsqWsyz26Dy88AIBINVti
	 vJ9bu2OCbnoAENQLWsn9qjT6jRPCt4D0hORvrfAI0PQZ/EgkjoY2FUHaQLXR06UVZ+
	 mgg1IrqXA4vvfsAJnml5m3zdAFX+HB6aAbLZxtMm2nnyzO3spz+tjAPSAoZwkOsdHM
	 1THs9W5crEpJAdjApPGpbERrlLaLIcNGms91uqEado8X7rNdYx3jvoT5UdlfQmpbZV
	 n2Y8Neit63bWNsAIPjN0KrMPqdRYNqPtfIyEzA5uGAFaRtIkB9gIXcbnlVCkfmzcXf
	 SAwFjGo3uW5Ig==
Message-ID: <sashiko-outbox-261876@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] rv: Add rb_head tracing monitor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Donnefort" <vdonnefort@google.com>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261210180542.276431-4-vdonnefort@google.com>
References: <20261210180542.276431-1-vdonnefort@google.com>
 <20261210180542.276431-4-vdonnefort@google.com>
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
Date: Thu, 10 Dec 2026 18:48:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] rv: off-by-one nr_update check for clear_update in rb_head
  monitor
- [Low] rv: unconditionally disables ftrace and KCSAN across all RV
  objects
--

commit 9171c6bb13a5b815bbb6b3f2641ad3b0c4e251e1
Author: Vincent Donnefort <vdonnefort@google.com>

rv: Add rb_head tracing monitor

This commit adds the rb_head per-CPU hybrid automaton RV monitor under a
new tracing container to verify ring-buffer head page flag transitions in
rb_handle_head_page().

> diff --git a/kernel/trace/rv/Makefile b/kernel/trace/rv/Makefile
> index c895d81dfdad9..d0a825746fd7e 100644
> --- a/kernel/trace/rv/Makefile
> +++ b/kernel/trace/rv/Makefile
> @@ -1,6 +1,8 @@
>  # SPDX-License-Identifier: GPL-2.0
> =20
>  ccflags-y +=3D -I $(src)		# needed for trace events
> +ccflags-remove-$(CONFIG_FUNCTION_TRACER) +=3D $(CC_FLAGS_FTRACE)
> +KCSAN_SANITIZE :=3D n
> =20
>  obj-$(CONFIG_RV) +=3D rv.o

[Severity: Low]
Should ftrace and KCSAN instrumentation be disabled across all of
kernel/trace/rv/?

Because these rules are unconditional, every RV object loses function
tracing and KCSAN coverage even when CONFIG_RV_MON_RB_HEAD is disabled (the
default, since CONFIG_RV_MON_TRACING is off), and KCSAN is disabled even
when CONFIG_FUNCTION_TRACER is off.

Could these be gated on CONFIG_RV_MON_RB_HEAD and scoped to the objects on
the rb_head_page_set() call chain, or documented here and in the commit
message if subsystem-wide suppression is intended?

[ ... ]

> diff --git a/kernel/trace/rv/monitors/rb_head/rb_head.c b/kernel/trace/rv=
/monitors/rb_head/rb_head.c
> new file mode 100644
> index 0000000000000..50e6065ebf450
> --- /dev/null
> +++ b/kernel/trace/rv/monitors/rb_head/rb_head.c

[ ... ]

> +	case clear_head_update_rb_head:
> +		if (cpu->nr_head_update <=3D 1)
> +			return false;
> +		cpu->nr_head_update--;
> +		return true;
> +	case clear_update_rb_head:
> +		if (!cpu->nr_update)
> +			return false;
> +		cpu->nr_update--;
> +		return true;

[Severity: Medium]
Should clear_update_rb_head check cpu->nr_update <=3D 1 instead of
!cpu->nr_update, matching clear_head_update_rb_head above?

In handle_rb_head_page_set(), clearing RB_PAGE_UPDATE falls through to
clear_update_rb_head whenever nr_head_update > 1.  If a buggy transition
clears the last RB_PAGE_UPDATE link in that state, ha_verify_constraint()
decrements nr_update to 0 while staying in update_head_update_rb_head.

That lets the violation go undetected, and a subsequent nested writer
sequence can return the monitor to head without reporting an error.  The
same nr_update > 0 check in tools/verification/models/tracing/rb_head.dot
would also need to be nr_update > 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210180542.2764=
31-1-vdonnefort@google.com?part=3D3
