Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744767;
	b=Q5mIdPnu2AJlzP7M0hE75cyyo1DU+jjDPMmcRw0+4frn0N36RuYKf30rF/VggAe8SHXF
	 fVkBX5lgtKTmD9GtrrtaWUTvMCH8oCDkOlKdd7cHkUYTikWI20LQLY5/4OlLAwGyP/Api
	 XoDHDNjF6ITVdUIr4ry0BQA632I3ryCR9VrwMpxvpywTAODOFt9LLNTHmm3TMyHdLA8gl
	 FxJa41MUmd7tRrzPPEXAsiw0kojZNnw5mp61X26JlEqXRlwhamUULuJtYLhvDKnyOOS0Y
	 nQe9w9mVHAqFmNuTfoUpMsUiO/Gi5/0O+OlVdUUS/TNXtLOxvROjEFMn/pLB/R1lZJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=P6BASZEm/UHe7qrBEqxP9oabWrZa67qrboGtS0WL9Z0=;
	b=EJCmNQ+DU06ME/olo6N2neK+KJPlBrm75vqH/iohJKX1gBqKe9oHRjtaeLX6sHAMPff9
	 Pd6B1cQEdO61BFZxtPljWrRczMvjxQ4CXn2b55f/VgbDGW3Lam/sE581g/roo1kq3/+Zv
	 ipfLJFeyNZ63OuP0JqPvvBgJ4ZRoNXLJN8HkQwgFaP9nGex2HKiZRdB3gAjyeMZ8AMaci
	 AJRTf2sYwZrxmODjs4dibIOykK5exEztHL85p9i5WN8la4VtSB6VhcbvMzvekAy710NCe
	 p8q1sq5/gITdDW/CzBwVjaDQ+WuQNP/5JfSPzJM1h894UeYAst6bjTCJ62/eTxTOnqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ZOEzu/Y0";
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF65606A336
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF65606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZOEzu/Y0
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c5101fd59e3so485084866b.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796744766; x=1797349566; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P6BASZEm/UHe7qrBEqxP9oabWrZa67qrboGtS0WL9Z0=;
        b=ZOEzu/Y0SCapX1T/Y272CepzFUNUSXADYDBXp1SaHXDc7efp1539Baa2ZgAoPPA+dg
         UzwiFLaK9Ce6mQBQDFv2rdtRb59nvVrPtn+44EXClEoRyH9cR6vdcco/fL/kbsASMWUL
         JAU7kh73pLc6mPoI2ttPhKCzPsVaYlbNHyCYrTYJ1pIO63+6c0ALUHg9TXYanvBF6eHL
         ISjzxyKYsiG5f76OwOpc50/ciT8jtx/IVhaeXqG8M/94xyUB7cbvrVEhwoPdpiNxN20D
         9/D9+5H1s5a28u4XCthwAUGQzL/uqbf53LiSnS/lL8agth4y9hm96YAXMllikVE80vR1
         6ADA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744766; x=1797349566;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P6BASZEm/UHe7qrBEqxP9oabWrZa67qrboGtS0WL9Z0=;
        b=PR6GNwrGG/BbJ2/NwSw+HfMpkam7NbsFI4FF4uceSX8tSd78nSlsD5sNslupJR88SV
         RdwODKZimFA93YE+hw6uA1cDK5BZI68PuzBEghFp1d8tFevo4GY+1HEdlD6ewW6YutYC
         XUfL569RegZ22chs78Jwy9irK3E/1LLa/BsfcjE8O5HzR+n+Er+LSdtXJHhynl9BtzmP
         O9+rSBgmkEFoAcv5XasL8b14LwszfTkaN6E1DIlMfEcZahrUrUtdMg2vgZaoIl5Z26jn
         73x90TapiYUwzC4hsUk+lqKYXPEkYnSzYuWiERl8gLd+gr9LIYPFGbvgt+5ditEEej0n
         aqRQ==
