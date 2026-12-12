Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797116546;
	b=czS0gcFehRNCBkvLa1GmT9Z3P8Cd4A879b2wmQntbiP+tM2Zia99dFLnU7p66VwvGqcj
	 CqgZUQjfj4tE6ejXy7EH8QuncFX6j2k+K1V/vyugv/gES0uB47D9E3QVYokcLmPLPLElM
	 H+J086dg90zAvdBTKgy4Ms+kgKb/Xz9ClOi+7KWup79ZbkMbl6K1QOpHE64474vKnAf7i
	 T8tLtarauUQqI/T4bjp7+HX6BjvOjznPB5Vd52V0y6WNEN6rTlUty3BzmCWcthB3enAEl
	 GBvl7CSA5qPzzPNKc9lp++yXafGi0h+FmqEvCCcmfirCMuHEW5ehXQHvkyHX9L4L4kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116546;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Cpfc+lmMdjPmoDS7Uh/fpdagigzZzZaQdYD6PzVuC2c=;
	b=L/0PUjLd7Yuk044ZxR2uvLLKHYnY07Jn9iWIrVy4gPrG7Us0k5QuHJ66ivxKxJ78pxCx
	 vC1lY1GGApvQ7sBU4H1Z3+WheyOsZgXwEDuh31+r1m9npv6J2QGo0QWxeLof9GwTLUHtb
	 oS26zuPobAQO+/q+MelcL6eglSU66ckEGsKm8Sqcoj9a9naSP5oqqo5jqi7yTlf6oS8xK
	 l6Nr1Ixb8VwoTOOfpXdzUJ1WPLC7nJAdTkW7gtHVdmrrMf5BviSFrfqW2X1TzQ87spwce
	 oXZuEUJiZdIBuTChUfwmFzXBAAMzsQeg94mESWOfMCtP6hNNBAwJoTjVF8pkH23gJZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0csJWOB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEC0606A327;
	Sat, 12 Dec 2026 23:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0csJWOB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797116546;
	b=fX74JKm6d9dkaBtpLQQ8u7Qv3WXdWn6MY6VX1VF7BgxVuh9kv8KnKBxnPdwNnb3h1pIg
	 YT8XX697MYXVXu43yXoV1oI+tFwe9g+InVNodvPnRBQRsp/x0Fz5O1krzXQjKhbRX/RUO
	 5nyxQnppaCtydQLDSQbUSX6xZJkaalEuqJX1YVY2XwFA3W91qXr3V7J2uvqfmEK+5EkFs
	 VgZerAN1EanZdRGbex9ol8uDpt63W3Ad34f3fAIre47D+hxS5wJ+ch7ZDvOn2M6n00VKF
	 SrppSShLmJihJsOZNaFI6iLLN65XsG3CWhXaEXVMIHZtuNRsBX4MU2H7eEWU6YHU6BA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797116546;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Cpfc+lmMdjPmoDS7Uh/fpdagigzZzZaQdYD6PzVuC2c=;
	b=sSdjP5INq5AJY+9t11IFiYwv3agbSaLjG27I9RWFwPbMcEqL0TJo2jWBoMNWVV8UUNAu
	 vGVgXQpGi2l8N082z+JPaJA44MVK0ZkoIvSBHVP5SfVpaAYFy96ssjjxbukyof8UqnONk
	 W3+IZBekoRFSwWF78dBvtaFVHIFkMawGdwkgM1vUaPeg9jnXTdYILZeDOjeSV+JXTSlU7
	 JjZXYB/ZEsMKunjZfZLPPFlhnFcSbgDTfJ0nH3T5Pit/84mkvew8KBruQ35TmUXdNTmYg
	 xL4VxHB248fjYtrhls+/+5c9ierySvdGKmsvG1V3r4CBPviEATaou0HnNdefJi8CEAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E09CB1F00936;
	Sat, 12 Dec 2026 23:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797116546;
	bh=Cpfc+lmMdjPmoDS7Uh/fpdagigzZzZaQdYD6PzVuC2c=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=U0csJWOBRkHCgLf0cn6KHqmSJH4wb2JAuZmC3qoV6Dtevp9t0O7q1yiKypyhZsFN6
	 Hn268KgVx+16cMHXMasHA2KMZq7IAs4tBk/cr1exTDXE2xksE4ebGvpkDtIABAqN2i
	 8clROa8d879g1CPAT4pxHEufMGmp+9yDqGQRY72tPycqpETFLhiYGA/t/buR9R6OzC
	 ePPbysSEOCr4leOTtn8ep88CzT6+awfFo8fWngQs80M1MFecuVSitlHynaH0PfFgaG
	 z50lxrWnKV1LroqW3TmPwE6r5CJxU9Vw0xudNgLHYgqSO71khIBGagCaVDD8M/TlA0
	 6Glz58LBMsmIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3CBA15310E;
	Sat, 12 Dec 2026 23:02:25 +0000 (UTC)
