Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371927;
	b=S4EdbuvJTr3cbNWsaP6+zkJXJlcjIADI6qiT4fUtpNBKUWJsmgng+xRRqxS1WGIQw0wQ
	 L1KGoim8PLZlkOq8I99sXjiyMiNH/Fqeqc2ML2J5U5apDi2UO9lL3WnhJ6yRYvfhdDBL2
	 hHtBI1LJoqM/A1Fsz+jTpnRweyGszevxPSsWdX1eW7jUwS4Gd+mASuYxA8dL3QA8EBuzg
	 udNmdOjMCn6xS6mwgmRztQoAngGae+W46RIs1wrdKlfzcO2Ux/b0JpYbIMdZ4evj+A2Hk
	 LDcAUnucDmHFPOrUH0jwqP0yhR1knTxthf12x90goCbu9PKYMhiZkeMOXVZ/Cq6qgaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XzHKWIcuj6/J7ccSBD297C2goJvU5PhH7a+pt+fvPyE=;
	b=qP8e0jxtQFo5bIT0plTMpAiqpBHVKcI1MIlfhvYd0rs+sL/gAsd544f+CToXwbZyEw/f
	 +1GO2rMQl1oy03U81erTpfzyhP0dwWAtVMDyJtZj6LUSNsvuoa3qR6Xs1F1puJn/v01xh
	 y3toFPwzGeujh+nIrwttDNiB6F1YAdBJdjo997KwdDJCExUGnz44/CcsjDWkqpKcnLGwy
	 FtGydwF7m3zCXBnCSH3Yxx5eQRswg1Kjo34VuHfAViGZoMNC4MjkkqNGbzSZpcTT8WRre
	 i3P7CdgxvoXsxvEiaA6SMLPeqZac1l6Bf9SBnoGg6DrmDEJCK7Mq7/vib6wsCrtgI5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ALMHJh0m;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8771F606A327
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8771F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ALMHJh0m
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b471f641e1so15101451fa.1
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:58:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797371925; x=1797976725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XzHKWIcuj6/J7ccSBD297C2goJvU5PhH7a+pt+fvPyE=;
        b=ALMHJh0mbmn1OZq2B2MDh0217Sq8iIJ1FJhpJT1KYOUJX/E200HbrpROKAN1vbx7rG
         0Cws18WFwaDcjwwjzBAQtPpVAwJ1jAIoaMVBUYWtAIbwTQBkZ2rieEPTf2k9ndj2Vxvd
         cJjO1WyH/7bypYcHD45NW/tcUsB11qKqU9eJHpVjDj6NShHIkRao22gUpODeQHtdgSl2
         aEi5jvEx6a69UNIZX9CFTQdICsKQll3tCsWBdwYR083BKjEdvj1tvpRJX4+pGwiYqfyD
         x+t/D1WYNCTPhMc6/npu9dKvspqtXqxXRKwNsw7kvI+Gbrs9IaxiCcysetgkPhfsyO6+
         fkBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371925; x=1797976725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XzHKWIcuj6/J7ccSBD297C2goJvU5PhH7a+pt+fvPyE=;
        b=kafhIic7FN/wzM8SadGe50XJIHaizSK9xLdqD7qzMjgTjtXvGwoZX/VLNUksJL1Mnw
         W0WJqHRGuyKZzmuOrOfyQMzvmFSZHOUryWvLnf91ynisC/80QZSjXFmNTUZwVsEJV3e3
         uY9A1u2LTJt/u2Kuut2toZoxWw/KNqFbD60u99krdU3Q77cKEzRWwGnUX0DyS0UB1v7t
         q6823j0vOiY4qCCTd3tGOikWogt1J/iRhRBdTTU69cDzZclqdmaZmfTg/f5xwJfeJ+iX
         t9WQtwNEua2XlKLOqRvETXM0lBHW0jj4gggfasesLUppOp8o12LJ9UFP2q+tHcnjpYwE
         7bZA==
X-Forwarded-Encrypted: i=1; AL+hErFuVubZ4IiV1VckMSvzhAwC0rSP6sVPho97sLYZzECJ8fLkErf0zorInngTZJxBmiB9jWT4QBh+JSh+O4/lp1ioeqE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG958m+9w74JFUgv2P9VphaChsOFEC0CyO+GCG5iXteEZBQF4KB
	RoC4Sl2tjy9Y/WgUbjGfeUSFfH5Fz1fvpcQeYWto4ZjI/c2vQr8/47PG
