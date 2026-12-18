Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574056;
	b=L6yMedOLM1DtPxd9nXE9FgOy5Qo9KO3H6d0KHakLHLi5zoWpfQsLN8HOhDTokDXYD4D/
	 DuWP1LvYoIDw+M2ivYIvXz+5Dkk5tqnk8mss860zaQJy/LLdkpzNBKm1v+Owc9uDFW8Nd
	 T3oqDHtQVHqzNEDqeTdFTxp+pupB0ol9LKKxzLPdAVbPofZk/lyeoEleloSahUh2q8d3U
	 ELnWrQvL54rGveGpQG3FJCpcOyLCksVKmvZyFCqsHdmc7yxRy2C6CoGviazn8TCzmHB2e
	 KR4TzC1thCQsdbBgHhZjdQhbC1NDnEunnCrfkxTibuNSmApkvxAIkvkUMiDLVMh3Wig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Iw9Qa4HZEcz5VO5FAbHUgKOij4Zvzz9eCQn3f00IRCE=;
	b=sK4ku/W6YUcTeXnBWPc9Codc2IDS7qui+DLYySlJmjumOWo1QCyyMJ1RvwV/J+oftzPV
	 7p0csPkV/dIdXO4GSQfEOPHBdJuVSxt3392+BPpN4T2MSzMH9mGTRc4FJ+Dw8tZrekWW2
	 /ATw/2kbA1KWLrlgf+odtF3OAjWHnq1e9KYWl3Te46NP64S5L5rwll2yNWmDE1+mEB+qv
	 Jutlttazzr2jC/HLmp2Gh7yMnLYQhh65387cODS2XcetH1opch1y117A/36P3rftz8OWG
	 ir00EoG+0cdl6/KUPScu8DG5MBUU/dLHY6emiYcwkE92v4rSIrHXB4Z4s0sS3la+C5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=afRd7nIY;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124B7606A32C
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 124B7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=afRd7nIY
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b970c6b56eso732221a91.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797574055; x=1798178855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iw9Qa4HZEcz5VO5FAbHUgKOij4Zvzz9eCQn3f00IRCE=;
        b=afRd7nIYY1XqTc5aSlpwqMsO4IeSgY3JIIWpGeTB+eOVLhSgnvWBN3AIt3szus35RL
         M6yxNJpOfbx3E6AeHHas5fw9ylbyLV7NEYK/E2bJqDe65ZDYWyfx5L9hi3URp0/KzqRi
         X6BaLhgRsPa6bUIRdnCzDVotv62LB/4eEdPp43MKcZygDgX7Uo13u0cx8HFuwkrba8He
         NcKzsFu0gz489LkQJ6dZKOUfNl/Bf6tMq5g9H6fv6U8JrvDp730x0JIzT5E660GgJH6i
         99cXu8zDqQdrrjrrozMpbc8Fj2DFzDFMVWo7fXelcph+Nrhh7hW1wXJSKzdw+FPZrKOI
         Fj0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574055; x=1798178855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iw9Qa4HZEcz5VO5FAbHUgKOij4Zvzz9eCQn3f00IRCE=;
        b=SWjcK2/zGEzRC8J5gT2OnO/hfNMxPtr0HhSHgo/BWAtcUBxA9QlRU2MOmqFVK5C3Aw
         aLiJ1xI6plm+gu2jOaKRqnAZb025PMgizIdkC7RBUSpgDIzHvSStgMi6Py/CEfooDMI0
         W378v2XMqFBgH117k8qxYZ7T5n8xbL+ih0/yOz7Tg/1Q2DcxnG6N4gnalAmCORjh7Jqw
         SDldM+Uo0jJSrZ4X78xBLKuna5e8FWBaXoFC1rSfamGCbfP5Vnk1KCj/tBe2c1gT6Xb6
         O+t3u6AFa8TR5WP+tYPEYSIz295YhLWtJJOx6R4Fm86gVkiniS/dHkPoASIFeHmHV9N2
         MW/Q==
X-Forwarded-Encrypted: i=1; AL+hErEi2tI/6aFrpFRWFXxxaKst5lfWtNPcfvXH20urajLRxysz346shyUHVAxLWD54n2RIf9qIekQH37JKneRr2xD8xlA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXmfgCKIFOIggcPEh9+icAn7VIHtUkezK44mKYqXwDrXhEalS4
	la7yWwNpFgVmk0/97fMq87ASsGtBCqQ5arJzJ1ItuVavto6mUwFioAo=
X-Gm-Gg: AZFdTZc5jPpAMxkPAIEmPYM9OxMqgITDcfye1GhLfxmx2UVf8ZWBI+kLvQMAiSFp5H9
	XrzrBeWvQfLORNNvryMegvyd0D+H0kaDi7/C92j8ZosRrVnzdB8gcooy0aqZRzHAZcRp+elkez9
	QDD47J5cjQOsXfWvlRe6xCWyJ9NL2zKhCRaLX4wvuRN0uyLoiI2I+UjOJn+rPsA6vdmszs9iywQ
	NqM3l03EukpBucIccd1lD7EgHazNp/nB9S03eWkItvl51XnGVbMvJ4YXUrt3RsgGJgYldkoo2We
	LyUx0AnYFAbtMWfWbGprrb8ThkiWPDhFQWUFkZTkyMPcwj3MefustPhjco5JtzZ15FArtSlcNEv
	OukxkqNERLcxB4fBuf2/6N5qgKirwJVqJhoxZ3hS0Ll151j0Cu282PMIkzILO8iEpdgqmWp0Ww2
	P9oC62Oww+1xf3Siu9Fhxi5DeE7iaOmmQS+gpyUryE4zENVqObeSuPRUWlDrspASE9IeY/ITp5i
	Hp1tvqqxHnMzBkToeYK7RGHCeTg3BfpOsrzI/AGBE7hL0wVPnTQKKp5AXzV+BdxWMTJXwl6tvnV
	HKRRIaiwYwQKVWLI40oaFbJB2tDuQd6Kg6In97MtVPhz+Ix4O0pZn5nuyWkXKOdKKG0RxtcJ+u+
	g
