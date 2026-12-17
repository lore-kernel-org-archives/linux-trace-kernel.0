Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472592;
	b=O0c+v3G2l6DThq8tp9tOPKr36GxDEPxQ2/MQy8gnBcHjNYJ/Pu/8LuWumoyvhEDB8Rtj
	 NITtbEsYxucsNjIGlxfd7MYEGJPNlveaIvCsQVD2FcSb31t5sq/7Kq2PuDjWGVzE4nTSy
	 bGzfpOjXCNPd6AKywzkc70MHa8SRxd4kfMghEarAGc3eqD1pZHJZDxGpsG4qGe6v7sFfK
	 Y23dWqBaJhK5Zz+eIfkOz7tdf+QqBF9Oyb9GI5U77UgNFDDWhDY9JFY4GgfobYSUn8sH1
	 SPkcWjXoPPIrUBUL4A6we11PvE1XosyhaZa0TRhomiyS0Dof6Ecp9P6Gl6r9jrrEvgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dNuZ6m7opzx5PnRZA9MWq7XyqIA18KgMZROLer8GrB0=;
	b=gz5cAi166KlcljZyOHHTvJrjsC2YrXZIrxyBLr0EhqjbMDDIKR0ILrdXVhWXdpnLRisW
	 VGftnr7GceynGLpMahR7HYd3rrZV5fMeExhHVyOl5MTOchvehJtAB8hG4o2hJDUM3J5J9
	 hA/qSGZuNPy0Vdxfk8hvxmYmdZou62aTFhdBx9EJTnEeJ4tZO8MbTfRAZL6Vq5bjdqfiR
	 2OdXQrgMKilNcpW4rA87/8akD+scAGvtCHSO+jZrV4RsnagsyEJ0N7o791j6y9cqhdb7T
	 FQ5lPLTd8gJjyZd3trUitoaNWK4NfkUwAgsEqEg3slitjvKvwbkR6FUkTuh6fRkE4qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kjc7TpoN;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D998606A324
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D998606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kjc7TpoN
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so108722e87.2
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797472590; x=1798077390; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNuZ6m7opzx5PnRZA9MWq7XyqIA18KgMZROLer8GrB0=;
        b=Kjc7TpoNCMmAryx4Rbls31oxiQwf27+liPX62eLO/io6frWzEJrZ9RqSz2rp4MyK/D
         7yx6u8y55b4HoJAsggnZXocqwqRWdxeqQcr5It4JekAO1C+EwbI7a6ASgypPwi3YGCyj
         On2qKSRn8uywbP9cLTMgj4+/532yUxauV+/StvpLp+MwvBcWqmUehR0bBG+yFqDgrRGj
         RUuP3Kn6mkHfdRwRNpmbZM8luNAcnAwmd8bC+Pqnuxbva5IVMNLyV02cA3jBHUmh8qnZ
         fNiH3Kug28au649cNSHq12NQfqP3IvyJkjeWbKlVZU47MdX+yhzNzMYx+i2wsXpzcLVM
         SD8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472590; x=1798077390;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dNuZ6m7opzx5PnRZA9MWq7XyqIA18KgMZROLer8GrB0=;
        b=mcah5kaKFcStSS8AT33L9EqUGJyJHf6u+UHIbN9XmtmzMCEWTAr5yZE/MqhOVXdtbq
         9qWG0d5yW+HZ+LJMiHo6HOuiWoqQfHTvo3IAF1emvEmDHR/8+ZYQUM1+qfUmnK+rt8w9
         b5w+BgitnOMZNDuDLYquv2hjrAh8JgYzryWHI1g7RUBRWRk2faiNIXC1+G8DhbZjDoo3
         TqB45OSO3yQEzUN7pBRE+oB3t0e50Vk884r1Z3uF6CjNiBfjJW3Dj+iGIrA1Re9vDapt
         pkJ7Vw5k4oKn71CJzwjLKofubEUS9i7nMZbmBE2sE9yrQ6EqRSPd43eDaBIFuRuUupJZ
         Kh2w==
X-Forwarded-Encrypted: i=1; AL+hErFLTXVYqPUx+Sr8MmONgsx7xn/VTlFlnlzhvETlRubS4w48UthgAJQUFN4drf0pUdEHvMCaE96oR8OrShzKgvfG4vs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGefY1B4DuHhJ2GrOeodug/3g+47t3FazZvF3TumRdeHXLhOldt
	3Vuka3RNTbO17SaEKM7DM82kWGkix9v+ibelo3x/7xN2dV0F2tYeZaLK
