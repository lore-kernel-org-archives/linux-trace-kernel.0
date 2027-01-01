Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798798560;
	b=lrIf/6c2gm4XjStom8EVyCg/s3rVcBfoJZMkw216GBfU/AdX/Munlw+/J0m1nMC6KZSS
	 3G2GpLfoJmQ+42GBKfPTUEU/xWUbsz0iXhO5yfi12G2w26vkJun3smHxB0Up1hK04vg5S
	 iE9sO7BdmqVLaMW6dgz5AT+6GbuHqBY5cczp9Ypa0zfVQdWGStlJoV/5FV5AvlevrIIyJ
	 Fy1DVcL5a5BadRe0iRitg+bVbs8nKAqlV4blHVxVu8/vaN7iRe4yqSHVmm94/mhnIj5Do
	 2q2WTT1MjDPKivr4lPq8fpTnweiki9Ebu95Ul5ZWc5zX+efVtjObSTHlYvqBO6d8TBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798560;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/+tHv2wILNWzaxJYOnbe2HYaruurSnWD0yXVr5ivaPk=;
	b=3eNZmFy279EuPKtjvDP57oKOi07k14OyWJ+BMV43z8aF2r44JJZZShES/2+73dFcbhDT
	 qR4SZg9JzJ4XP2KW7x6x/hHS+ZsShbjM9G97TDuplJF4udV/0xDoQTSwRCPWb4asbbatV
	 OWASJjUT2N8g8KvYOko9tbR7EEfUaKGsyIUVDc3eCp4UAoDTc6v08RCrHs/30H6fgbcSD
	 93kL3pJ2L7FS0tZMLP0IM8acpWlIEbddjWAvhXIiKmRs29qLHKvzErmQEV3v9Jo+wljx0
	 uK2a5doqnjTtTOPDiGRPMeIkg1s3mL+omc4rYAIBGsDqGteJ245SGJgV418IwncAqSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFLfkPd+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 078B0606A31F
	for <linux-trace-kernel@vger.kernel.org>; Fri,  1 Jan 2027 10:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFLfkPd+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D8051F000C4;
	Fri,  1 Jan 2027 10:15:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798798559;
	bh=/+tHv2wILNWzaxJYOnbe2HYaruurSnWD0yXVr5ivaPk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bFLfkPd+yR+TnkvNBau3g3PyXP6IOHdM8ToGqT2S+5AU667NPowYgTwiwLU46S11W
	 3xwT3WZ1EMY2uANn3Q78qvdTALex8SYFPB4Rw3nCPXiNybweDe8z9p9tfG1/aH8syK
	 sPyafp/YasGidcqcZo4xMKoKOqpkoodjORl+ivtovxRSWVwtsBe6wbR2pwuq0/dok7
	 cF2SFpBKD4wP6PTkL+GZA1B9vXxg0BD7M8egJJ91P4dyVjrcUrC5lziNndHTqP/IK9
	 dqI7PxnkWkSgmKzUWj5HNMbHdqKcy5dQsxjRdO61OdLH//ncTdkLuVFEIj59xcivGn
	 INBpcp1xKAP3w==
Message-ID: <sashiko-outbox-294653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 5/5] selftests/ftrace: Add accept cases for fprobe
 list syntax
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20270101093422.1854878-6-congnt264@gmail.com>
References: <20270101093422.1854878-1-congnt264@gmail.com>
 <20270101093422.1854878-6-congnt264@gmail.com>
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
Date: Fri, 01 Jan 2027 10:15:59 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/ftrace: non-POSIX regex \b causes false pass in
  fprobe_list.tc
- [Medium] tracing/fprobe: trace_fprobe_verify_target() ignores filter
  and nofilter
- [Low] selftests/ftrace: fprobe_list.tc does not verify :entry/:exit
  probe type
--

commit 438f6e7aed8b24ab65e226e575f225b16425bb88
Author: Seokwoo Chung (Ryan) <seokwoo.chung130@gmail.com>

selftests/ftrace: Add accept cases for fprobe list syntax