X-Gm-Gg: AZFdTZdkV47ReHjlyjpcpcQAIhdk0lF38+i3w7oXR79w89T35m2KYdyyjXzFZL2htkO
	LNuzpv/OLdZT3Auh+ylgSYaCMBIDpNc6HmNw8Y/8F2hOljlpX5pjdPsqJA3Mtl5lfTZmugsrvRJ
	0+P7cySsCpm5Kak64de5RAWs0G7I65zRpnaOCvk5qLkBIFtrsqUHEzNq9S2Gc5E/iMfhXwZQIDu
	rH2JI4yHzhb4UNphf2x6SY66Cv/miS+d5XIHpAILuHj4PiqKRAyjZ3iYBtiTW+KtCUXvAUHpObf
	6NF+P7h4exRw+FLMjfAGmPXjSBi3Z61oD7Lsoszi6rlRMRTWvTJw6OrZdtsddZuqJI+z3RL7zA+
	yL/JUBofdI7DJDwG5WgLF3Y6BeBBxxtakEP1fbCXnaOQoy663t1vtGRW5jVvcqA9iagX8akqAfv
	X/Wyd3lCJaZNHCNl5lIcNaTaag4yvIqZ5pTfvpKdccfJrHe6Tbw0HZhHc8mUsJ+bgJ4BJaXNOMX
	JDefLw1kru7qfO56hA1aRqc1i4q21WTHIQVnbY7PUlKSLbdoTjYKbeGYDRoRi2F0ADGBqsCpNhf
	zyL3xPw63JEY2kbI5zxBgnZRPacB6LvQJzyNx0UppbozjeURj5BbUV4PP28ScIQ1tRETuDGdTjC
	PKAt+mEwZCp6NgTJoEvVwWLlL0McrZdN5SKYAnrDB3U4=
X-Received: by 2002:a05:651c:902:b0:3b0:318e:2c92 with SMTP id 38308e7fff4ca-3ba052869b9mr346371fa.3.1797371924369;
        Tue, 15 Dec 2026 13:58:44 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9def7e4c7sm1245611fa.36.2026.12.15.13.58.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 13:58:44 -0800 (PST)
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
Subject: [PATCH bpf-next 1/3] bpf: Fix uprobe_multi pid filter once the thread group leader exits
Date: Tue, 15 Dec 2026 22:58:33 +0100
Message-ID: <20261215215837.43356-2-od.bjerke@gmail.com>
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

Since commit 46ba0e49b642 ("bpf: fix multi-uprobe PID filtering logic"),
uprobe_multi_link_filter() accepts an mm only if it's that of
link->task, the thread group leader. The leader can exit before the rest
of the process, for example when main() calls pthread_exit(), or when
another thread calls execve(). Its ->mm is NULL from then on, so the
filter rejects the target's mm too, and the target gets no new
breakpoints, whether on attach or in new mappings.

Compare with the mm of the first thread that still has one, as Oleg
suggested in [1].

[1] https://lore.kernel.org/all/20240827104052.GD30765@redhat.com/

Fixes: 46ba0e49b642 ("bpf: fix multi-uprobe PID filtering logic")
Suggested-by: Oleg Nesterov <oleg@redhat.com>
Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>
---

Notes:
    Oleg's sketch in [1] declares mm inside the loop, shadowing the
    parameter, so it compares t->mm with itself. Hence t_mm.

 kernel/trace/bpf_trace.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 2031c3727320..a098307c63e1 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -3195,9 +3195,26 @@ static bool
 uprobe_multi_link_filter(struct uprobe_consumer *con, struct mm_struct *mm)
 {
 	struct bpf_uprobe *uprobe;
+	struct task_struct *t;
+	bool ret = false;
 
 	uprobe = container_of(con, struct bpf_uprobe, consumer);
-	return uprobe->link->task->mm == mm;
+
+	/*
+	 * link->task is the leader, which can exit before the rest of the
+	 * process does. Its ->mm is gone then, so take the first one left.
+	 */
+	rcu_read_lock();
+	for_each_thread(uprobe->link->task, t) {
+		struct mm_struct *t_mm = READ_ONCE(t->mm);
+
+		if (t_mm) {
+			ret = t_mm == mm;
+			break;
+		}
+	}
+	rcu_read_unlock();
+	return ret;
 }
 
 static int
-- 
2.50.1 (Apple Git-155)

