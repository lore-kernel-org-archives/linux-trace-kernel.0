Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797647482;
	b=B+FI5WDyQYKI3fCH1EBT3tsyPV+aul06NSKWDKD4H3dAntzIzAVblO/IdF+a2uESmyti
	 p3Y2EgU59TCTBAWOh4Jt03JVE0E7CXOddZRksoaAJnwFUHkWMRK3DEVJQ6JI9ppTLt+Ks
	 JM5xLgTPSKg8IDk4prNHBs3+r9rf/5m4u0D6DsmMsqZp8IzfyEFhVSTmAFOVrzwRTgmmA
	 SYDgJUkhv8PA6k1oXpENVrJ4stdwszdCYdVimkXK7k06hmq5dHN5zp76RqCck/zJ5rF62
	 iQjn70M6aj37Mwm/yWC/mTowMuOFZIAjSy0bi0j6dq5ESpiq/kGvlV2UenEJdtw5EYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797647482;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=04LjIRdLprrbgpQw7xfTp3usNcGJ8bqSosv2FEz82tA=;
	b=bhVLuHJv/CdeCYmg6dPbxRl3UyRht49CCva0KNGdWh2Wtlb+4mRiQCuChqDgh+Z6Ukk+
	 wB1pQ6Nfv9NDuNJqVHO24hoFcsJHTilmnIzc/Puc1l6Y9C2SUd4VNPOS225z1p1siCR5e
	 cQxxkqEonjbAx3G7tNTQ0p2SLyEtZFhaMnDgxJFMRs0enR3vWQgIqT/T8LaWGs9ykSHoh
	 PfDE4mgCa2LpxIS5c8OuQ4oDlqLhSOeUy8xronvUW+6PVFoOJMAByleN6YIvIzYEqaVvl
	 kKSjBb2iDSTKqSTN7ncwadL3GoWyN3Mj4kVtiNA4hRmmMNUbgqXOwOct4ltaKR8/mqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuEJckPp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99465606A32D;
	Sat, 19 Dec 2026 02:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuEJckPp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797647482;
	b=p3Twhq5X/9r92T8tK2o5amB3KGrHQ/k+T+tRnMxWgB0lh/ApEWmEEcgdWS+07G+TzLdp
	 H2fU6ApxPwoXFg6KzsJkZIhZ0TJG4QMGOCBSWzW/De0Hm/ZXNx4GXK/Xyc59jNg2v3+NX
	 Q1SAP2vHVBKyOBeK3OFhqNt6dRUKe2AOUOzI2zbctkbGxdwt/M0PrwkrRnKG9FNJKbBnm
	 zSbdsAeZoJRaKX6ZVd9Q7YIG65AkSuLJ3bCSBFXk7jnfsHJrgflO7fIIKvlQJ2YHHD1FS
	 7ZMr5aZKj3Q+OuW+2orK19vw58wcSFhwAGD4RW4TWNNsz6VoRKj+U0Z8xNLdl8bo/gA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797647482;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=04LjIRdLprrbgpQw7xfTp3usNcGJ8bqSosv2FEz82tA=;
	b=fcZMHWwfUYr3lUpArcBwwDVI2cl2UKGFVbxZ0d7nc4JfvefrBNHH5Fqs726ect51F3tk
	 f7fUBTuPVGgngyNNj98Z9d63XfLVJnflpwpFsDJg9zIydNC4U1PutRuaQ5l3ue8BEdH6y
	 UTa8dO6/JNP0cJJ2jsw3UFi2F6km0grAFQ8LpecjqPLKVcR6QetqunHENnxr2zW1cDYy9
	 34T3ZS3TgW9R8hSEfmNEQ4+wc4vcYOX1Bnf9C4b1dwang5Dn1sgCsGzbE3itHJ/6QBKIc
	 d/sMqMLwQEQXKcOh4Qc2q44ZGqPODmlciCW5iAgvbEeidM5WWIE2c9xfeIRgPgaVLdA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AFD5A1F000D9;
	Sat, 19 Dec 2026 02:31:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797647482;
	bh=04LjIRdLprrbgpQw7xfTp3usNcGJ8bqSosv2FEz82tA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=UuEJckPpvv+AQ9dQ2SLGpvKJlitrr8VrI+js2tNaLO4w9brf8vvj7XYuHT+tExMi1
	 PAMyHh647jta2dE/OOvBYD4HPnNH0VLJC5kHcpeZZH4dNhZSX/vvu8RcqiqEAugMUl
	 2EE1cCymvYxkSlm4JtprHhon1udQXduAeOC/Vc5/RxySgxXBtBu/xal69wsXC4QkS3
	 JQC8aSRfNN/LoOll2Us3NvGm9IBTIyRuKo53bqrDyP2tyar8SQjt1kA5rYte5H3LTG
	 6kjbbvVWWCJF8xDF+JZKt2IVKlUX32PFI/WSch1Y4z/XAj4LKidg8asGuf7ylWiSuT
	 UfRZSeR5wnlQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 321DC55688;
	Sat, 19 Dec 2026 02:31:21 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Subject: [PATCH 0/2] tracing/user_events: Fix status UAF and payload
 validator bounds