X-Received: by 2002:a17:90b:540c:b0:3b5:8d10:28b2 with SMTP id 98e67ed59e1d1-3b9702a2156mr2862064a91.44.1797574055199;
        Thu, 17 Dec 2026 22:07:35 -0800 (PST)
Received: from Jinwoo-Park.tailf4dc5a.ts.net ([220.73.47.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e34e1asm19977795a91.2.2026.12.17.22.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:07:34 -0800 (PST)
From: Jinwoo Park <jinwoopark2202@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jinwoo Park <jinwoopark2202@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] tracing/syscalls: Zero the padding of perf syscall event records
Date: Fri, 18 Dec 2026 15:05:58 +0900
Message-Id: <20261218060558.1948-1-jinwoopark2202@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216033348.1971-1-jinwoopark2202@gmail.com>
References: <20261216033348.1971-1-jinwoopark2202@gmail.com>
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

perf_syscall_enter() and perf_syscall_exit() build their record in the
per-CPU buffer returned by perf_trace_buf_alloc(). That buffer is shared
by the perf handlers of all tracepoints and is not cleared between uses:
perf_trace_buf_alloc() only zeroes the trailing u64.

On 64-bit, struct syscall_trace_enter and struct syscall_trace_exit have
a 4 byte hole between 'nr' and the first 8 byte member. Neither handler
writes it, so the record keeps whatever an earlier tracepoint record left
at that offset, for example the upper half of a kernel pointer.

Syscall events are TRACE_EVENT_FL_CAP_ANY, which lets an unprivileged,
task bound event use PERF_SAMPLE_RAW on them, and the raw record is
copied to the ring buffer as is. The stale bytes therefore reach user
space.

Clear the fixed part of the record before filling it in.

The problem was found with the help of an AI coding assistant (Claude)
during a review of the perf tracepoint code and confirmed with a
reproducer. The assistant also drafted this patch and changelog, which I
reviewed and tested.

Fixes: 53cf810b1934 ("tracing: Allow syscall trace events for non privileged users")
Cc: stable@vger.kernel.org
Reviewed-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Jinwoo Park <jinwoopark2202@gmail.com>
---
Changes in v2:
- Drop the obsolete Assisted-by tag and describe the tool use in the
  changelog instead (Masami).
- Add Masami's Reviewed-by.
- No code change.

v1: https://lore.kernel.org/r/20261216033348.1971-1-jinwoopark2202@gmail.com

Notes (not part of the commit message):

Tested on x86-64 with a mainline build from 2026-12-09 (7.4.0-rc6, KASAN):
without the patch a PERF_SAMPLE_RAW sample of syscalls:sys_exit_munmap
taken by an ordinary user (perf_event_paranoid=2) carries non-zero bytes
at offset 12..15 of the record; with the patch they stay zero. The build
is warning-free. kernel/trace/trace_syscalls.c is unchanged up to
741be8d29b7e (2026-12-14). The same behaviour is seen on v6.12.121
(e.g. 0xffff8d67 and 0xffffe01d there), where the fix was not built.

A reproducer exists. It is not posted here; I will send it to the
maintainers separately.

An alternative would be to clear the whole record in
perf_trace_buf_alloc(). I kept the change local to the two events whose
raw data an unprivileged user can read.

 kernel/trace/trace_syscalls.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/kernel/trace/trace_syscalls.c b/kernel/trace/trace_syscalls.c
index d9190fdc030d92..f1adcde8235bc8 100644
--- a/kernel/trace/trace_syscalls.c
+++ b/kernel/trace/trace_syscalls.c
@@ -1485,6 +1485,13 @@ static void perf_syscall_enter(void *ignore, struct pt_regs *regs, long id)
 	if (!rec)
 		return;
 
+	/*
+	 * The per-CPU buffer is shared with every other perf tracepoint
+	 * handler and is not cleared between uses. Clear the fixed part of
+	 * the record so that the padding between ->nr and ->args does not
+	 * hand stale data from an unrelated event to user space.
+	 */
+	memset(rec, 0, sizeof(*rec));
 	rec->nr = syscall_nr;
 	memcpy(&rec->args, args, sizeof(unsigned long) * sys_data->nb_args);
 
@@ -1608,6 +1615,8 @@ static void perf_syscall_exit(void *ignore, struct pt_regs *regs, long ret)
 	if (!rec)
 		return;
 
+	/* See perf_syscall_enter(): do not leak the padding after ->nr */
+	memset(rec, 0, sizeof(*rec));
 	rec->nr = syscall_nr;
 	rec->ret = syscall_get_return_value(current, regs);
 
