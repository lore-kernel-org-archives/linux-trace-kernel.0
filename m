Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812466;
	b=d5tYWnod3oYYviOiMIIeQGikYm0E/llVpmSFq9+KlNzWy9nQT/jFyWQKMaUlh9pv2vZN
	 JDOT3dx1J5Nn67rAUNR8MGSCAJkH4btXN+2rsJciN/VIL9Yj4JzSwDwDPuo/99Q16vjps
	 0n8VOLgYdd14hWzEHrRGFaTGPXwULIDWwBhCFvFwjaECZ/XzRtysF4PAepoULO6uHu379
	 B3AEw0OYAsY/X0GAS+wrYcsbjxgHXoEG1pR3fJ+2eVrTXnB1adOrwclBQlRQXIkUD4Hj4
	 XHB/2Q18G/OHE7p0L233chbSaD6aNzyrPi8U4h71Jl1H5rrrgEv5ElfjievbI9F8rvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hsKRwo43Ek8Opmz0yy6ie/vvKo0EQL5ANreERweKCJc=;
	b=lzE/H3KZVdVtW1Vfvfv7aH7jF+/lbj63mkJBrA3JJT5R3LxTCaAp6PuNrD2KOpZZqpvN
	 16/Nda5kEam5JxR9w9/a99QGql7s+MdivNVKUnr3ATEQbt1jfXx5OSIU34v+Xz3mLcR2/
	 22Qj/D3LUqEsZE43h1fN2m7koqwzTs0vkf0fD3utYFRbKKT3X9d1AjPinSJkHpb7jMSot
	 xkDK7dIJjIVw6e8Jb67J04hU3HX50Uib8CLLSIFBL76G3n0J2brQED/g8xHiGixUcA9hl
	 fQejOnxPTeNRYWx70WEGIxSP+Ygucs2MpXhcgmznleWBip7kg7dND9+aeeiC9S7BnuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exein.io;
	spf=pass smtp.mailfrom=exein.io;
	dkim=pass header.d=exein.io header.i=@exein.io header.a=rsa-sha256 header.s=google header.b=hfCuYRyY;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D5AF606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D5AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exein.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=exein.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=exein.io header.i=@exein.io header.a=rsa-sha256 header.s=google header.b=hfCuYRyY
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so491514f8f.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=exein.io; s=google; t=1796812464; x=1797417264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hsKRwo43Ek8Opmz0yy6ie/vvKo0EQL5ANreERweKCJc=;
        b=hfCuYRyYlS8VqwGBB/MJctB4U6g+sEQp0+uP4/2yayRjveL2HD62HxD1KgAxVOFQis
         blsBMesRU21C/GVNo37iLA4TpBxlfO5Mwx4DAfz7wF8tGHVVeXGuVAJGc5G6yskhvlAx
         02g5rWjGQWztne31TCWxcY64XZf/Zn7J1+EJQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812464; x=1797417264;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hsKRwo43Ek8Opmz0yy6ie/vvKo0EQL5ANreERweKCJc=;
        b=d7Ilxx9G7+CGqRZpCiTmarf8Ud6xFzfuhGWz15GePjDp6DWu93yJ680v7hvd6MwZZe
         R2IvneAQRXLGWsB8MsBVJydwDlQUNIs0MK052iNGv7tooZowv0Pi7em8PGT+TcubYdai
         tEoB98AxkyYrcXdjupgDwkoZUrVkGF7t277JJE0cnRx8zATayq4q7AV3Ffm2fzsWQxJh
         ezqbeSVT0xIIy3c6ULDRBSbC8dYZibrU8xL8TKF/XpQ4oisC3mNJ2arJGvp+910flo8t
         PNsNhd9AfEzk3IO7fSqo3Jtv/K65sQiCeJWflsFOK3WgVZQEidAXE8eBP0XfHr/MwqHD
         vt7w==
X-Forwarded-Encrypted: i=1; AL+hErFPX6s/u+Kmeu75ayjqeHfb1Ktl+4/NfTVEys+gvtIG47rBzslsBqbQn+4hR9tmTGYABFQtrFXfaDVdF+5VsIqOBwI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tT973OPz1CMEAfqaqGpyEYyCoOLb5aTBS+G9to8ck5lL1qQY1
	eiPAd6h4EnkcZ4RSscj7rlpY1Y753C8cOKso+Zxt3tKwkCjfcdhmzrzDUqqAXqHG0iM=
