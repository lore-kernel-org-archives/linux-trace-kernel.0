Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797348123;
	b=AWAiEjIlxv6mgRb9yWT1SZ+ewRISYKqj2xoTLEvj4IdY6mzmWbGJ4c4F/j0No4i8C8mC
	 JTI9nuERRhxyleDyWLfjfTZYga1mDRqzlQkyVuLNrW6ad+BkXeoLWOWSdyhcjE46vfhNi
	 oxa5MVIpJ6wUhVKrtMyjR+voZ+cUSCXpyZsFMihKIeo9BxvQw1kURqqX5Hy9e2VexaaI9
	 O0JDMnSRScHUc36vIYmHvKpQ7Nf+FuAPzbmPN90PyPSLv3XLucFd52e9nRrV668/hk9JS
	 Pdq+GR7utNOHrS2RkeWuFmh1uC1DnzPWZQQ1SulvvTEkcZcIQg2bk+6HADTBT+VP0jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348123;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=POXkZCPYxxZlhXXehyIKAqIJ9CyfE/QAfXBXgbUCR8E=;
	b=ND94T+ifHSwWbgw6BKF8xDvB2Yr8eBZAioUKBjKGqgfaQbV8kf/dfWMTRuCjcZqEDD7/
	 peXFf1szCqSWUiw1VmasNwrtgfi7I7Y1GGJlIhTx8uukdl4/eW+++b/rIoJXgkcdV+FgB
	 h2vumL+vONfjgRFN6htUK+41yUPYIDtmXYqIx+FtQtDTjNv8sCIQO6XVAsI/h3p9zAwT0
	 nC84LnJ9zqbtCn3RXisQh3rCcykmSyvtKLI0YFI8/y4vqCx9FDxx2oU3JZCCbWCatzOix
	 /LXTm7eOeujQ0I5SS05D66tWYL/9BMC1eAYQgyqGz2uOkUEH36c9kUy+8vFSmh/K5Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0KoBPC9;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140C5606A324;
	Tue, 15 Dec 2026 15:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0KoBPC9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797348122;
	b=DngdmmDbaEbVnjKNGSS3Izq8E2+gBK0rgmUUmmFsoeZiKJkjEid8drVii2f6rfxaR+W8
	 vJ7/zfuejd5sTTkOJRpOpvUTZIv/L0XAemtqFbGs4O29dCEP9MeZyVW625+6L3wEXKfDR
	 tcpfwAFBXd0a0dMzYgwyI2aNgXBT4FAtfcziBxfOm32ZtphjTQXlKWwoYNXD3Sb4l+yWm
	 nBZHFjOoY/H40orFdBGhZn/tVUsFn4AtL6QsC/6JwqcjEPmqn23bxikxl2UXdjdLrlGcl
	 m+45/9xgrzMAN/XudrZ2/yfOEQbVEXewwAtMr9p1D0JxTYuC5m2yVx4UQhuYelSAmvQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797348122;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=POXkZCPYxxZlhXXehyIKAqIJ9CyfE/QAfXBXgbUCR8E=;
	b=bsibMt6oD/VqL1tYToWI6To7NS51rTB29uJuu+nx/D6q8pUKicr1+m4jLF8S8Ql83Vwt
	 AdKgXQ8YIuEWpYGOLjRhHPVSa7Q3jNZSHfqAwAdIqQkuRDSEiOtSe3Ig05Tt1B5F1PC1k
	 F0f9xX9TaWV5hVR5hzmzoosgiQDkwo5Z2JunJouMQwRF0n3St4EciWN86qGvWw0s0XsLL
	 q8QHNoPPrV9jn/GigFXqBUeSIxkV130Q61AAOFd6YE8KWGmyq4+8dLuLq3n6nRQ2jt1o9
	 fQka737aBC1yWu1LUAMkZgfysaFSUsm/8XeZehNhx88WlkjxuyXrLUUeRSs+U77Wzag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3876C1F01564;
	Tue, 15 Dec 2026 15:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348122;
	bh=POXkZCPYxxZlhXXehyIKAqIJ9CyfE/QAfXBXgbUCR8E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=M0KoBPC9H1vzP4hOHzREmmM+H7q9F6OYj62Kl3+jNF2QB4Ynyt5j7jPaY/85XkUE3
	 SVJuxfwug8Ot1/KZjuDAMIoDv7fjlbpwe33Xlb+oJMU8tUGqTvEPSyDpRCO0FVGl3E
	 cMEfUcE9E929GfsFrMVfcvL2y92Mo82ln18oE4PxFnihf/g64o5g8TvcCG4GZiHM7j
	 O6AkzHHuRq2hB+zIbPVM+5OFpv1Lx4VBfFHdQso755h2Q1Erwq47RNeCeQxPACYgB5
	 y4pJF6WbneJhmeMBTswuKReVyWoob57Npe9TsWyfd15JRMvTznYTXmvJ53g6JQgMAu
	 7RiIJX+COQYvw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B98855422B;
	Tue, 15 Dec 2026 15:22:01 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 08:21:58 -0700