Date: Sat, 19 Dec 2026 10:31:12 +0800
Message-Id: <20261219-fix-user-events-p0-v1-0-a79b9532b6e4@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQ6CQAwFf4X0bBO2B5blV4wHxIeUw0q2QEwI/
 27V4yQzc5ChKIy66qCCXU1f2SFcKhqmPj/B+nAmqaUJEhKP+ubNI8aOvBovNUtMGFMbYy8Nebg
 UuPWbXm9/tu0+Y1i/JzrPDw3Zfa12AAAA
X-Change-ID: 20261219-fix-user-events-p0-279ef9877a26
To: Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Beau Belgrave <beaub@linux.microsoft.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797647480; l=2712;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=LyeB0vbbJuPuVlo/ct7/Mdd5AGjrAhcqNfbtcvDWJzs=;
 b=a7sziBMxtDUSumHEAqPMMvH3Q8hyYY/XBnP/3GZABGWxE4+yjeB7L1N4Ujt7H8FF+2UpIqPuN
 uElRyIQ7YRDDiBgNzC3eANEiaO1nrUWuc4P0WyED+QOxSVIpKcwRtUD
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com

This series fixes two bugs in kernel/trace/trace_events_user.c:

1. Hold event_mutex instead of group->reg_mutex in user_seq_show() to
   prevent a slab-use-after-free and hash-list corruption when reading
   user_events_status concurrently with delayed_destroy_user_event() or
   user_event_free().

2. Reject non-empty non-relative __data_loc fields with offsets below
   sizeof(struct trace_entry), and require size > 0 before dereferencing
   *(char *)(pos - 1) under VALIDATOR_ENSURE_NULL in
   user_event_validate(), fixing a 1-byte underflow read before the
   event buffer and size-0 null-termination validation bypasses.

These issues were identified and the patches drafted with an AI coding
assistant.

Verification (ARM64 QEMU TCG, -M virt -cpu cortex-a57 -smp 4 -m 2G,
gcc 12.2.0, KASAN_GENERIC + SLUB_DEBUG + PROVE_LOCKING + LOCKDEP):
- Compile: W=1 kernel/trace/trace_events_user.o passed with 0 warnings.
- Before fixes (bc0a931e0dbc / trace-v7.4-rc7):
  - Concurrent status reads vs non-persistent event teardown triggered
    BUG: KASAN: slab-use-after-free in user_seq_show+0x204/0x23c
    (allocated in user_event_parse_cmd(), freed in destroy_user_event()
    via delayed_destroy_user_event()).
  - Payload validator reproducer failed 5-6/13 cases across runs:
    ftrace and perf accepted size-0 dynamic char[] payloads and
    offset = sizeof(struct trace_entry) - 1, size = 1; perf with
    loc=(0,0) read the byte preceding perf_trace_buf[rctx] (returning
    Success on one run and -EFAULT on another).
- After fixes (with CONFIG_ADVISE_SYSCALLS=y):
  - Payload validator reproducer: 13/13 passed (empty binary __data_loc
    u32[] with loc=(0,0) remains accepted).
  - Status-read stress test (20s, 369,888 status reads, 13,184
    non-persistent register/unregister/close cycles): 0 KASAN reports,
    0 lockdep warnings.
  - tools/testing/selftests/user_events: ftrace_test 6/6, dyn_test 4/4,
    perf_test 2/2, abi_test 6/6.
- Not tested: x86_64 or full defconfig builds; concurrent
  user_event_free() deletion via dynamic_events was not directly hit by
  the stress test (dyn_del=0 in the reproducer script), though it shares
  the same destroy_user_event() / event_mutex locking path.

---
Pavee Zheng (2):
      tracing/user_events: Hold event_mutex in user_seq_show()
      tracing/user_events: Fix underflow and bounds checks in user_event_validate()

 kernel/trace/trace_events_user.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)
---
base-commit: bc0a931e0dbc577a668a14e7fa02e261e81bb42a
change-id: 20261219-fix-user-events-p0-279ef9877a26

Best regards,
--  
Pavee Zheng <pavee.zheng@gmail.com>