X-Gm-Gg: AZFdTZdwFYstxuiq/LviPJQoBfTpzle3zmcC+9rPM+8fmeocWzQ2sqg5bzWhHvRNhqm
	Fm6v/SKREb/id7ie4ejEZDjlqRDE7RCI1r5zcXH1NetAzr/rDw4GxK9KmHzshMH5/V/Wfe2NDNk
	2gHScdADifFzJWZv9u1QLi4xGqG41DOIT6Bh7dLS825wIC21baBZmr3bd//C0NRSl+iugH9+ZOO
	0yhvU+qJjYAey3/KEgW/CiVyGpWE/2MJ7JpbfxkGoGDkvnzNR1UW7wmpAKlwdvyq1rzZ40QM0dp
	r3Zl35yTT7+9JdyeWyZrxBR6nB1ZaMyikpWpUUTohKh1Qo0GNKe8SRHzvLH+HDFSirh7gXotWhD
	4lgd/boewLjvNSbNXJFOcUNA5KlJja/ePAazirVdxOTtaDpriYoX12lEUx+9VGX0VZNX/30SWXl
	ljyudoa273c5bzYFlY83lLOC5dmRAyVxC17yny6PW5xFPxX4v5CznMSiBnAhuLHFH+utgDqkEx/
	wYjnbGU+Yl8hu4stB+FcLtSqf2N0gq8vLVLTzxn1vEM7j0By77WYbeRkw8IZ93MEvA+TvUGi7L2
	7Qfr3md48vwit6r0x9+LN9fbN2zF3EcBi1ObA1H+TYSEOuHITA==
X-Received: by 2002:a05:600c:45c3:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bc0ed3bff5mr38543825e9.33.1796812463885;
        Wed, 09 Dec 2026 02:34:23 -0800 (PST)
Received: from fedora ([213.233.3.178])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11cfa356sm22195955e9.10.2026.12.09.02.34.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:34:23 -0800 (PST)
From: Lorenzo Colombini <lorenzo@exein.io>
To: Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Richard Weinberger <richard@nod.at>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lorenzo Colombini <lorenzo@exein.io>,
	stable@vger.kernel.org
Subject: [PATCH] ARM: ftrace: fix frame pointer slot in return_to_handler for Thumb-2
Date: Wed,  9 Dec 2026 11:33:15 +0100
Message-ID: <20261209103315.792266-1-lorenzo@exein.io>
X-Mailer: git-send-email 2.56.1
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

Since commit 9aa791c8d7bf ("ARM: 9457/1: ftrace: Implement
HAVE_FUNCTION_GRAPH_FREGS"), return_to_handler stores the stack pointer
at function exit in the ARM_fp slot of the pt_regs regardless of the
assembly dialect. Whenever the function returns, it gets the value back
with ftrace_regs_get_frame_pointer() which then calls
frame_pointer(regs), and on Thumb-2 kernels that macro reads ARM_r7,
because GCC uses r7 as the frame pointer in Thumb-2 code. The code puts
it in the FP register slot thus the return_to_handler reads whatever
uninitialized garbage is found in the R7 slot. Compiling the kernel with
the FTRACE_STARTUP_TEST and booting makes the tracer go through the
integrity checks for ftrace, one of which being
HAVE_FUNCTION_GRAPH_FP_TEST which detects the stale frame pointer and
returns into this panic():

  WARNING: kernel/trace/fgraph.c:747 at ftrace_return_to_handler+0x23a/0x378, CPU#0: swapper/0/1
  Bad frame pointer: expected f0825e38, received 0
    from func mutex_unlock return to c041edc1
  Call trace:
    warn_slowpath_fmt from ftrace_return_to_handler+0x23a/0x378
    ftrace_return_to_handler from return_to_handler+0x16/0x24
  ...
  Kernel panic - not syncing:

Store the value in the slot that frame_pointer() reads which is
CONFIG_THUMB2_KERNEL dependent. ARM (non-Thumb-2) kernels are not
affected, as frame_pointer() is ARM_fp there like before.

Reproduced on v7.4-rc5 with multi_v7_defconfig + THUMB2_KERNEL +
FUNCTION_GRAPH_TRACER + FTRACE_STARTUP_TEST, booted in QEMU (virt,
cortex-a15): the function_graph selftest panics as above without this
patch and passes with it.

Fixes: 9aa791c8d7bf ("ARM: 9457/1: ftrace: Implement HAVE_FUNCTION_GRAPH_FREGS")
Cc: stable@vger.kernel.org
Signed-off-by: Lorenzo Colombini <lorenzo@exein.io>
---
I hit this while working on DYNAMIC_FTRACE_WITH_ARGS support for
32-bit ARM (using -fpatchable-function-entry); that series will
follow separately.
---
 arch/arm/kernel/entry-ftrace.S | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm/kernel/entry-ftrace.S b/arch/arm/kernel/entry-ftrace.S
index e24ee559af81..90b9e8be033b 100644
--- a/arch/arm/kernel/entry-ftrace.S
+++ b/arch/arm/kernel/entry-ftrace.S
@@ -263,7 +263,11 @@ ENTRY(return_to_handler)
 	str	r1, [sp, #S_R1]
 	str	r2, [sp, #S_R2]
 	str	r3, [sp, #S_R3]
+#ifdef CONFIG_THUMB2_KERNEL
+	str	ip, [sp, #S_R7] @ frame pointer is r7 on Thumb-2
+#else
 	str	ip, [sp, #S_FP]
+#endif
 	mov	r0, sp
 	bl	ftrace_return_to_handler
 	mov	lr, r0				@ r0 has real ret addr
-- 
2.56.1

