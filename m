Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348906;
	b=cOmXC/oh6qQOZBTPpr6PEAJLPDaOi+8xocvnRbmpoP+PdchWSeuk9F4/4FmlITYi/qeb
	 /o4rZ51diXfwOg5qtc4d65C+L3ADE/MB/f2AQq6rVpHfvmeJQZsZ/S0/y4n0e00xeMhAl
	 U1z56f3yFP2nSv8qwZyOwYONoT0mUiddVSR7ueRpKsFwa35448llDZ/UhVK9IfsOwN3Tp
	 mPl1xMggmIaO07SQ/C+nmg7nGZFc/ugxOeN2FK1zwydJc4EhVoxezP5Dvnr86OwsMucSx
	 B0REJVd+GWHBqXEJ6yqO0LRtgrqAaWweQECTXw4/234b7WR7uGntEh6l85Oss6D4dSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348906;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1uvzvwZTBXsFj0YGvoZN0qiejvrB+isex2yk9zD/OKw=;
	b=h7TVmFz2GQaG9PdpeMiNAHRfKzyevcwzHSu5Aqm0YUkykA77f1PiqbaocsPsP6eKgBjK
	 Cdihnd/ChNLV8k14kJYw2V1Gt8PuBBfLv4QP4N321sf5VnPP9jDv8Xp/n0H/gBn0kDjRO
	 pD4B8hPhJkkFYWK3XMZWxOsMrSVxv0NSFF3oll9o+nEY4LZH+Qzd2eX5XnN1VXkJnWWQ+
	 /CPQGKgMyrfIvLZx2iPfr2nFksywn0hxTBkxkg0ml4e/ZwscZD5IsfD6kWoyAz/qndLdC
	 Jyi95Hh4ZrykrGLxhVXywbkXLH79Y7LsNscrJrJAhvNYo99PL7FCdcHtieMs+rEb8Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMt8ys6M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7694F606A31D;
	Tue, 15 Dec 2026 15:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMt8ys6M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 551881F00936;
	Tue, 15 Dec 2026 15:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348906;
	bh=1uvzvwZTBXsFj0YGvoZN0qiejvrB+isex2yk9zD/OKw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PMt8ys6MinGkLmYhMJWB2j6jIGySfiV5Mk1S+qKYO2szhIDn8FuEpODive+f6W4LN
	 tssEXtaJRrLQ3asxjTESL2DOhjZ6F6ZiX7figzwg2LaHy6UjCKtEY9e1bXwbYVv4eE
	 E1M6JgU7n8Dd4rQJL8Muam91313nCDV35Dls+TFcS0A85xrpwaFPOCWYNhJdjSmQ2v
	 FrYzb5LP2biwH4ZJ+QpzzgmQnjxChAp7inUomk9dx6iqzIGBrE7w9nNAn3ZadAzkor
	 78AEZLgVH79KL8U6mP93KgxS/lO42fuFqLFsO9FNvkGn9U4450vnIQ+vHC5XapgXWO
	 TZRAOu1pKFKSw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org
Cc: "H. Peter Anvin" <hpa@zytor.com>, Vincent Donnefort <vdonnefort@google.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Catalin Marinas <catalin.marinas@arm.com>, Geert Uytterhoeven <geert@linux-m68k.org>, David Laight <david.laight.linux@gmail.com>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] x86/mm: Change clflush_cache_range() size parameter to size_t
Date: Wed, 16 Dec 2026 00:35:01 +0900
Message-ID: <20261215153310.55349-2-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261215153310.55349-1-mhiramat@kernel.org>
References: <20261215153310.55349-1-mhiramat@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

clflush_cache_range() and clflush_cache_range_opt() currently take an
unsigned int size parameter, limiting a single call to <4GB on 64-bit
systems. Callers such as arch_invalidate_pmem() already pass a size_t,
and upcoming persistent ring buffer flushing on panic can also flush
ranges larger than 2GB/4GB on large-memory systems.

Change the size parameter of clflush_cache_range() and
clflush_cache_range_opt() to size_t so callers do not need to truncate
or manually chunk large ranges.

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 arch/x86/include/asm/cacheflush.h | 2 +-
 arch/x86/mm/pat/set_memory.c      | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/x86/include/asm/cacheflush.h b/arch/x86/include/asm/cacheflush.h
index b192d917a6d0..b3a2b5f1bef1 100644
--- a/arch/x86/include/asm/cacheflush.h
+++ b/arch/x86/include/asm/cacheflush.h
@@ -8,6 +8,6 @@
 #include <asm-generic/cacheflush.h>
 #include <asm/special_insns.h>
 
-void clflush_cache_range(void *addr, unsigned int size);
+void clflush_cache_range(void *addr, size_t size);
 
 #endif /* _ASM_X86_CACHEFLUSH_H */
diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
index b1d5c5a0ffb4..d115a9afef47 100644
--- a/arch/x86/mm/pat/set_memory.c
+++ b/arch/x86/mm/pat/set_memory.c
@@ -325,7 +325,7 @@ static unsigned long __cpa_addr(struct cpa_data *cpa, unsigned long idx)
  * Flushing functions
  */
 
-static void clflush_cache_range_opt(void *vaddr, unsigned int size)
+static void clflush_cache_range_opt(void *vaddr, size_t size)
 {
 	const unsigned long clflush_size = boot_cpu_data.x86_clflush_size;
 	void *p = (void *)((unsigned long)vaddr & ~(clflush_size - 1));
@@ -346,7 +346,7 @@ static void clflush_cache_range_opt(void *vaddr, unsigned int size)
  * CLFLUSHOPT is an unordered instruction which needs fencing with MFENCE or
  * SFENCE to avoid ordering issues.
  */
-void clflush_cache_range(void *vaddr, unsigned int size)
+void clflush_cache_range(void *vaddr, size_t size)
 {
 	mb();
 	clflush_cache_range_opt(vaddr, size);
-- 
2.43.0
