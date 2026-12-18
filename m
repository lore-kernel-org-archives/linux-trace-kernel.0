Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797617066;
	b=pZIDh39WHExvxLSkeVRPK9wu4su+mvb1sPAdJ17urlOzZz8OBEfMuFsLQK5BbiUoyHtL
	 ulND+5BQxMF5VjzieyoiLK2Ve1eTv3X79Wf7ZjuF3C9WWdPbbmGrtTmftHU0qR2yZ8byT
	 ByXhxvSBYlLsppI7w5wm4i6KMXcMlF/NIwESQKXV5Yor1n5y+HHtBhuO702nSwHGJifQ9
	 0L8r5jWS2YU+zQPwduHWG3Fnx//CUxrvP50ZlPLvlhUtxCdxjOCHIDrQ2A6flkiTTAfCN
	 38tvN1Ec/Wrz8B7GgxNMp40gAeS268W+ZAgdNu1mUWr2RPfXTLpDa25K7u48VLt8oFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617066;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GdQi1w+VCZuSau6gAF8coTk89JmwPcXeC+qrb0wcAqs=;
	b=q0zRp8CTuQkG1wcGKKGOqmvoMjIMnqLAJndGrODY6PWQIGol9UZsAOd/3Ykon56vTaDe
	 B09VY+d/3Klj7GL+TXqmaSpWuJj04YKq3wU93/SJeg9zl8Flhl0EHk7wzpWDYWjKAdzgS
	 g53pKuA9s+iHfuSKitjPcOT11PuMBvBVdCIgXF3SRLzcg7SaFzXOGTTUXQJxYUDV7BNOS
	 DsovCbyJSgm64Yn2Zr1wDDUtW8WFI98MMuR8kjlZCSF/zGYea+JAfIHByEfm0m0L3LD5O
	 78yYCD/kS9QQbiRDYhN19avXWC38QVXwYoChPG7VRAd4qMnL0P95oa3O6Jo8DG02ETQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WXw1pojH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E413D606A32E;
	Fri, 18 Dec 2026 18:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WXw1pojH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797617065;
	b=WU3s3PLfwdXK1q6NYpbc4vX0JTsQxFBILJvafLphl4pQpZSqhoOQR6iKffyBfuPIJ/q4
	 hqwppvKiUFLKeok53EkicQ6PiMAf3QHBSP1fN6e9KFtubyPJD6A5FItrfOB7Z2bppjZWj
	 M/2PBh3h0E3E8EclwpHaBaxvcaTptKq/PKoZSRGZh+jEkYe3aPYBpvB2x7roOtCxpxvRy
	 k45MZoYxbGfegUlfoet9SDC7wUX+D+mossnfPj9ejtI2bOBaHNa0AuXHAFaPFA6oBjw24
	 t33hjLkbbrJ1rRa3Y2Bpr+wWaUSMBTS7M2PTPqLcDKL+KyAes1DVlCHRYuyDP2j+WuA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797617065;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GdQi1w+VCZuSau6gAF8coTk89JmwPcXeC+qrb0wcAqs=;
	b=BW8yYVLN7I29Ge8EDyfb3lafyW7Ks21xMMl5qvRcCedn4odf62xraX+8AIPlZTDT/ptl
	 /KwhYxSdrFo9ar+U+uV9ove25P/Ue86zWGPnqgKmW2c8i00FA11H/ZB1Ksuiby7N0QtTX
	 zHYugZaVVXJQet0dROFP0XN6aZ/nwJU5yp4zF7by7uieIHyF6HyZu7lwsGN9DJZSXioZ5
	 Bf00OI36+vmmipLy7oN2TIMyN1H9qJPM1azpO3Xwks7bNE0cQf6fG2xeeKBfmO3UM/wHP
	 AtAy3/WphLpAtQCF16Alvk6DKeLXbV6oSFyS4FgNapKIgX/88iD5ZOFbd+Cb7MM30XQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B88FB1F000DA;
	Fri, 18 Dec 2026 18:04:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617065;
	bh=GdQi1w+VCZuSau6gAF8coTk89JmwPcXeC+qrb0wcAqs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WXw1pojHm1JJ5H6w6Xg0OKerzdxrhJsX4IVqnbNi4LmGyeI8idOb7dlNIyhE6teRS
	 hYrR6mxhAcDK4SV1jX6/jpnGqy86Fpq9sV9bEwy6SJJVjQ3y+p8vaIFpDOz7P4jU0G
	 Vxq9UU0BTRcYcXWAco0CWr98PGLHSnhb6OubRMK3vmupW5iEQ3XqUnehzknM6rI9as
	 Xb6DkP+20rbCTtBOBMnXR9321fpsWpTP8ktQA92CTrwe0aIEG3TQv8ilkx076pQYSm
	 RpKTW0gdVWTNf8qWH8+uOGWta7HaCLXAtfqlxpzXS6FoXEp5OEGmZ+efEQ82yEzATW
	 JDXu5GIDHzQTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 448C155430;
	Fri, 18 Dec 2026 18:04:24 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 11:04:22 -0700
