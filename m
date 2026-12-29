Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542886;
	b=ahhGpwuh+W4WEnASZM9bxU8SYQiB///3i7ywOkF869tA2f1AOpDxOVt959hV6vQfnpTN
	 JSpP5aLQbmbx6vFS6T6drqmWkwA8bmDeeMNZtZ+NKHc3Lo7CRzrNpq5Jpem5F4O3L0BS9
	 QtTRyEPK/eNIMgEsRMCFfQUDrzDdW8kLSMCuPzqfH//71COG4lErynz74nOFTGMNeOtQi
	 L4/X52Qn+2EVDNT67g55XxF42GKAxgvdbUEP9XpOFNXZZzwnnQI9vpy60wZtPlD10VmqZ
	 Asc0goHQxm7ItJT3cVD3fF4zXx7gBB1gw9hvwJpORGdsXP9aDa5iStMsqQGQDkoKzQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h9SiJjYwpEHTxJKGyIg8GR/IYkZm8BBdbQyZ9i/QUys=;
	b=u1mzCg3vKyoLxq4HDGcTN3THYO9hi/U+sAezn4sP2I8ELs8Ucm3DYAQlK68eQ+QGhEJw
	 hMCtDu6FYrGjTeSBPZmsHgQW41kgHc8Cqc6V4Tt3df5TQfsGMnUT5dZixEU8H8mPLUHyU
	 pBnGRq7sSYoexvgz2m7KcfWg9mJPaNbDAJo7EJOarf8SEw1zp5CoNRvki1jTsFxC6x4OH
	 yAnt6svnOlL0hh9f8y9dqSc2tOn2iPFQE4xgU6wavvile9C4Zn7+qRNrKgJgZuzSDDTRW
	 ayvS67rL8B2yEJV8AziyzOaSH5BI2KGFHrx/2X5QR7LwDZrBwj8K/8eD40maBveyqPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fuwQM+wX;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2468606A335
	for <linux-trace-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2468606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fuwQM+wX
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f76bb5e893so51417585ad.2
        for <linux-trace-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798542885; x=1799147685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h9SiJjYwpEHTxJKGyIg8GR/IYkZm8BBdbQyZ9i/QUys=;
        b=fuwQM+wXyM7eg/onakPJD6O98uGUaP7PC7GTqSU/6F+58B5fm2u0474v4Cufrtfilv
         lW0AI33Z4t5yn+Hc3GypgHsYRx+Cg58SBV2aRzW6Gq2ylgoQ/Lq0/l5jbrrotAnVlCXY
         g4D72QtUbACFNj+x3wCEHa7eto2GqAl+K7KVvsZLFQq/DIvyErOLOQGI703FztN6H+UF
         OvMuKqulgPSY/Leoee8YXGPxmhwaPHmbD3Vs4S9t1ifNrwuC/bGGRM5NJJFMBZrWh0j7
         fcIaT0Qz+lQYycxbAcvQint3hXpAqcTJXvB7ghGw2KZ5fAcIM1qB91dn0Kqh7a5ZzeWP
         X9bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798542885; x=1799147685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h9SiJjYwpEHTxJKGyIg8GR/IYkZm8BBdbQyZ9i/QUys=;
        b=Wdhp1K9Uo8D7UQdTx4OH4NEwxGZN6jTIhVsGIrCzTIC0AJSPDn873ZpgQbbQq1gDQ/
         GUaYRjkIkZixFloM+q5l8Cy3SRfxURv+xpt7HPTifNCrVzYUPsBbxz2pz/ig970Hjrlb
         n8FwLcwziDyNJDP02tpU6N3Y5LwZ+3jkHaHoe2cVeBu4Y330IX07H3xL8VR/pLeTBkCn
         M6AAj/Sy6RwXxpScCKVVqYWUHcQfCu71gzKNBX1K10UI1pLT/mYxyE7cL4Su7FKfWl6y
         WRYoJRMqSqJy7EvvSdLTUrqmjhtxvSUHtO0RFTHXXILmo1bkQ4w1KC6ITenn8nQ0fYaj
         fPsw==
X-Forwarded-Encrypted: i=1; AL+hErEfbccpTl1TlxO9VC+fnvhT33C2M1/Gu/6u+I6VnwuS3c2bPZYh7w1F9k0sNNMa8b0bAsnQP1XuPia247IH4xrhLH0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGHU3bmBnm50dYtjLsNpi40Xwaxm+42tEjTlWmV8Y33jW5tDN9
	TIEMBAmiDrAdtmxbEzDTPPDj9B1uo9w/qD8hImRKLs2v/avCwhEvMD+t
