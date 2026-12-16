Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392521;
	b=p675y7TzuJsj+qeWSo8Tws/GGSfQVQjd70uymvRlyOiMyV91T/Td6BJ3y9okzEUoRsom
	 JFU/9sutz8ZfNXe38gqtOT6bTjzfNyxEbbDrcx5NuKjU65Ul1gNcM9CMB5HsatFueuJtj
	 CzU+PviZziC/1HeHRR3otbgsMOXMe1V+lUKKCZKPR4c63oY2F8PoX3gRnKyqjZCMzl8J8
	 yw/C2dxPI54CVF9M2ucy3zmM59KeIi6eXguuEFr8rIx8NXtjuKeDmI0uK4k1GsSKlW2So
	 sfQ6bSxYLGAVKG7pPrpvDe2hOFAm7j6QZ8CWxG7uUVC+N5WSOYoRaCu+O6KRpWNFYSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392521;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I77/5d/QE9AoR0rREs9O5BgiMYsQfZO9JKNDczTcV7Y=;
	b=Lss6gLdiKaHJSwVENfmNxQxTCDJ5KM1xoyJ+Ba24rB37VjOdLmFVBkGac9ytBb2B7iYx
	 Pe48jBaCmlsZaYvXAy9CiWxcrEYQZhZ4b0YXwUM0ZU2zssAsU96yrQHtdYJdmlQUbklKC
	 P8Aeca24zY3mx0ru/6GIC48MD/StlcwfmdCulEEDmHbR9ygLhuClatPGRJzdEUpv/2z9+
	 PK3RldCe2+v3V7Yo9WMsrwlgXyes6ZJ/UD8nrFxVJqFmOVTReLR608VKrCgmEa0A44b9Y
	 eXpIAarJ1XuFvtw2mbMXaYftzU3s/CarpEqnbpAGFNm/0ea1vh8Elr0pITV9FB9uyhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hepkr9UX;
	arc=none smtp.remote-ip=95.215.58.22
Received: from mta1.migadu.com (out-22.mta1.migadu.com [95.215.58.22])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B8B606A321
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:41:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30B8B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hepkr9UX
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7sBkn1NnP4wkxN8kG4oDI44kAxF1TI02t7FqRkV7pnU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797392518; v=1; x=1797997318;
 b=hepkr9UXKyw+2mle71xAwSC0KpkQP9uaXSWRX4GYiMKlbCRUVFR+BUwaY9w6vz8ERaIuNqi+
 I2eeKKsbi3WWmTdKFbMhs/IEm75jMxGDU8cN6eGtbDzFa/4UvQb+DPvk17mjaXEzGcr8wixezmW
 lnswfmPwymkVJs8ShWKvhIgc=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 313fc7b24a0a0103;
	Wed, 16 Dec 2026 03:41:57 +0000
X-Mizu-Trace-ID: 313fc7b24a0a0103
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
Subject: [PATCH bpf-next v2 2/4] uprobes/x86: Don't WARN if an optimized probe can't be written
Date: Tue, 15 Dec 2026 19:41:24 -0800
Message-ID: <20261216034126.786115-3-jp.kobryn@linux.dev>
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

The next patch calls set_orig_insn() from fork(). Kill the processes that
fork while disabling a trace event on nop10 waits for mmap_lock of another
process. The kernel with the next patch and without this one warns in 3 of
3 runs. The whole series in 0 of 3, while uprobe_write() still fails with
-EINTR in set_orig_insn() 82 to 122 times per run:

  WARNING: arch/x86/kernel/uprobes.c:1175 at set_orig_insn+0x12d/0x160
   uprobe_flush_pending_mm+0x199/0x260
   copy_process+0xd0e/0x1550
   kernel_clone+0x116/0x3a0
   __x64_sys_clone+0xcc/0x100

Treat the breakpoint removal as best effort. arch_uprobe_optimize() marks
uprobe as not optimizable and byte 0 stays a breakpoint. set_orig_insn()
returns the error. Drop both WARNs.

This depends on the previous patch. Without it WARN was the only sign of
the bytes that set_orig_insn() cannot restore. Hence no Fixes tag.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Acked-by: Jiri Olsa <jolsa@kernel.org>
[ jp: retested the fork() case and updated its description ]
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