Subject: [PATCH v4 1/7] jump_label: Hold text_mutex across static_key_batch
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
Message-Id: <20261218-tracepoint-batch-v4-1-332f72c47853@gmail.com>
References: <20261218-tracepoint-batch-v4-0-332f72c47853@gmail.com>
In-Reply-To: <20261218-tracepoint-batch-v4-0-332f72c47853@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>, 
 Josh Poimboeuf <jpoimboe@kernel.org>, Jason Baron <jbaron@akamai.com>, 
 Alice Ryhl <aliceryhl@google.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Ard Biesheuvel <ardb@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797617063; l=5595;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=o+ncVVffqG5ojIWhvgKnVxl4lOl+kEsKZIdOxHF07nQ=;
 b=uERMLk+SEglpdN5/l9mFYe22W9WWZKZ3ARIpc0VUFTQt3jHNixYy5tqMe0si2pJmMQuTLuZLh
 NkO5imdFaoWB9p1aoVm27cPdIb0OjjUaeINMGAyYjjh34740OpHA0zj
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

arch_jump_label_transform_queue() on x86 and riscv currently acquires
and releases text_mutex per callsite while jump_label_mutex stays held
across static_key_batch. That leaves x86's shared text_poke_array
unprotected between queue() and apply() against concurrent text_poke
batch users (such as static_call_batch).

Acquire text_mutex under jump_label_mutex across static_key_batch and
jump_label_batch_lock() when HAVE_JUMP_LABEL_BATCH is defined, and
assert text_mutex held in x86 arch_jump_label_transform_queue()/apply()
and riscv arch_jump_label_transform_queue() so text_poke_array remains
exclusively owned for the duration of a batch.

Suggested-by: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 arch/riscv/kernel/jump_label.c |  3 +--
 arch/x86/kernel/jump_label.c   | 19 ++++++++-----------
 kernel/jump_label.c            | 38 +++++++++++++++++++++++++++++++++-----
 3 files changed, 42 insertions(+), 18 deletions(-)

diff --git a/arch/riscv/kernel/jump_label.c b/arch/riscv/kernel/jump_label.c
index b4c1a6a3fbd2..e985d55f9258 100644
--- a/arch/riscv/kernel/jump_label.c
+++ b/arch/riscv/kernel/jump_label.c
@@ -41,9 +41,8 @@ bool arch_jump_label_transform_queue(struct jump_entry *entry,
 		patch_insn_write(addr, &insn, sizeof(insn));
 		riscv_patch_in_stop_machine = 0;
 	} else {
-		mutex_lock(&text_mutex);
+		lockdep_assert_held(&text_mutex);
 		patch_insn_write(addr, &insn, sizeof(insn));
-		mutex_unlock(&text_mutex);
 	}
 
 	return true;
diff --git a/arch/x86/kernel/jump_label.c b/arch/x86/kernel/jump_label.c
index 4a7daea5ce6e..89068499e292 100644
--- a/arch/x86/kernel/jump_label.c
+++ b/arch/x86/kernel/jump_label.c
@@ -120,31 +120,28 @@ void arch_jump_label_transform(struct jump_entry *entry,
 	jump_label_transform(entry, type, 0);
 }
 