X-Gm-Gg: AZFdTZcX0hWKjilpYKEgSJp0OwchBFNtDkF4Hj02M66sS9EQ+os2ZSSFmJ6FGlEdw5E
	m3FfrVuQ5YrNrVUE2wXEHMY/GaTN6KlO1PEdKMSf3DUxqUmSmx6t7xajF3H66mon9TdXjJjzEZM
	Qs/f+rUECZ/fpCUWc1MwXwvAwPmDfCyZCUjARFTQjpw9Z8tmz0X9Ide0TckCd+t29yrHiWF/VXC
	ysPka/KUKSIESMJuuFzt+FIXBztp0MY8vmov35l5dLYvGKiOi+fh1auTvKod9j6HMMLPtZuQJ2A
	FAIjyWLGCZ2tcHA+s+I7y06X+CWDO8HaST+27sDL1HZQ3BODizFAkgEdFPjbg/jbNjCdsyhhht9
	/aJpklspEeXrP1CXzNFKZJqqtqITxA13GdqRYvhZUAi+m7Nru00oFuWvwXafKkSIJPuhPD6Bq0m
	dfXW7jzZMm6togppCYNzUUJRjXz+2tthoyVjfUVWluLmDak5CpmkI3+JkA0024ZqZbsPMhPaTnH
	aS/zCKykVgQTh3EKu44qL0rTXqw02VvJS0S+7BUqCRhBRCj4mFsai3V2M5H0/UigSWLn+USzqRv
	v1d/Cf37QrBYksw+FSnD3pV8bwEliE6A07D9dxFHBbHr+oo879UZ8Ib8o/VXvnnnUgq8/RG7zNt
	DZGiSAsI0Qze1vIyI4PMrgQ==
X-Received: by 2002:ac2:4f16:0:b0:5c3:a326:5e80 with SMTP id 2adb3069b0e04-5c55ac759b6mr105871e87.4.1797472590063;
        Wed, 16 Dec 2026 17:56:30 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040d1f4sm1468166e87.55.2026.12.16.17.56.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 17:56:28 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiri Olsa <jolsa@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Shuah Khan <shuah@kernel.org>,
	KaFai Wan <kafai.wan@linux.dev>
Subject: [PATCH bpf-next v2 3/4] bpf: Remove inherited uprobe_multi breakpoints outside the target
Date: Thu, 17 Dec 2026 02:55:43 +0100
Message-ID: <20261217015555.30191-4-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217015555.30191-1-od.bjerke@gmail.com>
References: <20261217015555.30191-1-od.bjerke@gmail.com>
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

A uprobe_multi link with a pid installs its breakpoints in the target
only, but a child forked from the target inherits them. The program
never runs there, as uprobe_prog_run() checks the thread group, yet the
child traps at each hit for as long as it runs.

Return UPROBE_HANDLER_REMOVE when the filter rejects current->mm,
as Jiri suggested [1] and as perf has done since
commit f42d24a1d20d ("uprobes/perf: Teach trace_uprobe/perf code to
use UPROBE_HANDLER_REMOVE"), so the child removes the breakpoint at its
first hit. Check same_thread_group() first, as uprobe_prog_run() does,
so that hits in the target don't reach the filter.

A vfork() child isn't in the group, but shares the target's mm. The filter
must accept that mm, also once the leader has exited, or the child removes
the target's breakpoint. That relies on the filter fix earlier in this
series.

This leaves return-only links unchanged, as they register no entry
handler.

Suggested-by: Jiri Olsa <jolsa@kernel.org>
Link: https://lore.kernel.org/all/ahNzlAfUnymDDGOR@krava/ # [1]
Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>
---
Sashiko pointed out return-only links on v1 [2]. An entry handler for
them, as suggested, makes them sessions to the uprobes core, so they'd
no longer run on returns whose entry they didn't see. That changes
their semantics, and would belong in a separate patch, as I see it.

[2] https://lore.kernel.org/all/sashiko-outbox-271505@kernel.org/
---
 kernel/trace/bpf_trace.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index f20f5f7c30ba..ff2694a58a85 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -3228,9 +3228,21 @@ uprobe_multi_link_handler(struct uprobe_consumer *con, struct pt_regs *regs,
 			  __u64 *data)
 {
 	struct bpf_uprobe *uprobe;
+	struct task_struct *task;
 	int ret;
 
 	uprobe = container_of(con, struct bpf_uprobe, consumer);
+	task = uprobe->link->task;
+
+	/*
+	 * A child forked from the target inherits the breakpoint, but the
+	 * program never runs there, so have it removed. The target's own
+	 * threads always pass the filter; skip it for them.
+	 */
+	if (task && !same_thread_group(current, task) &&
+	    !uprobe_multi_link_filter(con, current->mm))
+		return UPROBE_HANDLER_REMOVE;
+
 	ret = uprobe_prog_run(uprobe, instruction_pointer(regs), regs, false, data);
 	if (uprobe->session)
 		return ret ? UPROBE_HANDLER_IGNORE : 0;
-- 
2.50.1 (Apple Git-155)

