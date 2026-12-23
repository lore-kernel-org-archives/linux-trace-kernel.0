Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060045;
	b=rLcJdu6C9CnZXWQFmpSTUo9IxK/imjrE0vYfO41f7AOZMBJ2e6NSHzHsx0nwvKLe0Gfn
	 FlPN4DLZlVtaOwWX5nBIYxIsLaJYNPyF/0UTNwFOyp9yUzCqCqrIhNA4p3kDZr462uYfs
	 YmdoNWoGRWGS3gAuwE9rTiAmtfWHUDJwLddL7hrtZLO1J9DhOT6YfYHpURhox1BtCoR5D
	 qSpBXjjRBa86cZlY00JY2bG01y9y/lbthMLt2u+GswP5+Fm3+np/wk1l96yxsFHH6ir/G
	 eQQA8bSBerm8+NqTqTTZw6eHnMjcKZAHFZS7dP73Wy9Lr6ivMGiuEvt1WOdyN/LMUHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7xdKOV6mY2GJOZJ83ZT0vB2ec86p9ElrcdNpV+98aT0=;
	b=xRULIKhtcfIP3TIK2EmakyFzjl5w9jBZQkMY9cth9y/bbKKvZGojwhNbZH6/qDI79UoM
	 hhluR7j7V5UYhe1iSWeDU/V0haw8KLoYH3XNMNvXiT/GMfcCVgixkR9P2BhOp2ULczTzv
	 noiOVHgVS1aanGYii1uURBe85mqBkYysJHpim/oao7HA0aQKGFYatTGTs9fcZljFA4+En
	 0q2hWb3gaHpyZ5sNdayW7Nk1f0emtZsIDX55EBbQPkgqMuJ2o6JHFbx6YyozKWZYYFKGS
	 ocCxscOorATS2+kcm1XPHIdafbty0EUwrxTqxLYeIb0ZZWAOT5tYDIDabbP0vhG6WsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="H9Y/S0ru";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77264606A31A
	for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 21:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77264606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9Y/S0ru
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso1415610f8f.3
        for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798060044; x=1798664844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7xdKOV6mY2GJOZJ83ZT0vB2ec86p9ElrcdNpV+98aT0=;
        b=H9Y/S0ruzlZZneBsztua0cxW9qkIwXODFrySipB1c5Bmkmn1aFed/zVVK2LbMGyC4Z
         xllvwhXQg2aZ0WM+6RBJIb5QPom+CGvCdkxvX6u5AeJZvNh6z3sq9Iiq8cW20xoL8jhg
         TZ9nfq49EP2Bvr+MwsfXHj3Xw6VT4JiC48H+RPmYqJrj2XSy5AAytt0b42FDdXYE19+n
         3NcQ4/BMNc8am23h50kojUzVAFIzsE1YcXLHTLnH3vxRCIca1rE1uqqinDjYH6052V61
         L0zSmUuMDvK3ZfsvDM3tKHCL6qFU6nKMJcqieERqkvICiJoIm6KGcDUq+cVr4Nr+JxqE
         qxuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060044; x=1798664844;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7xdKOV6mY2GJOZJ83ZT0vB2ec86p9ElrcdNpV+98aT0=;
        b=1MV2VPrtN1vjRlF+Tba/UsfdIhr8eOPrroHNc7dVgGoRfmPwWzr2ic9g2tHjCYTxaG
         +J1T4xt3lW/j2Svezdv0mdfgfOJKznnHjKPfihkz+rucnNEAXcZ9yqZLcQpPCxTxQg//
         7zq2RsVJkoVdDHXXuTLqcwkyH7WFj085fN/iO6mhyqF7MTBW+oRBf2vSqw9dpwqP5ceV
         KpBOrbjraK/uwLUwdnYwVZWi7BvrQ0SFuvnrdX16QYNdnrnzrnaoR8hBhfHN0hd3lOXL
         b5QpYQ8o4n8kRCtbafycAo/hGmZlHUYeZchGrIjtdTnyjSUDmE+l3db2eTMObYys3AvY
         wa0g==
X-Forwarded-Encrypted: i=1; AL+hErHHTWsRTYDPxQBjtkNneo7ciU25enljGDQpOfhheKAtxoPUmFVq1FaIFgGX5hYQcI8O+vZRr/NZq7334Wj2/zWllMU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh8RiQDAT/v/N+1D8L4K9Gq/vn3o+5ulQ2VGXVy5BZw36oRBiR
	RAAMoA20oqPpTid3dpFoV2Mj3BunYR9n8CGWYUClSIZ99+BZhhGfU/k0cedvNtHORAM=
