Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371929;
	b=lVqPXu12n5KWIZp70ICQ+rTdSqj/HY9SSQFyMWM5L7D3K5aAW3neVkJaG/tiELTOhy3X
	 EV1e32SSUDqDzwij0tyRvWo3jaddMMgAxg2uRJzEZUhuSgyNcX2ZuQ6wGgtxtSWsVcZaH
	 TWY1dMKBnGF5aYzUclS2+l5+a64onirefoF2bQoj6SzCUqeDO1nzEvqHY9xS8loyvT8Y2
	 zjIbalDwZRvZNzL4+gfClUyrVZ3ZAmSI7X+fv3d2GBp9JTo15P53DettTY7M2DTaeLCg3
	 +iJ2u+F8muW3osLZDm1j1v2K89X+3zPnEaWhpRiKxMvTwRCr7p/musefaMDkTl/qiiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+gkDwb7PISvepgr9YROxPIbYVdyrD6XmHugiIEPdo8I=;
	b=m37PRRw75exTpw7VddheQaJuoVYgDE/jafFu3yOH23Vvw3/QAMqWIJYUz1r7soH067vU
	 g/4qQN9ZvEqkxFZmZyyHkkw8RpW+hsoXwTQD0wdwu47kn38vgjAvCJ//ZJ2g1HtdwEKA8
	 XwPhhmZs6B+MHGs2wPhn2ESttCPUi17w8Snlbg1Hcpjp+z4aanS9x6v2v66VY7Y+CiEZe
	 +JfI8uEjXUWQhIzeIkgfzPv2cZbO4gPO1vvrbtxII9l5geKEPgA+5jinvIZEuAsxCdw1E
	 NXEMKWgMNCQUyWbcVAZIvpnbCn7KzPuluqsDnDFUyn/ZfkKTN9UWmq8ocH6z4SeOj3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DevcqWJh;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD69606A336
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAD69606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DevcqWJh
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so14078291fa.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797371927; x=1797976727; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+gkDwb7PISvepgr9YROxPIbYVdyrD6XmHugiIEPdo8I=;
        b=DevcqWJhRmBNwt7CH+lKZ/wl7SACvgjT6I1g0amVnl14N22R5p8KEqWuOQ4kFIuE+H
         MsyINam+ZkdJQNXJyQSRItl9RVhtyoLdc6lZS+pg/l8zRYop7QEwyIXFZKlgG2nnOD/0
         V9e2bvgVCP5xcoElbu2YHlqCgmbHNUgsFsrlDrsw7fDjWwm4zqDrdhRy5avOQ9Ad5pjm
         M0i4krWOFKQGMfAeW+OtpiwE0V8nArGSMvj1iYbdev8VBqrjvlEhL8YmJC1o0JXo1Sl2
         qxrxuTrJC6dK/xLtq4KC00OhwxJ3Rs16Vqe3hkRYd2ojS0bOigkIAsnURemmHjEaymj/
         8nIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371927; x=1797976727;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+gkDwb7PISvepgr9YROxPIbYVdyrD6XmHugiIEPdo8I=;
        b=tWRp0Nnxf5AxyNd08mCaVN97hgix9sQY7OsXfYHkjio4R2THjOQiFd8DLRZPmEU+it
         ejQjoj00Yo364rS2TmiXgc206kYrBRz4UyiH6AMpas/RyumAdwqgg3tLQLoRN2AXzBUI
         Slk6xsqr+xujuWDRfTpGQaCo+nPAeK85SBjioNsWxwgEqgtj2aNX/27w21lIXKncw1n3
         EWKGCM6uxWvOGqPUd0JyLSbUSRfMwqm1E6aWFxqzqtETabeXGysp/j/KPR+Gyo88bgOT
         /hd5W9pGOWBdVXpA9nc2efbB0cEutyMd0T6SaBwxS8Kzw/pOrxT0ZN/jkn+YNlzenhqL
         xxWQ==
X-Forwarded-Encrypted: i=1; AL+hErEQrZimniYti2fwzgt1rqs2+H1IEn4Y0bvEKMD43KTu9qhp16y50xToFuvtZaDgumKGaGyvLwSCmzvofeXxPwXGbjI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdx6yb9SMLrU/JPTI7qLtKDSX8KoLDFovnR75GGY6NPse6jLjq
	s7lwpBgqZUHNq6pVG1RB4E9WHaJ26/EWvSbsd6mJDATGbEMsrMWxSRw/
