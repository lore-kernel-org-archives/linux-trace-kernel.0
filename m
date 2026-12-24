Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119768;
	b=OPI+0NVsyxv1ePuMhHqVktMF6R/ZGbNGWgtkPCe64INx6jDM62Z6LDAJplc8EoWlt8id
	 D7AelSwVpRLF3xB85rIYsotd90boL9jj2BxSwhJdZ+c0QVmfxuhhEz5iSnQWBFi8uhQRr
	 KsoPChFYvbxHLTVmcSQILws8omas5EHaib1MfwVNjdeumliNbSb8bnvsL4v1t1/SOOhsp
	 E/F7piI7cUaKz26SBOmYWAl8oBJV4Qrbj3UYX5UFRrcWdzlYpESGXOYx10cypmuUKDCPp
	 ua4WF3vVqgtQegL8ex4LsouRJ7a+309GLINWh9zjUAQoQE14YL4OKrIISI3X3QfiuTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119768;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UkWbz7v/d8PZMZYUu++DEKUwFoTpfpSLnQNQ2Lpw7Fg=;
	b=47dk3PVnODAlqRy3BhcMp3NtFZwSBOxzb0Oe81xEwe8/ACA519izVQe+K+kHY6rgispo
	 GdW+zqhJd1G90W9CEt2M4EGfGKOG7DkPKraePXnH+Qf03xmW7gv0LQbp5U1apzYOi6joN
	 2S3rBd7YcBv/MUVGUqZ/0EbX2juyrSLDimSKu3fxEBK4zZeNU13dxYvY0BiQaduX+V+fS
	 1uIQkuWuixZKsP5YAjZwDsLvQWF1HA9J31hEUNFoJPGG3Zwg1UeKMzHMME6pV/hWgPMSy
	 6xrF1+02ap54w28vCeJsUk5LaCM2qk9jxxUWpdZJBWsbRq3QsiMVfBjuf0m9bwQtQCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IfPwaaZF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ABB0606A31A
	for <linux-trace-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IfPwaaZF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 650801F000DE;
	Thu, 24 Dec 2026 13:42:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798119768;
	bh=UkWbz7v/d8PZMZYUu++DEKUwFoTpfpSLnQNQ2Lpw7Fg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IfPwaaZF9FoQtxwDvgY3Wl93HHxuSZ94wi+/AbHynS5hoqYoCaM/r4XceBn05XRAu
	 7IUoEd7pA7o0daF75whgJIaT9zXzdkylarVhLFGXM91GpcjFMiNm9xIvDzAa+HDOuX
	 TQ0eokZedftzV8jzELsEiLNkEdQzBYNDpkphqvnpWG9ZKF89uYKsOlWl+2uTmKx/4q
	 ksEYcK+CFvU1e0nzceeYCHoisFnIVky4uELcLoRQYaxI/n2w/Znb+fGn61TR+7Ok/f
	 AWiXYlcK9fSfQ4xNsB5XFeYSLoqml6sXv6Y8MgWeeXgebbyt223UOHTiLpmPm7ALDF
	 EsDUgMJKwxf2A==
Message-ID: <sashiko-outbox-287385@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] selftests/ftrace: Add test for kprobe event on
 module init function
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261224133530.1386156-1-congnt264@gmail.com>
References: <20261224133530.1386156-1-congnt264@gmail.com>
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
Date: Thu, 24 Dec 2026 13:42:47 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests/ftrace: kprobe_module_init.tc duplicates
  kprobe_module.tc
- [Low] selftests/ftrace: undefined exit_failure called instead of
  exit_fail
- [Low] selftests/ftrace: missing EXIT trap leaks trace-events-sample on
  failure
--

commit e3c4849adcd4d464a633c26bc999c72f4d8c13d1
Author: Cong Nguyen <congnt264@gmail.com>

selftests/ftrace: Add test for kprobe event on module init function

This commit adds an ftrace selftest that defines a kprobe event on
trace_event_init() while trace-events-sample is unloaded, then loads the
module to verify the event fires and unloads it again.

> diff --git a/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module_i=
nit.tc b/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module_init.tc
> new file mode 100644
> index 0000000000000..f0513227cce0b
> --- /dev/null
> +++ b/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module_init.tc
> @@ -0,0 +1,35 @@
> +#!/bin/sh
> +# SPDX-License-Identifier: GPL-2.0
> +# description: Kprobe dynamic event - probing module init function
> +# requires: kprobe_events

[Severity: Low]
Could this test case be folded into kprobe_module.tc instead of adding a new
standalone test file?

kprobe_module.tc already runs the same unload, probe-while-unloaded, reload,
and cleanup sequence on trace-printk.  samples/trace_printk/trace-printk.c
also defines an __init function (trace_printk_init()), so extending it avoi=
ds
duplicating the flow and depending on CONFIG_SAMPLE_TRACE_EVENTS.

[ ... ]

> +echo "p:event0 $MOD:$FUNC" > kprobe_events
> +test -d events/kprobes/event0 || exit_failure

[Severity: Low]
Should this (and the grep check below) call exit_fail instead of
exit_failure?  ftracetest defines exit_fail, so invoking exit_failure prints
a command-not-found error and exits with status 127 when an assertion fails.

[ ... ]

> +modprobe trace-events-sample
> +grep "event0:" trace || exit_failure
> +
> +:;: "Remove the module and check the event is not locked" ;:
> +
> +rmmod trace-events-sample

[Severity: Low]
Does a failing grep here leave trace-events-sample loaded?

ftracetest runs tests under set -e and does not unload modules on exit, so
failing before rmmod leaves the module, its 1 Hz timer, and its event-sample
kthread running.  An exit trap (trap 'rmmod trace-events-sample >/dev/null
2>&1 ||:' EXIT), as in test.d/event/tracepoint_string.tc, would clean it up.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224133530.1386=
156-1-congnt264@gmail.com?part=3D1
