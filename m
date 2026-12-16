Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392512;
	b=5YqPtbgUHIOlQgrA3X4hQ3ACLA9GbbhWxKSMB332vWJzOB94B+o9tOMN1yWyxywYER3t
	 5UVt7aY8yc2HOuEyJU8ftBByQaIMQu261DRkqUDHPK2RhSgd7DzMR70SbMZ/rGwqq0LpE
	 YhkaIlSNhTMxnkoD3tkPhzdqetFXGl7FN7cSBR3p1t8wwKkJ1ZeMB7Awhorfwn2BZFdam
	 OQcWleqBUChGfN/f2qwvcaKZMtaQn43jTmUp68Bb4VU9YN7uImKeTmEGT5rXSFyimd7e4
	 WAQ82WVuYuVWU8jRpaIL2P8j80Oc/bE/C2OEYINPrhR+e59lPd/SPgoKrAi7LsWI+vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392512;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bC5gwpwNvQg9ViWqDkvRY1XDroADrhRgw7nrB/pJFCk=;
	b=IikZx0a0WgVk95cpqwzUtjO3R6gGvECiYjOr6fX9TzeljJIoT4gM0WNVxjDDXl455fLn
	 GQ1FijyPbl0TWQOtY7o+hwrc/dhT0DKdru1s67jWTJfUYjXbmY6c516DDgALNr9z3N3Ck
	 2ue9kkhu0dvfJHmu+ztYVRuY2awD9do1yEl7SF01m8gn2Zf39wTgiBBVbbvxqXs7LX+uA
	 4FqxP72qotW7BdjDd43dxJicNXfMyjZz/Js+os5QGecgMb+DcHk+NjR62+0z+6LGslKEX
	 +49+fbpdHTQnNPGOGT6KlgT4Wmw5s6/x6wbH+eW3o2YCa2Ggb/MkxdrccSDoDlzHdvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eMZmR4Lw;
	arc=none smtp.remote-ip=91.218.175.133
Received: from mta0.migadu.com (out-133.mta0.migadu.com [91.218.175.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5321606A321
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5321606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eMZmR4Lw
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aeADke9e9CTZJ2a8SuvdeLU1DoL/gntgutilW27SQFc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797392510; v=1; x=1797997310;
 b=eMZmR4LwsjP3qvZEw3P8wz+TZT9W78+AgkPewZbp69MC75slb/r/6E9EJ2hJ2AINGSTX2kWY
 Nv2pH9M9/hKIJ6Z3My+GHF0kZ4PrUAAVb/nRZtv4MfLPeJggcC+C6NDAnVw/vF7K+nj06s/jyD6
 Dsc0p01nvDoVQls96QB3FeJQ=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5268f1babe4e1515;
	Wed, 16 Dec 2026 03:41:49 +0000
X-Mizu-Trace-ID: 5268f1babe4e1515
X-Migadu-Flow: FLOW_OUT
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	oleg@redhat.com,
	peterz@infradead.org,
	ljs@kernel.org,
	jannh@google.com
Cc: alexei.starovoitov@gmail.com,
	eddyz87@gmail.com,
	memxor@gmail.com,
	mhiramat@kernel.org,
	jolsa@kernel.org,
	akpm@linux-foundation.org,
	liam@infradead.org,
	surenb@google.com,
	david@kernel.org,
	vbabka@kernel.org,
	hughd@google.com,
	kees@kernel.org,
	mingo@redhat.com,
	tglx@kernel.org,
	x86@kernel.org,
	gourry@gourry.net,
	martin.kelly@crowdstrike.com,
	andrey.grodzovsky@crowdstrike.com,
	linux-open-source@crowdstrike.com,
	linux-trace-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf-next v2 1/4] uprobes/x86: Finish an unoptimization which failed half-way
Date: Tue, 15 Dec 2026 19:41:23 -0800
Message-ID: <20261216034126.786115-2-jp.kobryn@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216034126.786115-1-jp.kobryn@linux.dev>
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Alexei Starovoitov <ast@kernel.org>

int3_update_unoptimize() restores optimized nop10 in three writes:

  48 8d 64 24 80 e8 d0 d1 d2 d3    lea -0x80(%rsp),%rsp; call tramp
  cc 8d 64 24 80 e8 d0 d1 d2 d3    1. trap new entries
  cc 2e 0f 1f 84 e8 d0 d1 d2 d3    2. restore bytes 1..4
  66 2e 0f 1f 84 e8 d0 d1 d2 d3    3. restore byte 0

uprobe_write() can fail with -ENOMEM, or with -EINTR when the task is being
killed. When the 2nd write fails the result of the 1st one stays. Byte 0 is
a breakpoint and it works. But the next set_orig_insn() doesn't find lea in
byte 0, takes it for a plain breakpoint and restores one byte:

  66 8d 64 24 80 e8 d0 d1 d2 d3    lea -0x80(%rsp),%sp; call tramp

Nothing recognizes these bytes anymore. The process keeps the call into
uprobe trampoline, which can be unmapped already.

Teach is_optimized() to recognize the half-way state, and let the 1st write
of int3_update_unoptimize() skip what is already done.

The failure wasn't reproduced, but the state can be made by hand. Attach to
nop10, call it to get it optimized, write 0xcc over byte 0, detach.

"uprobes: Replace dup_mmap_sem with per-file synchronization" needs this.
There fork() removes the breakpoint from the child's mm. When fork() is
killed in the middle register_for_each_vma() removes it for the second
time.

Fixes: 554ba38456da ("uprobes/x86: Move optimized uprobe from nop5 to nop10")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Acked-by: Jiri Olsa <jolsa@kernel.org>
[ jp: updated the last paragraph for the new fork() path ]
Signed-off-by: JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev>
---
 arch/x86/kernel/uprobes.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..b219e48734e5 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -896,6 +896,9 @@ static int verify_insn(struct page *page, unsigned long vaddr, uprobe_opcode_t *
 	case EXPECT_OPTIMIZED:
 		if (is_opt_insns(&old_opcode[0]))
 			return 1;
+		/* An earlier attempt got this far and failed, nothing to write. */
+		if (is_swbp_opt_insns(&old_opcode[0]))
+			return 0;
 		break;
 	case EXPECT_SWBP_OPTIMIZED:
 		if (is_swbp_opt_insns(&old_opcode[0]))
@@ -1109,6 +1112,17 @@ static bool __is_optimized(struct mm_struct *mm, uprobe_opcode_t *insn, unsigned
 		s32 raddr;
 	} *call = (struct __arch_relative_insn *)(insn + LEA_INSN_SIZE);
 
+	/*
+	 * INT3 followed by the rest of the optimized instructions is what is
+	 * left if int3_update_optimize() or int3_update_unoptimize() failed
+	 * half-way. It works as a breakpoint, but to restore the original
+	 * instruction it has to be unoptimized like a completely optimized one.
+	 * The same has to be done if a debugger has put its INT3 on top of an
+	 * optimized uprobe. The trampoline can be gone already, so do not look
+	 * at the target of the call.
+	 */
+	if (is_swbp_opt_insns(insn))
+		return true;
 	if (!is_opt_insns(insn))
 		return false;
 	return __in_uprobe_trampoline(mm, vaddr + OPT_INSN_SIZE + call->raddr);
-- 
2.56.1