X-Gm-Gg: AZFdTZeO/BpatpRIGJdQrPxqQ9mJLEQzRhFAE7nz7Sr99x15/suVGQRwnQofDxPPXWZ
	xfgMR4Q3DYyHp80BacyBl0MUaj4m4iQ3jGZbbbsq3iVuRK6A2755oL+Pwx2Tno+q0sBDv/bVp8/
	GmTdHXc37mjxaxeGE0CVRkXjJ30bb7unkx0UYbSlQsw+RfBtH+pIa3cTc/R54t3NdrBCRGBRO35
	84gCIXEQdaOatb2gH86m2OCZFILI09SdBx6pTZtG/UY5st+KjU56xIw2i7WaMRYCsPO5Y9X9bRA
	GrVXxLiEwt2W8lM0Eo3OV3/4yFB1yaHfbm9x+RjQJ7RAIcQkAPx9OTVC0gg4lfj9incITdfhz3c
	DltZgp1e+JMznO8l7r/Bk2AK7trgeHveC5gBUOp9E7Urh2n0otEHzIFdHOuOKaMr0bDn/DjsKBQ
	SLov8UMGE4dathgvX/nAXAYwXWqo7iIBRwLZBqBmUVrW+CdctJYoPBZNTpINxcNJ/u38iJul6Yy
	X5I4WqvtMr/VwPrrqJLkvAestMWvaaINZuT4/Iuggv53GtppGmEZQtrGvYT0MVQZhkYLBQfZdVT
	8QRqqWRxw+zPOJ6+HQN6qswRFM0e/ayMEjXGnlC+h3AJy4Xis/qCIvL62UVqmPiI+MSRH+Vr6b+
	ZjPTM7/uCsSLlAdu+xyO7IA==
X-Received: by 2002:a05:6512:838b:b0:5b8:9ee1:10fd with SMTP id 2adb3069b0e04-5c54bee07c7mr105657e87.32.1797371926888;
        Tue, 15 Dec 2026 13:58:46 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9def7e4c7sm1245611fa.36.2026.12.15.13.58.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 13:58:45 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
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
	Ihor Solodrai <ihor.solodrai@linux.dev>
Subject: [PATCH bpf-next 2/3] bpf: Remove inherited uprobe_multi breakpoints outside the target
Date: Tue, 15 Dec 2026 22:58:34 +0100
Message-ID: <20261215215837.43356-3-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215215837.43356-1-od.bjerke@gmail.com>
References: <20261215215837.43356-1-od.bjerke@gmail.com>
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
never runs in the child, as uprobe_prog_run() checks the thread group,
yet the child traps at every hit for as long as it runs.

UPROBE_HANDLER_REMOVE exists for this, and perf has returned it when its
filter rejects current->mm since commit f42d24a1d20d ("uprobes/perf:
Teach trace_uprobe/perf code to use UPROBE_HANDLER_REMOVE"). Do the
same, so the child removes the breakpoint at its first hit, unless
another consumer still wants it. Programs see no difference, as they
never ran in the child.

The target must keep its breakpoints, so this relies on the filter
accepting its mm, which the previous patch fixes for when the thread
group leader has exited. A vfork() child shares that mm, and keeps the
breakpoint too.

The filter now also runs at each hit in the target. That's one
iteration under rcu_read_lock(), unless the leader has exited.

Suggested-by: Jiri Olsa <jolsa@kernel.org>
Link: https://lore.kernel.org/all/ahNzlAfUnymDDGOR@krava/
Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>
---
 kernel/trace/bpf_trace.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index a098307c63e1..1cf56dce128e 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -3225,6 +3225,14 @@ uprobe_multi_link_handler(struct uprobe_consumer *con, struct pt_regs *regs,
 	int ret;
 
 	uprobe = container_of(con, struct bpf_uprobe, consumer);
+	/*
+	 * A child forked from the target inherits the breakpoint, but the
+	 * program never runs there. It's a pointless trap, and we should
+	 * have it removed.
+	 */
+	if (uprobe->link->task && !uprobe_multi_link_filter(con, current->mm))
+		return UPROBE_HANDLER_REMOVE;
+
 	ret = uprobe_prog_run(uprobe, instruction_pointer(regs), regs, false, data);
 	if (uprobe->session)
 		return ret ? UPROBE_HANDLER_IGNORE : 0;
-- 
2.50.1 (Apple Git-155)

