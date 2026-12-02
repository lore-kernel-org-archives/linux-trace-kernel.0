Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796217346;
	b=3ac5PE0IxtysXNFV0+vEeqI3223737A/2ifMpDnuj/xIYMDlJbE931N1JQxl70d/pYQD
	 Wrx70MWM+ec7ZZj9NFynTl5hsACG8qrc91Z6PF66HTTMtuQZSbUnV1AVz2lF6Lr9UUfnc
	 ldvSFU6WnacxQottzUrOD9o7pyHKfEeqNxaNXrViOtGoyfatzdC64CamUx8J+nHw2/Ii6
	 dqZHTp7+dbqVPoS8RYLjybuwPOS/4ILZzBrjRKFOuKMzyGx01s/IgU4szUG5ljfnzfIvJ
	 gJoEEotkW88Xl9ouAaOSO0u/n6ZCJeqteGkIlgXv0Kt8k7PexToFIThSEdY1OFyo/0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217346;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vXaSDRE3D1oUuALzf4bgIitxuN/Bigl6WDOo494VIsE=;
	b=ub5Szx9j7sljnaUXlDEAgijRN+B1VSObNEaWWr/kTn57UXC++Q08PdeciwlLpQQ0r1lm
	 nT4Az+wEQ5NfqoEcyrnbyTw3lIIwioLN01j9jMM+evkDOthX+lsTl1nJr2u3MxdQfQSL1
	 Ij7jH/fiNPYlK2Qc0kFQ9fPOPOcGTbdBL6TWRietg+Qotq0cAd2plxsXbXi29Uh8K/Vxu
	 YNw2H358qmLnmZhykDLd37/WfkcYq9iVtYBWd7AKOJSi8AhKwZF4l2L8TEMdpZGLNgmOm
	 ZDZlZAcgMtVJwPPIfv3dsOMXE6S/OSQmwGUMy9tL8+FQUvLx1zH714iYq8DwCUrRq7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YYAu3/lZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E6F606A31A;
	Wed,  2 Dec 2026 13:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYAu3/lZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796217346;
	b=qrgM7KwOF8CVMHoj0ERWr+9w+1PEG9az3XSCQrqkTtORIIA/6nrbiRn1WewRtsERVsQ5
	 7jhLRoVGj+7gXdbRUXrjcKSRXb2P8IWL5WInTddj/fQlXnCHsxqkOXbNppaEcj26Saz2j
	 BCSpBZH1I2qe3pnwH1hpH0VdGKZpDIM8FJ/0V2k/IIaQ1I2isTMV4Y2/U4+7eRLOUrgTb
	 5DK9bZ+3NruxkMaPRkI3a5GW7ZAKOow/5dq0+BlJVpBR4RW95YvKFybE9T9R8qDSeYqFd
	 UXOhKwIX2YbczXo2IJ2mIUFGWPcXyOaVbeFQAeUi1ZRui41K94XDfkBqsdoj5ZKKGrA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796217346;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vXaSDRE3D1oUuALzf4bgIitxuN/Bigl6WDOo494VIsE=;
	b=uXJUJ5uZsWvUVl7nr/QzmVjqObHtXzNglEfEwaXpYxJdJWu3fB1JCd+gq4EY1ngBOoFz
	 xRh5UB0oAblLisSIEsXcox1hjGsokJaJB5EbCaPN4GT79CjRc6FWuNqaeiShacLUO2B6N
	 9fgSBvkbsZiE5FiCKbq+UM3E3Asj67n5j+5oAq3y08prV3x2Y0XGHRoyBb5lcPyFBOh39
	 vVA6YiTMi2WPfsp6KbBLBOrQaj6OhN9atmpB500QvReCSFvNbBxYVPSYvR1zWZlrRHC+A
	 bDyPGJociGhEbd8VLm9KxB/1JDllVZquQVSJCo5PLalPxnVEBY/TJkikgAXoVg1xlNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1CFD61F000C1;
	Wed,  2 Dec 2026 13:15:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796217346;
	bh=vXaSDRE3D1oUuALzf4bgIitxuN/Bigl6WDOo494VIsE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=YYAu3/lZQUvgLbNKStesPhdArpEjOgsRp5//UH2QmOL1tTqEtyz9M5u5eYpdLDpI9
	 nYTru4+TD/vaM99/p9YKn7NhNi5IpPWeo8983afjzsYCkw43x6g3xbz4PV9nRk1OCx
	 7Tmx2zF+sFia6/Cv9PgzOWGL6hfDdwnXtfRNW7pJUlkEdtysDRCP3ympDPuzmuY5Xv
	 UdN3q9AQO4yW59yAM9gRchalMcFUfyybaYtX32ALeguWQ3WA9p0tAfh9g9dRGnNsqf
	 yiYGvviI3/SKoucr/4PoHbCBD3RUEiC4rn8uutIQ0gtVLjB3PzQuykJ0mSTsrhp9Qg
	 nAtsnqWfAq3Uw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8E1364F400;
	Wed,  2 Dec 2026 13:15:45 +0000 (UTC)
