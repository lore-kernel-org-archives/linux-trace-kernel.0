Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797136554;
	b=1guNnVYcg26iGGn2qksqO84rmokRaDkXL98g1gQ+IyA77Fr2WgyfSLZpm1UHg5+yL9SW
	 jpmuCdTMcnwFjigmt1dbKBO6AWbv+Tw8Fi6Tl2ZwP8TrGpUAmOKWSA4Kdh+UpQKxQPr9i
	 sudvnLpjjwLZPl3UErKvFLnWgBYj5y1sKRTAPPQFZF4pcnw53ddEBX79IBsbBvSmCVXdE
	 cVQDX6Kn8h3hH6y2EWwQLFlxsszHBGX69DHkxyqq5g8E66M6O2js9BY2z2JvmZqFak/Og
	 PimlP/Vmb4at3ZkbHejdyBaZmS73z1l2iGhU5h39EH4MPCyVFpZzsFE8V7DoqAJFReA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136554;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=LbFS/X/cIrxVESOWZSeykU7oyPdgMqc4ubExA8/a9xs=;
	b=12Sq9k8dQNziYVnoLuFendVmN+4xU695Xmh5YxdSx63uFj9/wT7eizCai0NdVfmaWuFe
	 yuE+cuf3TCJ3zVdGpBvDMhEVeYmG6ULxEbttareoxMLMFlMZ/yS3E8jUdKZ6cZR2UeWXs
	 CzmEMBCjoR1dqJPgI5zfyK0rRnf5qy20crqm9qmIGLxD/K60mMJrITAORZMlnZyErs00O
	 aAhUGBi9hRQNg8ScU+xH/ZcgaarFpVvBepIhVp8rqxPelw/E7kNsjcGliSOO8+T7MYEXf
	 v3cHuaS4+LVJPwByvGDDXKS5aJc84rm4Xu5HqoIWzSnz0dI8Kcc+ypQn1zf//ELZpsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRCzcm9K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1340B606A31D;
	Sun, 13 Dec 2026 04:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRCzcm9K
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797136553;
	b=RqLbpufy7H4uUHfo7CLNv3YPrBD/FhCHUie1nkfk2GZJ01hBGgfHwi0JBjVUb3ggnI5l
	 W4hS49f87jzFq0H2agDChc1zil9yGxVAhdkXDbFRsQ5uJ9puOgsIzzSOISU6P0Id3lSRO
	 vP/Yh0xPVkP7E+bMiTzdSr+kLHSM2GPQpz0cmqSf16w7VzQIPiklqk1V7np4KdDGdY5Jr
	 vtkIP+a5hocYJrAqtq1feAuAPHIPQ15NczCAmY5v0wDJFEVlGo7k8WIxvfTdswZFRQ+kl
	 MxOhlD1zun/PWj+QH06b0W1PBn5wMbW6P3Yg4GXaDVrmt7z2pH2wxGXTUq/1F+YeKeQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797136553;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=LbFS/X/cIrxVESOWZSeykU7oyPdgMqc4ubExA8/a9xs=;
	b=0RJ3NLiyPZfBhyeQ4ux4RYpI4x8/DtcZ/gPJS8TFXIRelTvDBh0aanXc7hAfx3Rv32H8
	 ntrqY1sqCzG5SVoR5qz4NiwJjS7rxF5J0sVCHqLDRCiWiz5IctxFkKtCqndLwlMJEDJf0
	 fgNOUUm8slbU9LrMOW6VIRPa4v3qi4G8XZRPct2y92qad7XzpJpjhbjYXdEiAbi/ixv8c
	 OYffWsLCGOC0S0YL2vdeamVXhOqmKmaSLNxaNUrjbOg97OZhlnUVVYvghpzJ3G10TAPgY
	 fofSAuUPkPgw3u/IcxOm1gq5O68vGHSP14ycWutlHhKoUq9kGIvpak0tNApi2Dlw3Qg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EF0471F00936;
	Sun, 13 Dec 2026 04:35:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797136553;
	bh=LbFS/X/cIrxVESOWZSeykU7oyPdgMqc4ubExA8/a9xs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=IRCzcm9KWZ8DZQAGJ2ZFrSlbHi/7kohopIg/zv2w/FUEHWHbaSECarnKpYHO56aQx
	 D9lzvadqqzNaoV2CFGQXZpdrfhxyMl3bBtfeEEoGlQsT8DZ5JAl4LRVMRGeWMPivvU
	 uJkFF2N6EdVV7kyPrtFkjhc40px083XUNdfL10vZ5+60IVImqh5yBG9I8Xwi8FaBzu
	 UHZ6O6ME1x3G8SwM8VGWfBzwhMOrDY9FDShOLbLnKfeB3RLlza6We59D5SMVEj00vQ
	 erst4ZqGOLkDnd8q1+TKtkw7D5EdqTUy5L3DyBOjgik67n2x5+4SeUayOUmyQz0QsQ
	 p6bV1SdhP6Ypg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4F3CD531F7;
	Sun, 13 Dec 2026 04:35:52 +0000 (UTC)