X-Gm-Gg: AZFdTZe6k1FfMcWskGBMxHr/jNPzxT0bklA/uHWx0u/mZrW0BbQ/9wjH1YeIPUV03oT
	flpV4ptXWtnKaGxGD8EqaWS7q0PWU5vRUqui8RAQImfUFM6QHrsQBbHHrDXlca9QReW1peegfvl
	Vg9+rf95NZf7LjF6cQjWhc2jYZsXD6UslUgn4rcBn9m8/fZ/+Q9PVBx+AXz0QFdWwfLczMBeenB
	F2G4Sm+fruDn2QqbMKNn5YWoiRmQ+69cF78dPoJrglLPhqy5kaESV4RPGcAA/4nW2HctGa+rclf
	oBaPzFw5LeBYZdjps+HcWJD0+7KDTXIMcfaROr2tn9lwnVSVFHaH5D58r4aKZfk0JI2YmdWawIe
	q747/IMwf6khva/Cbxx1WxNSxuRJJdLGsVaEyT3tIdJlOUZqK0rIwohZ5f2v/mfMSV6dAf8BEKI
	U8XTi+KX82+GPqFdmrKFEPSq2Sl5gWG/UqugeEqu2aIgvCn/lioYmNXrHBZETlHYdLcDePDsbIk
	zDoMm73fei4Wf0/56QnABospZVZEO+Nm3MTQ9LI51ZTHot5zxRFjZ/+rwQ48hRGK8OZEhNKtR3P
	XneEfOROdNwfJeyKM/7nKep7pzNF0AQPa2DOH318zevsdroUkohf0GKmi7Gpfyv8jrGTK1//VaH
	USFwKsSQy1ueJWqs8/EZ9kGF1C7sVZh6l/pCkfUGbli4MIgc0dLe0If7t
X-Received: by 2002:a05:6000:2384:b0:4ef:fae8:75bd with SMTP id ffacd0b85a97d-4effbcc95e7mr12025617f8f.34.1798060043757;
        Wed, 23 Dec 2026 13:07:23 -0800 (PST)
