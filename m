Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628746;
	b=P/M0E0juFyylc5H8hJhJCLg0qTXr/6DHhGS/Uw7NQUyeYu++HDkNGBUqHjfOFe7J+0Xe
	 djDtHA3uPXnyZL2v/kJudJrceHP1JzAbS/xhEYWCJeWpNAmdIb1im/dNVM+9S0Yb+CaYT
	 tgirdWw0InFjxldIktWjTUDpLgpVTDanx3X3Sdms//8KA52Wi+lG9AqFVi4CCQP/AoSsl
	 oUgqK/3uQ1FAnU2d+X380k86Rdt90D9wqzpr6YCyio5gMfnhpku6+RrqQTWrc0ZKu3k3p
	 8rPPx6QBj2ruFMUx1VGo8Aqa3/sNyT/i0n1wmp2o4P5GAaOgt2d3fCqI6XVEYeT/GCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628746;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tvHoxPTQmZ6c/fyp1ouYX6EmlxYeJb3v3cFDqiesZ3k=;
	b=wcF44Q9kBPlvvu37fns9zlRIuEjC8S0KFq4/sF0e1WjpmDD9ltzpxIIbtBnVpq8FO3xy
	 XxeFndY3wIdv3B0FZdrEuekMsJAjz1QO8824G9bmNyuBehb6P2rD25K1B3OhOCBVcpobt
	 Xr8m5hgdhyO39km9g+TaCRp9G+MnTEkBJiZAbA/dDrkqQbjHMs7fpLNfgzrLCfAmHtEvf
	 vLLMfyZ9SmLQ8QC7oAdQJ4yQfZo8fxkHmbtKSKCqxeZk+7dvTuSmryFr3k+M7zGFbK3uZ
	 8cwAN3IhgkxdQyFZIKTrR+oTmjHYUhr+WeZ6CFNZqC7VNKn5pEv9OWtPCEG55sNObKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TpgFVWCF;
	arc=none smtp.remote-ip=91.218.175.34
Received: from mta0.migadu.com (out-34.mta0.migadu.com [91.218.175.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0FA8606A32E
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0FA8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TpgFVWCF
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7TZMMmuPogDxTHkrgFfYd+XmxnDpT4ARBJYW7DZ4Ijg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797628744; v=1; x=1798233544;
 b=TpgFVWCFrDSQ/tYh2AWX4UgRPLnF0/KVijzDhot5oANWR1sEBATP95fnqZuqhhg0QzE4c3PE
 wtBbUx5/GhYm7i+VgVPD3gGh+2PRQl8hMDac1o9k7e5z8Sl/e6sLrsJOx2i7DY6sNAs1RRHGOqD
 L/4YlmOmqsyWEEcQ1sbVZKlc=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4f67bedf59af785f;
	Fri, 18 Dec 2026 21:19:03 +0000
X-Mizu-Trace-ID: 4f67bedf59af785f
X-Migadu-Flow: FLOW_OUT
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
To: peterz@infradead.org,
	mingo@redhat.com,
	oleg@redhat.com,
	mhiramat@kernel.org,
	tglx@kernel.org,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org
Cc: hpa@zytor.com,
	jolsa@kernel.org,
	ast@kernel.org,
	alexei.starovoitov@gmail.com,
	andrii@kernel.org,
	gourry@gourry.net,
	ljs@kernel.org,
	martin.kelly@crowdstrike.com,
	andrey.grodzovsky@crowdstrike.com,
	linux-open-source@crowdstrike.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH 2/2] uprobes/x86: Don't WARN if an optimized probe can't be written
Date: Fri, 18 Dec 2026 13:18:31 -0800
Message-ID: <20261218211831.137350-3-jp.kobryn@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218211831.137350-1-jp.kobryn@linux.dev>
References: <20261218211831.137350-1-jp.kobryn@linux.dev>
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

__arch_uprobe_optimize() and set_orig_insn() do WARN_ON_ONCE() when
uprobe_write() fails, and user space can make it fail:
- -EINTR from get_user_pages_remote() when current is being killed.
- -ENOMEM when COW can't be broken, since memcg is at its limit.
- -EINVAL from __update_ref_ctr() when the process cleared the semaphore
  of SDT probe.

Kill the processes that call probed nop10. It warns in 8 of 8 runs:

  WARNING: arch/x86/kernel/uprobes.c:1186 at arch_uprobe_optimize+0x291/0x3a0
   uprobe_notify_resume+0x1c3/0x4c0
   exit_to_user_mode_loop+0x63/0x4e0
   exc_int3+0x1f3/0x250

set_orig_insn() can fail for the same reasons when the probe is removed.

Treat the breakpoint removal as best effort. arch_uprobe_optimize() marks
uprobe as not optimizable and byte 0 stays a breakpoint. set_orig_insn()
returns the error. Drop both WARNs.

This depends on the previous patch. Without it WARN was the only sign of
the bytes that set_orig_insn() cannot restore. Hence no Fixes tag.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Acked-by: Jiri Olsa <jolsa@kernel.org>
[ jp: replaced the fork() case with removal case in changelog ]
Signed-off-by: JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev>
---
 arch/x86/kernel/uprobes.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index b219e48734e5..5946e49b87c0 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1170,11 +1170,8 @@ int set_orig_insn(struct arch_uprobe *auprobe, struct vm_area_struct *vma,
 		int ret = is_optimized(vma->vm_mm, vaddr);
 		if (ret < 0)
 			return ret;
-		if (ret) {
-			ret = swbp_unoptimize(auprobe, vma, vaddr);
-			WARN_ON_ONCE(ret);
-			return ret;
-		}
+		if (ret)
+			return swbp_unoptimize(auprobe, vma, vaddr);
 	}
 	return uprobe_write_opcode(auprobe, vma, vaddr, *(uprobe_opcode_t *)&auprobe->insn,
 				   false /* is_register */);
@@ -1197,7 +1194,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
 	if (IS_ERR(tramp))
 		return PTR_ERR(tramp);
 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
-	if (WARN_ON_ONCE(ret) && new_mapping)
+	if (ret && new_mapping)
 		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
 	return ret;
 }
-- 
2.56.1

