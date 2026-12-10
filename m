Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926285;
	b=1OSwW/q1ZApRrvZzmJCNiY2Eh58h8SFujICpqMEl5Eps2Unf14MhA11L1pF4qcko5YWY
	 0ZEQflcjSuNf71QZPbpJGjpf3UeFQeEVQRfGUsNYDFW4TSwqE7Cj3NGWnmv/fZgGDt1ru
	 zSXVR2t2nJiHxxu08JcfUteu/YaNuGBjSt7vQbabweDVCvWxQdZrjhxtyNKKAZa8FOK1q
	 hOcp0t+MgNry/hFY7dme/BCD/A0UQBmqV89SCYVj2JYC2O6xr7WWSWww+eh3sSWZK8T+p
	 6Qp29Rb1+vk8anW2UZPMe/NVXWxffZSuWF557bNT3ggWdwGvoWbLIDBVExhel1obGtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=iVbolK3bCJmlT29HVLY22642p2gqaD7+PHXVKOJYObY=;
	b=NmTNms/LC43M2Ee+wyDX8LsoR8pc8s3mJ0ZSjwwRs4XtwtsAnVe7VySaJU344Ip2DI3Z
	 lXEI5oPDmozrNYuYv5v6kZ27jJ1rCOMoUU+XQD+ZcegLyg5OdRIG6C+DfZER8JyHhWdz1
	 saQC5IkmghwMNRLnOfsBJKIZ5I4E4G/cBoHL+yb+CPOnvNT3kIh/BmvfjUzVnjeSiW4Sm
	 DRSM2m4T8cLKwV1kaca69oOePFznT03ngZZTTSA0Ko5xunTXRS/HPQzhEZObcM/peNAJi
	 Wp0zgwA87R4Mm37U72f+66tKtmgBgfdlW6ITUPk1kakXBouhAjBN+BKppqBGNzCff4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IBiqibmR;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBCD606A69E
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BBCD606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IBiqibmR
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e0fc747a7so31715f8f.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796926277; x=1797531077; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iVbolK3bCJmlT29HVLY22642p2gqaD7+PHXVKOJYObY=;
        b=IBiqibmRarO8QV+HGn0pkQiNp+OEcF1zk1OCxVP/83D4GCNcj3LJyj6p47gpkzBSpN
         m9RWYiCo0pKVhgIjlaQGsuaBWsGmraeIguXSQL91jha2n+AfYE8QtdtxADfOKIMdEmFH
         B85CahxuXMjgRFk6HqWpn3GZU47vmPNpODV4/LHwfhyAXC9SpwrjdkiboZ6eyQpfD68O
         RgP/5pCBLNqjIIz2fHEv/lj1YfdWLHUVDpf0GRx/t13RxKjYUtCI4SYuXNiuk5mf+530
         VGVrtEtdwFqP06xoUjPFccVUFTBRQXa7yZCt2g3Qvzoq05xmOhi9uwEc5P/0mBLuxgoD
         JZAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926277; x=1797531077;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iVbolK3bCJmlT29HVLY22642p2gqaD7+PHXVKOJYObY=;
        b=MpB8NlL8hlbMyESgZVX99Ty1fdq78y3fryfP6Z66clTzqlkb8B3oIYbEqLEWinClyp
         VHXWHfta6vdgysCzFQqVKHGz6CUKhmlbG3zpgca0c//8qc30xNfdaVFS/PbEmtHS4NYK
         eFjQ/DyHktLjG/c8j4cSVv3g4OZwy0giUTax+AMbOrEKUap156qaUZr+CppF0E3/5ePE
         Snq8rm8hbt7Q7/aA9WVYVXTh/tK2iE7kfHIxybtJUNMh4zvuqe0IdGuUYJjuyJ4RGQeg
         2E7gdQTrBcL9+WXnwubvpN0K/TSPrRnB/74tkg++rIwUo2r6lUQ9W6IHhosC9MtefBmv
         ERdg==
X-Forwarded-Encrypted: i=1; AL+hErGfGE2bLCWeHMZj3khxBI7+EipOhcaT08zfgwEjvgrgUcJeGwM1kvOtajkrdsAn4S6ub2InyuqYNkPrcqvBfyucRK0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfBqOovq81ljm9hVdtpiy5VTJ4UWVv8PII5/wBLE9BAUhVtw2y
	8J1ZWrU5MNlu+Ymgi6WMuQv2NkJunjebbjNuwaK8RmjjRDMel13Z98TfsaqFN+4XEgvo3JmELWh
	TVw3HT3efg+rJyvuPwx83cA==
X-Received: from wrik5.prod.google.com ([2002:a5d:6d45:0:b0:4de:fe2:1cbc])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:2c13:b0:48e:4300:c70e with SMTP id ffacd0b85a97d-4e33f9d117dmr46290f8f.46.1796926277019;
 Thu, 10 Dec 2026 10:11:17 -0800 (PST)
Date: Thu, 10 Dec 2026 18:05:39 +0000
In-Reply-To: <20261210180542.276431-1-vdonnefort@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210180542.276431-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210180542.276431-2-vdonnefort@google.com>
Subject: [PATCH v3 1/4] ring-buffer: Let the reader spin on head page update
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>, 
	Breno Leitao <leitao@debian.org>, stable@vger.kernel.org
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
 kernel/trace/ring_buffer.c | 76 +++++++++++++++++++++++++++++---------
 1 file changed, 58 insertions(+), 18 deletions(-)

diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index a5a0adc934fa..f2048267e2e8 100644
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
@@ -3842,6 +3853,35 @@ rb_handle_head_page(struct ring_buffer_per_cpu *cpu_buffer,
 			return -1;
 	}
 
+	/*
+	 * If this was the outer most commit, it can now reset HEAD_UPDATE back
+	 * to HEAD, effectively releasing the reader.
+	 */
+	if (type == RB_PAGE_HEAD) {
+		struct buffer_page *prev_page = next_page;
+
+		while (1) {
+			/* Interrupts might have moved the head further */
+			while (!rb_is_head_page(new_head, &prev_page->list)) {
+				prev_page = new_head;
+				rb_inc_page(&new_head);
+				if (RB_WARN_ON(cpu_buffer, prev_page == next_page))
+					return -1;
+			}
+
+			/* Try to release the reader */
+			ret = rb_head_page_set_head(cpu_buffer, new_head, prev_page,
+						    RB_PAGE_HEAD_UPDATE);
+			if (ret == RB_PAGE_HEAD_UPDATE)
+				break;
+			if (ret == RB_PAGE_NORMAL)
+				continue;
+
+			RB_WARN_ON(cpu_buffer, 1);
+			return -1;
+		}
+	}
+
 	return 0;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