From: Zhengyi Zhang via B4 Relay <devnull+zhang.zhengyi.b1.s.mail.nagoya-u.ac.jp@kernel.org>
Subject: [PATCH 0/2] uprobes/x86: Emulate ENDBR as NOP
Date: Sun, 13 Dec 2026 08:02:18 +0900
Message-Id: <20261213-uprobe-endbr-v1-0-fc7927b91c41@s.mail.nagoya-u.ac.jp>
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
X-B4-Tracking: v=1; b=H4sIAHrSHWsC/x3MQQqAIBBA0avIrBNyLKGuEi0yx5qNxUgRSHdPW
 r7F/wUyCVOGURUQujnzkSpMo2Ddl7SR5lAN2KIzaKy+Tjk8aUrBi3ZoMWJHbT84qMkpFPn5d9P
 8vh+SeUaxXgAAAA==
X-Change-ID: 20261213-uprobe-endbr-6232f24e0596
To: Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
 Peter Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Zhengyi Zhang <zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797116544; l=2763;
 i=zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp; s=20261213;
 h=from:subject:message-id;
 bh=N4gczWNk5Q+nqHrUNR++UoCWPvYf1y8Ex6PZZtmV3yA=;
 b=k0EbxrntsYAR7yAo9SdBD3v936UUOoLlaSHpMb73qztuUFwt9HHc6etiRnFlY1OLODKfnXt6C
 Vbh7zRwlTMSD27sUOLGoYYKv29nKd+KKYsVZSWb9vFQJYQtk9OEu3e5
X-Developer-Key: i=zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp; a=ed25519;
 pk=aKfDhjcFRLCdA0l1j8nexj59aNDwIexoZawys+SGsOM=
X-Endpoint-Received: by B4 Relay for
 zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp/20261213 with auth_id=1858
X-Original-From: Zhengyi Zhang <zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp>
Reply-To: zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp

On distributions that build user space with -fcf-protection (Fedora,
Ubuntu), almost every function starts with ENDBR64, so a uprobe on a
function entry single-steps ENDBR64 out of line on every hit. Commit
e7ed9d9bd037 ("uprobes/x86: Emulate push insns for uprobe on x86")
emulated push because it was the typical first instruction of a
function; with ENDBR64 in front, that emulation no longer applies at
function entries. The uprobe trigger benchmarks do not show the cost,
because their targets are built with __nocf_check since commit
af8d27bf15c8 ("selftests/bpf: Mark uprobe trigger functions with
nocf_check attribute").

Patch 1 emulates ENDBR64 and ENDBR32 like a NOP. This is valid as long
as the kernel does not support indirect branch tracking for user space;
the comment in the patch says what has to change if it ever does.

Patch 2 adds uprobe-endbr and uretprobe-endbr to the trigger benchmarks.
Patch 1 does not depend on it and can be applied on its own.

In a KVM guest on an i5-1240P host, uprobe-endbr goes from 0.38 to
3.15 M/s and uretprobe-endbr from 0.34 to 2.03 M/s, the same as the
-nop targets; patch 1 has the table and a bare-metal comparison.

Other testing, in the same guest:
- The uprobe-related BPF selftests (attach_probe, uprobe,
  uprobe_autoattach, uprobe_multi_test, uprobe_syscall, uretprobe_stack,
  usdt) pass on a lockdep kernel; uretprobe_shadow_stack is skipped
  because the guest has no CET.
- A tracefs uprobe on a function starting with ENDBR32 in a 32-bit task,
  and on one starting with ENDBR64 in a 64-bit task: 2.9-4.6 and
  2.7-4.5 us per probed call before, 0.42-0.64 and 0.38-0.40 us after.
  Every hit is counted, and every call, direct or through a function
  pointer, returns the right value.
Not tested: the patched kernel on bare metal.

Of the FUNC symbols in the Ubuntu 24.04 and Fedora 42 base images, 100%
and 98.6% start with ENDBR64.

An AI assistant (Claude Opus 5.5) drafted the patches and changelogs and
ran the tests; I reviewed and revised everything.

Based on tip/perf/core (9ab83cacdf).

---
Zhengyi Zhang (2):
      uprobes/x86: Emulate ENDBR as NOP
      selftests/bpf: Add uprobe trigger benchmarks on ENDBR64

 arch/x86/kernel/uprobes.c                          | 30 +++++++++++++++++++++-
 tools/testing/selftests/bpf/bench.c                |  4 +++
 tools/testing/selftests/bpf/benchs/bench_trigger.c | 30 ++++++++++++++++++++++
 .../selftests/bpf/benchs/run_bench_uprobes.sh      |  3 ++-
 4 files changed, 65 insertions(+), 2 deletions(-)
---
base-commit: 9ab83cacdf4ce4e00c2240dd2e748166f6132b89
change-id: 20261213-uprobe-endbr-6232f24e0596

Best regards,
-- 
Zhengyi Zhang <zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp>