Received: from ypw-gentoo.ts.ypw.org.il ([46.121.7.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm1579529f8f.5.2026.12.23.13.07.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:07:23 -0800 (PST)
From: Yehoshua P Wallach <yehoshuapw@gmail.com>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org
Cc: martin.lau@linux.dev,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	peterz@infradead.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	x86@kernel.org,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	jpoimboe@kernel.org,
	xukuohai@huaweicloud.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	naveen@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf v2 1/2] bpf, x86: Do not reach the traced function via call *%rbx
Date: Wed, 23 Dec 2026 23:06:51 +0200
Message-ID: <20261223210652.17483-2-yehoshuapw@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223210652.17483-1-yehoshuapw@gmail.com>
References: <20261223210652.17483-1-yehoshuapw@gmail.com>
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

When a fexit, fmod_ret or fsession trampoline shares a function with an
IPMODIFY ftrace_ops (livepatch, a kprobe with a post_handler,
fail_function), it is built with BPF_TRAMP_F_ORIG_STACK and calls the
original function through its own return address, i.e. wherever
ftrace_regs_caller left regs->ip:

	mov 8(%rbp), %rbx
	call *%rbx

With IBT enforced that is an indirect call to an address that is often
not a valid target:

 - func+9 (after the ENDBR and the __fentry__ call), which is where a
   kprobe post_handler leaves regs->ip, and where livepatch leaves it
   for tasks that still run the original function during a transition
   and for the nop functions of an atomic-replace patch;
 - just_return_func, which fail_function redirects to when it injects
   an error, and which has no ENDBR;
 - with FineIBT, also a normal function such as a livepatch
   replacement, since function ENDBRs are poisoned.

Each such call raises #CP, which is fatal unless booted with ibt=warn.
With the first subtest added in the next patch (Bochs, emulated CET):

  Missing ENDBR: __x64_sys_nanosleep+0x9/0xf0
  kernel BUG at arch/x86/kernel/cet.c:133!
  Oops: invalid opcode: 0000 [#1] SMP NOPTI
  RIP: 0010:exc_control_protection+0x122/0x130
  Call Trace:
   <TASK>
   asm_exc_control_protection+0x26/0x40
  RIP: 0010:__x64_sys_nanosleep+0x9/0xf0
   bpf_trampoline_6442538952+0x77/0x121
   __x64_sys_nanosleep+0x9/0xf0
   do_syscall_64+0x10b/0x5f0
   ...

ftrace never branches indirectly to such an address, it returns to it.
When ftrace_regs_caller turns its return into a call to a direct
trampoline, it also adds a dummy CALL to keep the RSB balanced. Do the
same here. This also removes a raw indirect call that bypassed the
retpoline/ITS thunks, and accounts the call to the traced function for
call depth tracking, which the old code did not. The final RET is
always mispredicted; that is acceptable because ORIG_STACK is normally
only used while an IPMODIFY ftrace_ops shares the function (ftrace
ignores errors when switching back), so no direct-call fast path is
kept.

Found with an AI coding assistant (Claude Opus) while developing an
out-of-tree module with an IPMODIFY ftrace hook. The assistant also did
the analysis and wrote the patches.

Reproduced, without that module, in the Bochs x86 emulator with CET (not
tested on IBT hardware): with fail_function, with and without an
injected error (the selftest in the next patch), and with a kprobe
post_handler and a livepatch transition set up by small test modules.
The fix was tested against the same cases on gcc IBT, call depth
tracking and clang FineIBT kernels, with the new selftest and existing
trampoline-related BPF selftests. Without the fix, on a clang FineIBT
kernel with IBT fatal, the existing livepatch_trampoline selftest panics
the kernel when run without the new selftest.

arm64 fixed a similar problem with BTI, also by returning instead of
calling, in commit 738a96c4a8c3 ("bpf, arm64: Fixed a BTI error on
returning to patched function").

Fixes: 316cba62dfb7 ("bpf, x64: Allow to use caller address from stack")
Signed-off-by: Yehoshua P Wallach <yehoshuapw@gmail.com>
---
Please queue for stable. It uses emit_call_depth_accounting() from commit
71531b583c94 ("bpf, x86: Count the size of a trampoline, do not emit
it"). Trees without that commit need a small backport; I can send them.
Such a backport must be adapted if 71531b583c94 is queued later.

 arch/x86/net/bpf_jit_comp.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index b3a390c6f8d4..c7e7e2fad281 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -5263,8 +5263,30 @@ static int __arch_prepare_bpf_trampoline(struct bpf_tramp_image *im, void *rw_im
 			emit_ldx(&prog, BPF_DW, X86_REG_R11, BPF_REG_FP, -r11_off);
 
 		if (flags & BPF_TRAMP_F_ORIG_STACK) {
-			emit_ldx(&prog, BPF_DW, BPF_REG_6, BPF_REG_FP, 8);
-			EMIT2(0xff, 0xd3); /* call *rbx */
+			u8 *jmp_end;
+
+			/*
+			 * 8(%rbp) may not be a valid IBT target, so return to
+			 * it. This PUSH;RET unbalances the RSB, inject a CALL
+			 * to rebalance, like ftrace_regs_caller.
+			 */
+			emit_call_depth_accounting(&prog, NULL,
+						   image + (prog - (u8 *)rw_image));
+			EMIT1_off32(0xE8, 2);		/* call 1f */
+			EMIT2(0xEB, 0);			/* jmp 2f */
+			jmp_end = prog;
+			EMIT3(0xFF, 0x75, 8);		/* 1: push 8(%rbp) */
+			EMIT1_off32(0xE8, 1);		/* call 3f */
+			EMIT1(0xCC);			/* int3 */
+			EMIT4(0x48, 0x83, 0xC4, 8);	/* 3: add $8, %rsp */
+			if (cpu_feature_enabled(X86_FEATURE_CALL_DEPTH)) {
+				/* call 3f is not accounted: no return thunk */
+				EMIT1(0xC3);		/* ret */
+				EMIT1(0xCC);		/* int3 */
+			} else {
+				emit_return(&prog, image + (prog - (u8 *)rw_image));
+			}
+			emit_code(jmp_end - 1, prog - jmp_end, 1);	/* 2: */
 		} else {
 			/* call original function */
 			if (emit_rsb_call(&prog, orig_call, image + (prog - (u8 *)rw_image))) {
-- 
2.53.0