X-Gm-Gg: AZFdTZe9ix8HnbhkkJ0UT92nEq75t2sItsb7cmYVnrrbtF1tXfrnTfvvY+nI7i6NCkA
	iGHQfkodQHFbOMLTwxu/2i8KtxOBkNB1O0XzDYDjP5nih3wt7gc/VSqj2zn6PCe/sc79n71datS
	Zaf4Gd8mukhBv7dDhraFdI/ujPQ32A1XRGBcRyPZFw2+FdnjlBZU4crwZN381gim9pJfSJ3J9gv
	mFnBAYi4eIS/eKGMsRQEOi1IZ1VjwNuNqBVYU9WY76RsfOHa7euzykjmAua16lKWm6DHAvoVZ6X
	RL93reZqmaKFUOXovFcSTUHlSfJUK+tU8hlvf2f5WJ5AJuNgB1+vD5n777f/O5Hv2M2LbtkjKca
	exWN3MvmKgTYQW1kFGcGuPKDxyxf5AGcIRH/2mF/gu/YgZ4FqB15sh9NdxT2coHaR+aGUqVYb4J
	NrrnvfrwGb5f85LgkGiPY8biZRice9U+AUQMe+dkbZmwsdaX6IYCNM1s1aazIWynD5aSeQQUr+1
	xIbPxqNvlfXS7khWiCt+dFjmRbGEL8yJEnTALW+RoGVpcT3YPWMIeumLi/epGrZ62SQrlqa1S4S
	k6eNxakwNLdcvbOsp1uP1lTkMqfKF+PhVUFR4eu3/l+6DiQIFLkigZ/LZ5h60N+a
X-Received: by 2002:a17:902:d987:b0:2f5:4aae:126e with SMTP id d9443c01a7336-2f7e33c77efmr89570005ad.32.1798542885018;
        Tue, 29 Dec 2026 03:14:45 -0800 (PST)
Received: from Lty-Desktop.localdomain ([114.245.32.185])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c6e22920sm86716675ad.22.2026.12.29.03.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:14:44 -0800 (PST)
From: Tianyu Li <lty2wxm@gmail.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
	Naveen N Rao <naveen@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	davem@davemloft.net,
	Mike Rapoport <rppt@kernel.org>,
	Luis Chamberlain <mcgrof@kernel.org>,
	linux-riscv@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] riscv: kprobes: call set_memory_rox() for kprobe insn page
Date: Tue, 29 Dec 2026 19:14:41 +0800
Message-ID: <20261229111441.7479-1-lty2wxm@gmail.com>
X-Mailer: git-send-email 2.53.0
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

On RISC-V, commit 4d7b321a9ce0 ("riscv: extend execmem_params for
generated code allocations") dropped the arch-specific alloc_insn_page()
and relies on the generic execmem_alloc(EXECMEM_KPROBES, PAGE_SIZE).

When CONFIG_STRICT_MODULE_RWX is enabled, EXECMEM_KPROBES allocates a
vmalloc page with PAGE_KERNEL_READ_EXEC, but __vmalloc_node_range() only
sets permissions on the vmalloc mapping and does not update the linear
mapping alias of the underlying physical page. On riscv64 (7.4-rc6),
registering a kprobe using an XOL slot (e.g. vfs_read+0x10) adds a 4K
RX vmalloc PTE in /sys/kernel/debug/kernel_page_tables while leaving the
corresponding linear mapping entry untouched and writable (RW).

This leaves a writable direct-map alias to an executable kprobe
instruction page, breaking W^X enforcement. arm64 fixed the same issue
in commit 195a1b7d8388 ("arm64: kprobes: call set_memory_rox() for
kprobe page") and commit 0ec364c0c95f ("arm64: kprobes: check the return
value of set_memory_rox()").

Override alloc_insn_page() on CONFIG_MMU to call set_memory_rox() when
CONFIG_STRICT_MODULE_RWX is enabled, preserving the behavior of
commit bdc46e507b59 ("riscv: mm: make EXECMEM_KPROBES writable without
CONFIG_STRICT_MODULE_RWX") when CONFIG_STRICT_MODULE_RWX is disabled, so
that __set_memory() splits and updates the linear mapping alias
accordingly. Check the return value of set_memory_rox() and free the
page on failure.

Fixes: 4d7b321a9ce0 ("riscv: extend execmem_params for generated code allocations")
Cc: stable@vger.kernel.org
Signed-off-by: Tianyu Li <lty2wxm@gmail.com>
---
 arch/riscv/kernel/probes/kprobes.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/riscv/kernel/probes/kprobes.c b/arch/riscv/kernel/probes/kprobes.c
index 9e2afabf94e8..27d448d46409 100644
--- a/arch/riscv/kernel/probes/kprobes.c
+++ b/arch/riscv/kernel/probes/kprobes.c
@@ -2,7 +2,9 @@
 
 #define pr_fmt(fmt) "kprobes: " fmt
 
+#include <linux/execmem.h>
 #include <linux/kprobes.h>
+#include <linux/set_memory.h>
 #include <linux/extable.h>
 #include <linux/slab.h>
 #include <linux/stop_machine.h>
@@ -19,6 +21,23 @@
 DEFINE_PER_CPU(struct kprobe *, current_kprobe) = NULL;
 DEFINE_PER_CPU(struct kprobe_ctlblk, kprobe_ctlblk);
 
+#ifdef CONFIG_MMU
+void *alloc_insn_page(void)
+{
+	void *addr;
+
+	addr = execmem_alloc(EXECMEM_KPROBES, PAGE_SIZE);
+	if (!addr)
+		return NULL;
+	if (IS_ENABLED(CONFIG_STRICT_MODULE_RWX) &&
+	    set_memory_rox((unsigned long)addr, 1)) {
+		execmem_free(addr);
+		return NULL;
+	}
+	return addr;
+}
+#endif
+
 static void __kprobes
 post_kprobe_handler(struct kprobe *, struct kprobe_ctlblk *, struct pt_regs *);
 
-- 
2.53.0