X-Forwarded-Encrypted: i=1; AL+hErF7JAV9uX2jY6/KU9kffnvfconhpxa46uAixUyvzBnAg0YDoUUx5mBux2yOkL52hmvyUI9OHuilYsfBpM5XcPPMQIM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/KRkKAMuhdctfR3dNYE4vd9Zuhnb2yrwe4uhnWxHHIR2qbDEF
	t5atsooV0aaqIfx6wkprTnG6mNTQS20+sw0Xkz91jl8nJJ71bdI+8jJTwy94BQfXnObtgE8voru
	dmGVyCPuU74TD9w+oQ5Wjzw==
X-Received: from ejcdp13.prod.google.com ([2002:a17:906:c14d:b0:c55:9076:da8a])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:d0b:b0:c49:9383:a28 with SMTP id a640c23a62f3a-c5585c68299mr143109866b.35.1796744765548;
 Tue, 08 Dec 2026 07:46:05 -0800 (PST)
Date: Tue,  8 Dec 2026 15:46:01 +0000
In-Reply-To: <20261208154602.828769-1-vdonnefort@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208154602.828769-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208154602.828769-2-vdonnefort@google.com>
Subject: [PATCH v2 1/2] ring-buffer: Let the reader spin on head page update
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, leitao@debian.org, 
	Vincent Donnefort <vdonnefort@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When a writer hits the head page, it needs to move it. The update
happens in two steps: first it swaps the HEAD link for UPDATE and then
swaps the following from NORMAL to HEAD. However, if a stale
cpu_buffer->head_page sits past the UPDATE link, rb_set_head_page() will
find HEAD directly and allow swapping.

This is where things get hairy. If an outer update is interrupted before
setting HEAD, a nested writer finishes the update first. Another CPU
running trace_pipe can swap that newly installed head page with its
reader page. Now back to the outer writer. It resumes and tries to swap
the following link from NORMAL to HEAD. It sees PAGE_MOVED which is
fatal for the ring buffer.

To prevent the race, mark the newly moved head links with HEAD_UPDATE
(HEAD | UPDATE) and only convert the final link to PAGE_HEAD when the
outer writer exits rb_handle_head_page(). This effectively keeps the
reader spinning.

Fixes: 77ae365eca89 ("ring-buffer: make lockless")
Reported-by: Breno Leitao <leitao@debian.org>
Closes: https://lore.kernel.org/all/20261105-ring-buffer-head-moved-v2-1-05da40cebccc@debian.org/
Cc: stable@vger.kernel.org
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/trace/ring_buffer.c | 67 ++++++++++++++++++++++++++++----------
 1 file changed, 49 insertions(+), 18 deletions(-)

diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index a5a0adc934fa..f9283aca2468 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -1306,6 +1306,7 @@ EXPORT_SYMBOL_GPL(ring_buffer_normalize_time_stamp);
 #define RB_PAGE_NORMAL		0UL
 #define RB_PAGE_HEAD		1UL
 #define RB_PAGE_UPDATE		2UL
+#define RB_PAGE_HEAD_UPDATE	(RB_PAGE_HEAD | RB_PAGE_UPDATE)
 
 
 #define RB_FLAG_MASK		3UL
@@ -1455,6 +1456,15 @@ static int rb_head_page_set_head(struct ring_buffer_per_cpu *cpu_buffer,
 				old_flag, RB_PAGE_HEAD);
 }
 
