Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382869;
	b=SuSlLW7B0iFoGTmOqgwxiWW2Gj1WzeQbXIr8yo5XcO/4sajjSJ9QkIU7MoeW2qIgxYxI
	 wBTr/W3bQCtu5OiyJULp9XaTmX7Wng4c2STuab7AbwlQJNgpspRXsWjJw21VyG/7tEJ/f
	 1k0PYM9z0WvJkr9evzfg8MbopLH+pI4u8bE97gA86Nm1SFgVgK7XiFCIZWyeqaQrNazfq
	 o7QvqtQRlTbFRtGEMSd0itXAliaTZIgtrYrtqeXIJgcF/ozyp/xY61eIItp1nDMa/Ww3n
	 SdYFz67WZk0Yn76i16Zwt0w6Yc0qplAyOiPX/MEoEM+atLihxNhXkRlnS+Gq7XNV6LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382869;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E709p+iOJ5n7Zc6zsTxDv2WnpnAEX2mUHB+xEqpb4QA=;
	b=U8S8X5KxKd2R6T/elP+pqGtF1yJZX+6bOQPPNuaPqReIbvVOKwh4mU53u08UuDYNS8bi
	 axX9MGiAI7OTx6aU9u7YSQA+9laMpTiA15vy6lSwSPMG59h9BWx4jGfSd7FQbUuvEJGfp
	 ScAHDIEUWKkH0U7otp0OjCV7bLgPffWjTdXPsEZHUqih45huSBw1QThU8KFVxC+mK8dqv
	 BrvnDjEDQ6zRMijrMONgRauoL/8qZRQ7sX5ecQQOyuiPp4LuPIGNZqr7LhyWGCcuKRXx1
	 RspXTraMaG6h1vXSq5z/MdNgJYMe8J9pn7WqkBvuhZPrZH3H07T2GHagmu7WoQF1V1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i74wZXE9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06CAF606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i74wZXE9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3E2D1F00936;
	Wed, 16 Dec 2026 01:01:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382868;
	bh=E709p+iOJ5n7Zc6zsTxDv2WnpnAEX2mUHB+xEqpb4QA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i74wZXE9Koga0vuLy04fLOAsMa9wdK0OopKzlcSma8xRV5mR7hFYUxNOnvV9xgfha
	 eJ90oR7vlxzKjQHFNj7XIPUpaMZZVS4O8YdXwscb9tSAGp/H5jtpTueV3hNZ/wgsmV
	 N8mLfWByAhDba4xIwQ85vK0CcPwfbJJGHzmrheJBKvarBdCx1kxnki7JusXMYzMvAD
	 MGQguFbQqc5+5YL7O6ISjecyikvHd1J37lVl6rYUtyD3PfYIwugbpfx1HNF32FAJKv
	 lwCbCIwzP5hWMotarBtwQJ0g5Jal8X//GBSFyeZmiQTQI0HcuTa8IrAhmfgj/auqLF
	 FPTwVjp4M30Sw==
Message-ID: <sashiko-outbox-271751@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 17/18] platform/x86/intel/ifs: Update IFS
 documentation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ehab Ababneh" <ehab.ababneh@intel.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216004853.429364-18-ehab.ababneh@intel.com>
References: <20261216004853.429364-1-ehab.ababneh@intel.com>
 <20261216004853.429364-18-ehab.ababneh@intel.com>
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
Date: Wed, 16 Dec 2026 01:01:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] platform/x86/intel/ifs: ifs.h doc contradicts !all_lp_join and
  SAF_GEN=3D0
- [Low] platform/x86/intel/ifs: ifs.h overstates per-CPU group status
  for intel_ifs_1
--

commit 8e0506006e393710bbf3e728074853434c47ea1a
Author: Qiuxu Zhuo <qiuxu.zhuo@intel.com>

platform/x86/intel/ifs: Update IFS documentation

This commit updates the In-Field Scan documentation in ifs.h to describe
testing across a group of CPUs sharing a SCAN engine rather than a single
core, and documents the new *_list sysfs files for intel_ifs_0.

> diff --git a/drivers/platform/x86/intel/ifs/ifs.h b/drivers/platform/x86/=
intel/ifs/ifs.h
> index db1f50dd89423..9a7401532dd3b 100644
> --- a/drivers/platform/x86/intel/ifs/ifs.h
> +++ b/drivers/platform/x86/intel/ifs/ifs.h

[ ... ]

> @@ -81,30 +81,59 @@
>   * The IFS driver provides sysfs interfaces via /sys/devices/virtual/mis=
c/intel_ifs_<n>/
>   * to control execution:
>   *
> - * Test a specific core::
> + * Test a specific group::
>   *
>   *   # echo <CPU#> > /sys/devices/virtual/misc/intel_ifs_<n>/run_test
>   *
> - * when HT is enabled any of the sibling CPU# can be specified to test
> - * its corresponding physical core. Since the tests are per physical cor=
e,
> - * the result of testing any thread is same. All siblings must be online
> - * to run a core test. It is only necessary to test one thread.
> + * Any CPU in the same group that shares the same SCAN test engine can be
> + * specified to test its corresponding group. Offline CPUs in the group =
do
> + * not take part in the test; if the test then does not pass, the driver
> + * warns. It is only necessary to test one CPU in the group.

[Severity: Low]
Does this hold on CPUs where all_lp_join is false, such as Sierra Forest
and Clearwater Forest?

When !ifsd->all_lp_join, build_cpugroup_mask() puts only the requested CPU
into grp_cpumask and ifs_stop_cpus() calls stop_core_cpuslocked().  Testing
only one CPU in a shared SCAN engine group would leave the other cores
untested.

Also, ifs_group_complete() returns true when !ifsd->generation ||
!ifsd->all_lp_join, so do_core_test() does not warn about offline siblings
on generation 0 CPUs (Sapphire Rapids and Emerald Rapids).

>   *
> - * For e.g. to test core corresponding to CPU5
> + * For e.g. to test a group corresponding to CPU5
>   *
>   *   # echo 5 > /sys/devices/virtual/misc/intel_ifs_<n>/run_test
>   *
> - * Results of the last test is provided in /sys::
> + * The result of the last test for the whole group is provided in /sys::
>   *
>   *   $ cat /sys/devices/virtual/misc/intel_ifs_<n>/status
>   *   pass
>   *
> - * Status can be one of pass, fail, untested
> + * Status can be one of pass, fail, untested. It is pass only if all CPU=
s in
> + * the group passed. Otherwise it is fail if any CPU failed, or untested=
 if
> + * any CPU was not fully tested. The per-CPU files below show which CPU =
did
> + * not pass.
>   *
> - * Additional details of the last test is provided by the details file::
> + * Additional details of the last test are provided in /sys. If the group
> + * did not pass, they are for the first CPU with the reported status::
>   *
>   *   $ cat /sys/devices/virtual/misc/intel_ifs_<n>/details
> - *   0x8081
> + *   0x7f0080

[Severity: Low]
Does this description of per-CPU group aggregation and per-CPU files apply
to intel_ifs_1 (Array BIST) as well, or only to intel_ifs_0?

plat_ifs_array_attrs[] exposes only details, status, and run_test with none
of the *_list files, and neither ifs_array_test_core() nor
ifs_array_test_gen1() tracks or aggregates per-CPU results across a group.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216004853.4293=
64-1-ehab.ababneh@intel.com?part=3D17