Subject: [PATCH RFC 1/5] x86/static_call: Add
 arch_static_call_transform_queue() and apply()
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
Message-Id: <20261215-tracepoint-batch-v1-1-ba652060c3f6@gmail.com>
References: <20261215-tracepoint-batch-v1-0-ba652060c3f6@gmail.com>
In-Reply-To: <20261215-tracepoint-batch-v1-0-ba652060c3f6@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>, 
 Josh Poimboeuf <jpoimboe@kernel.org>, Jason Baron <jbaron@akamai.com>, 
 Alice Ryhl <aliceryhl@google.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Ard Biesheuvel <ardb@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797348121; l=5595;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=SLB6vS3LBhIpRgw7/n50tgiWUCGYp+eEAlj7UrbReNs=;
 b=cSSIkSI6cIf0LsVicgbN6LRXvjQpPT4a6Ih30Zr42Q/wJvQdoDFFxhdnDDu6LCnLcYNle3z6C
 C1SIouOqzEJByaI+fwRty9L2m6luoMVKlveSxl24nfiiKjXggTfjBZs
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

arch_static_call_transform() on x86 patches each trampoline and inline
callsite through smp_text_poke_single(), sending a full set of
cross-CPU text-poke IPIs for every individual site even within a
single static_call_update().

Now that smp_text_poke_batch_try_add() keeps text_poke_array.vec[]
sorted on insert and reports batch-limit or duplicate-address
boundaries, expose queued static_call patching hooks mirroring
jump_label:

1. Define HAVE_STATIC_CALL_BATCH in arch/x86/include/asm/static_call.h
   and declare arch_static_call_transform_queue() and
   arch_static_call_transform_apply() in include/linux/static_call.h.

2. Add a batch flag to __static_call_transform() that queues live
   pokes via smp_text_poke_batch_try_add() and returns whether the
   entry fit in text_poke_array.

3. Implement arch_static_call_transform_queue() (falling back to
   arch_static_call_transform() while SYSTEM_BOOTING) and
   arch_static_call_transform_apply() under text_mutex.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 arch/x86/include/asm/static_call.h |  2 ++
 arch/x86/kernel/static_call.c      | 56 ++++++++++++++++++++++++++++++++------
 include/linux/static_call.h        |  5 ++++
 3 files changed, 55 insertions(+), 8 deletions(-)

diff --git a/arch/x86/include/asm/static_call.h b/arch/x86/include/asm/static_call.h
index 4cd725a8fe91..905ae5eeca04 100644
--- a/arch/x86/include/asm/static_call.h
+++ b/arch/x86/include/asm/static_call.h
@@ -4,6 +4,8 @@
 
 #include <asm/text-patching.h>
 