This commit adds the fprobe_list.tc ftrace selftest covering comma-separated
symbol lists with ! exclusions, :entry/:exit suffixes, and wildcard pattern=
s.

> diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_list.t=
c b/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_list.tc
> new file mode 100644
> index 0000000000000..ba0fb9de06560
> --- /dev/null
> +++ b/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_list.tc
> @@ -0,0 +1,116 @@

[ ... ]

> +# Setup symbols to test. These are common kernel functions.
> +PLACE=3Dvfs_read
> +PLACE2=3Dvfs_write
> +PLACE3=3Dvfs_open

[ ... ]

> +# Test 2: List with explicit :entry suffix
> +# (Should behave exactly like Test 1)
> +echo "f:test/list_entry_exp $PLACE,!$PLACE2,$PLACE3:entry" >> dynamic_ev=
ents
> +grep -q "test/list_entry_exp" dynamic_events
> +test -d events/test/list_entry_exp
> +
> +echo 1 > events/test/list_entry_exp/enable

[ ... ]

> +# Test 3: List with :exit suffix
> +echo "f:test/list_exit $PLACE,!$PLACE2,$PLACE3:exit" >> dynamic_events
> +grep -q "test/list_exit" dynamic_events
> +test -d events/test/list_exit
> +
> +echo 1 > events/test/list_exit/enable
> +
> +# Even for return probes, enabled_functions lists the attached symbols
> +grep -q "$PLACE" enabled_functions
> +grep -q "$PLACE3" enabled_functions
> +! grep -q "$PLACE2" enabled_functions

[Severity: Low]
Should Tests 2 and 3 verify that :entry and :exit actually register entry
and return probes?  enabled_functions lists attached symbols identically for
both, so a parser bug that drops :exit (or sets return on :entry) would
still pass.

Checking dynamic_events for :exit (which trace_fprobe_show() prints only
when trace_fprobe_is_return() is true) or checking __probe_ret_ip in the
event format file would confirm the probe type.

Also, in Tests 1-3, !$PLACE2 (vfs_write) does not overlap with vfs_read or
vfs_open, so those cases only check that !vfs_write is not treated as an
inclusion rather than overriding an included target.

[ ... ]

> +# Test 4: Wildcard pattern with exclusion
> +echo "f:test/list_wild vfs_read*,!$PLACE" >> dynamic_events

[Severity: Medium]
In earlier commit "tracing/fprobe: Support comma-separated symbols and
:entry/:exit", does trace_fprobe_verify_target() ignore ! exclusions during
event creation?

kernel/trace/trace_fprobe.c:trace_fprobe_verify_target() {
	...
	ret =3D fprobe_count_ips_from_filter(tf->symbol, NULL);
	return (ret < 0) ? ret : 0;
}

Unlike __register_trace_fprobe(), which passes tf->filter and tf->nofilter,
trace_fprobe_verify_target() passes raw tf->symbol with notfilter as NULL.
filter_match_callback() only applies exclusions when match->notfilter is
non-NULL.

As a result, a list whose exclusions cancel out all matched symbols (such as
vfs_read,!vfs_read) succeeds at creation time and fails only later with
-ENOENT when enabled.  Passing tf->filter and tf->nofilter when either is
set would align creation-time validation with registration.

[ ... ]

> +grep -q "vfs_read" enabled_functions
> +! grep -q "^${PLACE}\b" enabled_functions

[Severity: Medium]
Can \b in this negated grep cause a silent false pass on BusyBox/musl?

tools/testing/selftests/ftrace/README notes that ftrace test cases target
minimal BusyBox environments.  In POSIX basic regular expressions, \b is not
a word boundary and matches a literal b, turning the pattern into
^vfs_readb.

Because t_show() prints a space after each symbol name in enabled_functions,
^vfs_readb never matches vfs_read, so Test 4 passes even if !vfs_read
exclusion is broken.  Matching "^${PLACE}[[:space:]]" or "^${PLACE} " works
portably.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101093422.1854=
878-1-congnt264@gmail.com?part=3D5