+static int rb_head_page_set_head_update(struct ring_buffer_per_cpu *cpu_buffer,
+					struct buffer_page *head,
+					struct buffer_page *prev,
+					int old_flag)
+{
+	return rb_head_page_set(cpu_buffer, head, prev,
+				old_flag, RB_PAGE_HEAD_UPDATE);
+}
+
 static int rb_head_page_set_normal(struct ring_buffer_per_cpu *cpu_buffer,
 				   struct buffer_page *head,
 				   struct buffer_page *prev,
@@ -3708,18 +3718,23 @@ rb_handle_head_page(struct ring_buffer_per_cpu *cpu_buffer,
 	type = rb_head_page_set_update(cpu_buffer, next_page, tail_page,
 				       RB_PAGE_HEAD);
 
+	/* We have interrupted an update */
+	if (type == RB_PAGE_HEAD_UPDATE)
+		type = rb_head_page_set_update(cpu_buffer, next_page, tail_page,
+					       RB_PAGE_HEAD_UPDATE);
+
 	/*
 	 * type can be one of four:
-	 *  NORMAL - an interrupt already moved it for us
-	 *  HEAD   - we are the first to get here.
-	 *  UPDATE - we are the interrupt interrupting
-	 *           a current move.
-	 *  MOVED  - a reader on another CPU moved the next
-	 *           pointer to its reader page. Give up
-	 *           and try again.
+	 *  NORMAL      - an interrupt already moved it for us
+	 *  HEAD	- we are the first to get here.
+	 *  UPDATE |    - we are the interrupt interrupting a current move
+	 *  HEAD_UPDATE
+	 *  MOVED	- a reader on another CPU moved the next pointer to its
+	 *		  reader page. Give up and try again.
 	 */
 
 	switch (type) {
+	case RB_PAGE_HEAD_UPDATE:
 	case RB_PAGE_HEAD:
 		/*
 		 * We changed the head to UPDATE, thus
@@ -3782,8 +3797,8 @@ rb_handle_head_page(struct ring_buffer_per_cpu *cpu_buffer,
 	new_head = next_page;
 	rb_inc_page(&new_head);
 
-	ret = rb_head_page_set_head(cpu_buffer, new_head, next_page,
-				    RB_PAGE_NORMAL);
+	ret = rb_head_page_set_head_update(cpu_buffer, new_head, next_page,
+					   RB_PAGE_NORMAL);
 
 	/*
 	 * Valid returns are:
@@ -3794,7 +3809,7 @@ rb_handle_head_page(struct ring_buffer_per_cpu *cpu_buffer,
 	 *               the page forward again.
 	 */
 	switch (ret) {
-	case RB_PAGE_HEAD:
+	case RB_PAGE_HEAD_UPDATE:
 	case RB_PAGE_NORMAL:
 		/* OK */
 		break;
@@ -3808,7 +3823,7 @@ rb_handle_head_page(struct ring_buffer_per_cpu *cpu_buffer,
 	 * set the head up, then more interrupts came in
 	 * and moved it again. When we get back here,
 	 * the page would have been set to NORMAL but we
-	 * just set it back to HEAD.
+	 * just set it back to HEAD_UPDATE.
 	 *
 	 * How do you detect this? Well, if that happened
 	 * the tail page would have moved.
@@ -3825,15 +3840,11 @@ rb_handle_head_page(struct ring_buffer_per_cpu *cpu_buffer,
 		    buffer_tail_page != next_page)
 			rb_head_page_set_normal(cpu_buffer, new_head,
 						next_page,
-						RB_PAGE_HEAD);
+						RB_PAGE_HEAD_UPDATE);
 	}
 
-	/*
-	 * If this was the outer most commit (the one that
-	 * changed the original pointer from HEAD to UPDATE),
-	 * then it is up to us to reset it to NORMAL.
-	 */
-	if (type == RB_PAGE_HEAD) {
+	/* If this commit set the UPDATE link, reset it to NORMAL */
+	if (type == RB_PAGE_HEAD || type == RB_PAGE_HEAD_UPDATE) {
 		ret = rb_head_page_set_normal(cpu_buffer, next_page,
 					      tail_page,
 					      RB_PAGE_UPDATE);
@@ -3842,6 +3853,26 @@ rb_handle_head_page(struct ring_buffer_per_cpu *cpu_buffer,
 			return -1;
 	}
 
+	/*
+	 * If this was the outer most commit, it can now reset HEAD_UPDATE back
+	 * to HEAD, effectively releasing the reader.
+	 */
+	if (type == RB_PAGE_HEAD) {
+		struct buffer_page *prev_page = next_page;
+
+		do {
+			/* Interrupts might have moved the head further  */
+			while (!rb_is_head_page(new_head, &prev_page->list)) {
+				prev_page = new_head;
+				rb_inc_page(&new_head);
+			}
+
+			/* Try to release the reader */
+			ret = rb_head_page_set_head(cpu_buffer, new_head, prev_page,
+						    RB_PAGE_HEAD_UPDATE);
+		} while (ret != RB_PAGE_HEAD_UPDATE);
+	}
+
 	return 0;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