+#define HAVE_STATIC_CALL_BATCH
+
 /*
  * For CONFIG_HAVE_STATIC_CALL_INLINE, this is a temporary trampoline which
  * uses the current value of the key->func pointer to do an indirect jump to
diff --git a/arch/x86/kernel/static_call.c b/arch/x86/kernel/static_call.c
index bab9406e6d6a..fbff28f14daa 100644
--- a/arch/x86/kernel/static_call.c
+++ b/arch/x86/kernel/static_call.c
@@ -72,8 +72,8 @@ asm (".global __static_call_return\n\t"
      "ret; int3\n\t"
      ".size __static_call_return, . - __static_call_return \n\t");
 
-static void __ref __static_call_transform(void *insn, enum insn_type type,
-					  void *func, bool modinit)
+static bool __ref __static_call_transform(void *insn, enum insn_type type,
+					  void *func, bool modinit, bool batch)
 {
 	const void *emulate = NULL;
 	int size = CALL_INSN_SIZE;
@@ -134,12 +134,18 @@ static void __ref __static_call_transform(void *insn, enum insn_type type,
 	}
 
 	if (memcmp(insn, code, size) == 0)
-		return;
+		return true;
 
-	if (system_state == SYSTEM_BOOTING || modinit)
-		return text_poke_early(insn, code, size);
+	if (system_state == SYSTEM_BOOTING || modinit) {
+		text_poke_early(insn, code, size);
+		return true;
+	}
+
+	if (batch)
+		return smp_text_poke_batch_try_add(insn, code, size, emulate);
 
 	smp_text_poke_single(insn, code, size, emulate);
+	return true;
 }
 
 static void __static_call_validate(u8 *insn, bool tail, bool tramp)
@@ -196,18 +202,52 @@ void arch_static_call_transform(void *site, void *tramp, void *func, bool tail)
 
 	if (tramp && !site) {
 		__static_call_validate(tramp, true, true);
-		__static_call_transform(tramp, __sc_insn(!func, true), func, false);
+		__static_call_transform(tramp, __sc_insn(!func, true), func, false, false);
 	}
 
 	if (IS_ENABLED(CONFIG_HAVE_STATIC_CALL_INLINE) && site) {
 		__static_call_validate(site, tail, false);
-		__static_call_transform(site, __sc_insn(!func, tail), func, false);
+		__static_call_transform(site, __sc_insn(!func, tail), func, false, false);
 	}
 
 	mutex_unlock(&text_mutex);
 }
 EXPORT_SYMBOL_GPL(arch_static_call_transform);
 
+bool arch_static_call_transform_queue(void *site, void *tramp, void *func, bool tail)
+{
+	bool queued = true;
+
+	if (system_state == SYSTEM_BOOTING) {
+		arch_static_call_transform(site, tramp, func, tail);
+		return true;
+	}
+
+	mutex_lock(&text_mutex);
+
+	if (tramp && !site) {
+		__static_call_validate(tramp, true, true);
+		queued = __static_call_transform(tramp, __sc_insn(!func, true),
+						 func, false, true);
+	}
+
+	if (queued && IS_ENABLED(CONFIG_HAVE_STATIC_CALL_INLINE) && site) {
+		__static_call_validate(site, tail, false);
+		queued = __static_call_transform(site, __sc_insn(!func, tail),
+						 func, false, true);
+	}
+
+	mutex_unlock(&text_mutex);
+	return queued;
+}
+
+void arch_static_call_transform_apply(void)
+{
+	mutex_lock(&text_mutex);
+	smp_text_poke_batch_finish();
+	mutex_unlock(&text_mutex);
+}
+
 noinstr void __static_call_update_early(void *tramp, void *func)
 {
 	BUG_ON(system_state != SYSTEM_BOOTING);
@@ -250,7 +290,7 @@ bool __static_call_fixup(void *tramp, u8 op, void *dest)
 
 	mutex_lock(&text_mutex);
 	if (op == RET_INSN_OPCODE || dest == &__x86_return_thunk)
-		__static_call_transform(tramp, RET, NULL, true);
+		__static_call_transform(tramp, RET, NULL, true, false);
 	mutex_unlock(&text_mutex);
 
 	return true;
diff --git a/include/linux/static_call.h b/include/linux/static_call.h
index 78a77a4ae0ea..fc140a71c7af 100644
--- a/include/linux/static_call.h
+++ b/include/linux/static_call.h
@@ -143,6 +143,11 @@
  */
 extern void arch_static_call_transform(void *site, void *tramp, void *func, bool tail);
 
+#ifdef HAVE_STATIC_CALL_BATCH
+bool arch_static_call_transform_queue(void *site, void *tramp, void *func, bool tail);
+void arch_static_call_transform_apply(void);
+#endif
+
 #define STATIC_CALL_TRAMP_ADDR(name) &STATIC_CALL_TRAMP(name)
 
 #else

-- 
2.56.1