-bool arch_jump_label_transform_queue(struct jump_entry *entry,
-				     enum jump_label_type type)
+bool __ref arch_jump_label_transform_queue(struct jump_entry *entry,
+					   enum jump_label_type type)
 {
 	struct jump_label_patch jlp;
-	bool queued;
+
+	lockdep_assert_held(&text_mutex);
 
 	if (system_state == SYSTEM_BOOTING) {
 		/*
 		 * Fallback to the non-batching mode.
 		 */
-		arch_jump_label_transform(entry, type);
+		__jump_label_transform(entry, type, 0);
 		return true;
 	}
 
-	mutex_lock(&text_mutex);
 	jlp = __jump_label_patch(entry, type);
-	queued = smp_text_poke_batch_try_add((void *)jump_entry_code(entry),
-					     jlp.code, jlp.size, NULL);
-	mutex_unlock(&text_mutex);
-	return queued;
+	return smp_text_poke_batch_try_add((void *)jump_entry_code(entry),
+					    jlp.code, jlp.size, NULL);
 }
 
 void arch_jump_label_transform_apply(void)
 {
-	mutex_lock(&text_mutex);
+	lockdep_assert_held(&text_mutex);
 	smp_text_poke_batch_finish();
-	mutex_unlock(&text_mutex);
 }
diff --git a/kernel/jump_label.c b/kernel/jump_label.c
index 68f2002b810e..6cc63fa71c49 100644
--- a/kernel/jump_label.c
+++ b/kernel/jump_label.c
@@ -119,18 +119,40 @@ static void jump_label_queue_key(struct static_key *key, bool pokes_queued);
 
 static struct task_struct *batch_owner;
 
+#ifdef HAVE_JUMP_LABEL_BATCH
+static inline void jump_label_text_lock(void)
+{
+	mutex_lock(&text_mutex);
+}
+
+static inline void jump_label_text_unlock(void)
+{
+	mutex_unlock(&text_mutex);
+}
+
+static inline void jump_label_text_assert_held(void)
+{
+	lockdep_assert_held(&text_mutex);
+}
+#else
+static inline void jump_label_text_lock(void) { }
+static inline void jump_label_text_unlock(void) { }
+static inline void jump_label_text_assert_held(void) { }
+#endif
+
 /*
- * static_key_batch_begin{,_cpuslocked}() hold jump_label_mutex (and
- * cpus_read_lock() for the non-_cpuslocked variant) until the matching
- * _end(), and record the owning task so static_key_{enable,disable,
- * slow_inc,slow_dec}{,_cpuslocked}() calls from that task queue their
- * text pokes instead of applying them. Pokes are applied, and newly
+ * static_key_batch_begin{,_cpuslocked}() hold jump_label_mutex and
+ * text_mutex (and cpus_read_lock() for the non-_cpuslocked variant) until
+ * the matching _end(), and record the owning task so static_key_{enable,
+ * disable,slow_inc,slow_dec}{,_cpuslocked}() calls from that task queue
+ * their text pokes instead of applying them. Pokes are applied, and newly
  * enabled keys publish 1, when _end() runs __jump_label_finish().
  */
 void static_key_batch_begin_cpuslocked(void)
 {
 	lockdep_assert_cpus_held();
 	jump_label_lock();
+	jump_label_text_lock();
 	WRITE_ONCE(batch_owner, current);
 }
 
@@ -144,10 +166,12 @@ void static_key_batch_end_cpuslocked(void)
 {
 	lockdep_assert_cpus_held();
 	lockdep_assert_held(&jump_label_mutex);
+	jump_label_text_assert_held();
 	WARN_ON_ONCE(READ_ONCE(batch_owner) != current);
 
 	__jump_label_finish();
 	WRITE_ONCE(batch_owner, NULL);
+	jump_label_text_unlock();
 	jump_label_unlock();
 }
 
@@ -161,20 +185,24 @@ static void jump_label_batch_lock(void)
 {
 	if (READ_ONCE(batch_owner) == current) {
 		lockdep_assert_held(&jump_label_mutex);
+		jump_label_text_assert_held();
 		return;
 	}
 
 	jump_label_lock();
+	jump_label_text_lock();
 }
 
 static void jump_label_batch_unlock(void)
 {
 	if (READ_ONCE(batch_owner) == current) {
 		lockdep_assert_held(&jump_label_mutex);
+		jump_label_text_assert_held();
 		return;
 	}
 
 	__jump_label_finish();
+	jump_label_text_unlock();
 	jump_label_unlock();
 }
 

-- 
2.56.1