From: Lawrence Lin via B4 Relay <devnull+deduce.gmail.com@kernel.org>
Subject: [PATCH RFC 0/2] ftrace: Drop weak function entries of modules at
 build time
Date: Sat, 12 Dec 2026 22:35:43 -0600
Message-Id: <20261212-ftrace-mod-weak-buildtime-v1-0-65531f7459df@gmail.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMywrCMBQFf6XctReaUCq6FfwAt+IijxO9ah8ka
 RVK/92oyxmYWSghChLtq4UiZkky9AXUpiJ3M/0VLL4w6Vq3SivNIUfjwN3g+QXzYDvJ02fpwFv
 rQ1sbONXsqPRjRJD3732m0/FAl79Mk73D5e+V1vUD3CUU54IAAAA=
X-Change-ID: 20261212-ftrace-mod-weak-buildtime-7bdf60aec149
To: Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Petr Pavlu <petr.pavlu@suse.com>, Nathan Chancellor <nathan@kernel.org>, 
 Nicolas Schier <nsc@kernel.org>
Cc: Luis Chamberlain <mcgrof@kernel.org>, 
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
 Aaron Tomlin <atomlin@atomlin.com>, Stanislaw Gruszka <stf_xl@wp.pl>, 
 David Laight <david.laight.linux@gmail.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Yaxiong Tian <tianyaxiong@kylinos.cn>, Tiezhu Yang <yangtiezhu@loongson.cn>, 
 Mitch Hen Chez <mitch9654@gmail.com>, linux-modules@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 linux-kbuild@vger.kernel.org, Lawrence Lin <deduce@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797136551; l=4002;
 i=deduce@gmail.com; s=default; h=from:subject:message-id;
 bh=kmw1hP6+lrqjmLp16Zd56pjrO0A5m92pRctXImuoh1k=;
 b=95sD/8SfO5Y5QVtIz/dxvtvJRIminXsWJO/96o/UlKfLoBSYYpQI9Tak09lxTpQRejbATcrQN
 H8A9JSBhP2jBMH6vkcrtWCo6i0ZD9petppOnmyyxLzRjvdM6X05mAAA
X-Developer-Key: i=deduce@gmail.com; a=ed25519;
 pk=Ws6hmG/zoco3lMoykbeaYjo9S7a6sDddQY8EALjp9cM=
X-Endpoint-Received: by B4 Relay for deduce@gmail.com/default with
 auth_id=1106
X-Original-From: Lawrence Lin <deduce@gmail.com>
Reply-To: deduce@gmail.com

This is the build-time prototype from the discussion of v3 of "ftrace:
Drop weak function locations of modules when loading them" [1], which
Steve asked to see [2]. It is not meant for merging as it is.