From: Mike Bazov via B4 Relay <devnull+mike.bazov.gmail.com@kernel.org>
Subject: [PATCH bpf-next 0/4] bpf: Per-task recursion follow-ups for
 struct_ops and PREEMPT_RT
Date: Wed, 02 Dec 2026 15:15:12 +0200
Message-Id: <20261202-followup-rt-stops-v1-0-22562be9ddb0@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAOAZEGsC/z2MSwrDMAxErxK0rsB2P4tepXThj5wYgm0kNw2E3
 L1OF9kMvBnmbSDEiQSewwZMS5JUcgd9GcBPNo+EKXQGo8xD98BY5rl8PxW5obRSBZUJ3txvSrt
 rgP6rTDGtf+cLXI2YaW3w7ouzQujYZj8dzlN19LDvP33Gd5WNAAAA
To: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 JP Kobryn <jp.kobryn@linux.dev>, linux-trace-kernel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Mike Bazov <mike.bazov@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796217344; l=2508;
 i=mike.bazov@gmail.com; s=gmail-20261116; h=from:subject:message-id;
 bh=LYxjXKso8vz5vL4N3stbN0Xb7QeLkysGdklOIHIpvv0=;
 b=oLJELre06w+oLqZu4D8j2FtJpAHMt1oHW2jOTRb5XSNCaCyz2RvFrw/tseGUfrFnTLtm+yuJL
 6M0+dR+VKG/CIKmJqawtrg70NYwBoFFDjiZ5bENlXQ9BjE0YodTVq10
X-Developer-Key: i=mike.bazov@gmail.com; a=ed25519;
 pk=Rr9fagn0pNA+bs8tgc6DXZpRAhl/maU6BeqkttIR7DA=
X-Endpoint-Received: by B4 Relay for mike.bazov@gmail.com/gmail-20261116
 with auth_id=1544
X-Original-From: Mike Bazov <mike.bazov@gmail.com>
Reply-To: mike.bazov@gmail.com

Two follow-ups to "bpf: Check recursion per task for preemptible
programs", per Alexei's review [1].

Patch 1 fixes an existing hole: a struct_ops program with a private
stack can be the target of a tail call, which enters it past the
trampoline and its recursion check. The caller is a struct_ops program
of the same op without a private stack, so it has no recursion check,
and two tasks on one CPU can run the target on the same private stack.
Such a program is now refused as a prog array element.

Patch 2 keeps marked programs preemptible on PREEMPT_RT: instead of
disabling preemption, a per-CPU counter refuses another run of the
program on the CPU, and the refused run is counted as a recursion
miss.

  1. bpf: Refuse struct_ops programs with a private stack in prog arrays
  2. bpf: Keep a per-CPU counter for marked programs on PREEMPT_RT
  3. selftests/bpf: Test private-stack struct_ops progs in prog arrays
  4. selftests/bpf: Expect marked programs to drop B on PREEMPT_RT

Testing, x86-64, with and without PREEMPT_RT:

With the series, private_stack_tail_call and the trampoline_preempt
subtests pass on both; timer_cb skips on PREEMPT_RT, as before. Without
patch 1, private_stack_tail_call fails: the program with a private
stack goes into the prog array. On PREEMPT_RT without patch 2, the nine
subtests of marked programs fail: B runs after A instead of being
dropped. Without PREEMPT_RT, test_progs shows no new failures.

[1] https://lore.kernel.org/bpf/DN9PF7JVRP7H.262PMB9O02SBG@gmail.com/

---
Mike Bazov (4):
      bpf: Refuse struct_ops programs with a private stack in prog arrays
      bpf: Keep a per-CPU counter for marked programs on PREEMPT_RT
      selftests/bpf: Test private-stack struct_ops progs in prog arrays
      selftests/bpf: Expect marked programs to drop B on PREEMPT_RT

 include/linux/bpf.h                                | 33 +++++++++++----
 include/linux/filter.h                             |  7 ----
 kernel/bpf/arraymap.c                              |  1 +
 .../bpf/prog_tests/struct_ops_private_stack.c      | 34 +++++++++++++++
 .../selftests/bpf/prog_tests/trampoline_preempt.c  | 35 +++++++++++++---
 .../bpf/progs/struct_ops_private_stack_tail_call.c | 49 ++++++++++++++++++++++
 6 files changed, 138 insertions(+), 21 deletions(-)
---
base-commit: 23eac23279b6c114ad70a176b6dd546e88a981f8
change-id: 20261202-followup-rt-stops-02dc25401b3d

Best regards,
-- 
Mike Bazov <mike.bazov@gmail.com>