Patch 1 adds a host tool that is run on each module after it is linked.
It drops the __mcount_loc entries that are in no function symbol, which
are those of weak functions that were overridden inside the module, as
commit ef378c3b8233 ("scripts/sorttable: Zero out weak functions in
mcount_loc table") does for vmlinux. Patch 2 then skips the check in
ftrace_module_enable() that exists to find them.

Measured on x86_64, on top of ftrace/for-next at 976c208caaf2, in a
virtme-ng guest on a Ryzen 7 8745HS, one .config for all kernels, median
of 10 loads.

Time in ftrace_module_enable():

            for-next    patch 1     patch 1+2
  amdgpu    11.07 ms    10.73 ms    0.06 ms
  xfs        4.58 ms     4.52 ms    0.02 ms
  i915       3.82 ms     3.69 ms    0.02 ms
  kvm        1.44 ms     1.44 ms    0.01 ms

Time in ftrace_module_init() and ftrace_module_enable() together:

  amdgpu    16.93 ms    16.44 ms    5.78 ms

Time for insmod to return:

  amdgpu    150.4 ms    148.9 ms    137.4 ms

Of the 49899 __mcount_loc entries in the 52 modules of that build, 18 are
dropped, all in kvm.ko. available_filter_functions has 88628 lines with
for-next and 88610 with either patch applied: the 18
__ftrace_invalid_address___ lines of kvm are gone and the other lines are
the same. A module built with M= that has an overridden weak function
loses its one such line too. The ftrace selftests give the same result
for every test with for-next and with both patches (89 pass, 8
unresolved, 82 unsupported in this config, none fail).

What is not solved:

- Patch 2 breaks modules whose local symbols were removed, as with
  INSTALL_MOD_STRIP=--strip-unneeded. kvm.ko stripped that way has no
  symbol for 629 of its functions. for-next and patch 1 disable those
  records. With patch 2 they are no longer disabled, and reading
  available_filter_functions hits the WARN_ON_ONCE() in t_show(). The
  build step cannot help here, as the symbols are removed after it. If
  ftrace_module_enable() has to keep a check for records without a
  symbol, it is back to what it costs in for-next, and patch 1 only
  removes the placeholder lines.

- As in vmlinux, the call to __fentry__ in a dropped weak function is
  no longer turned into a nop, as there is no record for it. Nothing can
  reach that code [3].

- x86_64 only. The tool reads ELF64 files of the byte order of the host
  with RELA relocations, and does not handle entries that are in front
  of the function, as on arm64 and riscv. Petr suggested to do this in
  scripts/sorttable.c, next to the code for vmlinux [4]; this is a
  separate tool only because that was the quickest way to try it.

- Not tested: the livepatch selftests, other architectures, clang.

The patches were written with an AI assistant.

[1] https://lore.kernel.org/all/20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com/
[2] https://lore.kernel.org/all/20261212210601.6f28eb62@robin/
[3] https://lore.kernel.org/all/20261211213410.3283730-1-deduce@gmail.com/
[4] https://lore.kernel.org/all/48dcc9e2-74a7-46a8-8701-6233d251c0ea@suse.com/

---
Lawrence Lin (2):
      ftrace: Drop weak function entries of modules at build time
      ftrace: Skip the weak function check when enabling a module

 kernel/trace/Kconfig      |   9 +++
 kernel/trace/ftrace.c     |   6 +-
 scripts/.gitignore        |   1 +
 scripts/Makefile          |   1 +
 scripts/Makefile.modfinal |   7 +-
 scripts/mod-weak-mcount.c | 196 ++++++++++++++++++++++++++++++++++++++++++++++
 6 files changed, 217 insertions(+), 3 deletions(-)
---
base-commit: 976c208caaf22187bb19c0efbccc73da86961584
change-id: 20261212-ftrace-mod-weak-buildtime-7bdf60aec149

Best regards,
--  
Lawrence Lin <deduce@gmail.com>


