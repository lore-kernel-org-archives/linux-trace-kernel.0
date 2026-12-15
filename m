Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371924;
	b=yqtKjC7kAiIRuQmkECsMGkCAWHjMOJSfg62CQGGZtNhM71pIl9DkP9ciI1+8vQlzH18F
	 oq8ewNZ9Pl9XX+vCbCq6ZKrGGlzX8F+G+mSntpqKzylVg810ug4f/IZBv/BwgpP5chQfn
	 lkhh1rT7u8uH58ABJCet77wUMGxDObaRwqh3FWGOh3L8kyNsKrhNlmFsSZfigTF+wgrYN
	 FJMIiIwbwkSF228Xzo09rwWfkYl8rXYAIssojbxRpec5qdSfZgBqW4q9oBQreq8mZkECG
	 F3bXOsAqAlRAfOcTsewCAtCkpVeiyIcqT5dkDrdlvbqYdkCX1l2Djx9obQjunuO28ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D+faNRwxXbtBrLqiOJJUandcYXKmQvetBd0QcIa06Dk=;
	b=l4rAmNEoDLW2gO4hIt5ZRNGcosEtC8o0bQe/cCWXYVJVHAdbrIRlxMqPLJSTfuz9Nk0D
	 MrCe74HnRV1OwpY3FJufDUYcob4g+rG22KBlbxOqPoIWe+wV5j7TB+pl4LMzC3BvgzNpV
	 K6/EHqyc1n9Vrr/JW/ZfzV/JJIsesHx/D0Jbw+Cng7zb4yvq7l6pd09TX80khBnRvckz4
	 Pwub1jCdBhIKoGV4GDFwicDNaSMWKQ30Tq8mpqfho3coiadZoDocsuCJzzKdfe/GZ+mG8
	 mTl+p6lQ5j5sSRLC+0qsRHbOeD9k1LNoptdyPntB1X8nDZAGw+5/qp/RHmX1jA9k8dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gtIqNcoD;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E356D606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E356D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gtIqNcoD
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3afe9073bc3so11342731fa.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:58:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797371922; x=1797976722; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+faNRwxXbtBrLqiOJJUandcYXKmQvetBd0QcIa06Dk=;
        b=gtIqNcoD2pXfpYtCL/6zoqTAC2iGyYIM3nmZ9FyBubKmepJjFa55Ioe9PUv1FKi9o2
         aEza0H2qsmx/+XIF1/BrUn63nVz/7o90EANFJwmuoB/9nTPS6UlWi1EEzdOni8V6uV1w
         k74t8tneGlTSEm2cMSdlf4nuGBeLJEJ1VAdiaU3NYn4DM/HU8vnWF6b57L54q3B/NgWQ
         Qq4ORKwsdc5j7OwWT8TWmFsNyH5KjnMrmZ7AdmBEoRa7Uz5PMjlIyo60Wn/Nt4TxigcR
         m/bn0+LlHvvIfm/CZ5L88hLEKBX9e7ebBu4sOYOkV6Ffi552PXxHEIWb4LlWMwVsK/yw
         9dWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371922; x=1797976722;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+faNRwxXbtBrLqiOJJUandcYXKmQvetBd0QcIa06Dk=;
        b=zjVffg4jCepyTln58Id/nmfxfGXGrVGphwCsjjDyggtESBZWrnY9Na9NUNpqcO4FM3
         bbu3ZEc1nNa5CALczYPa9hSBXwOOFHSI3ne0imlshmgWc+7+qGuNdLbNePVGtpNrM9VA
         HlhoDvtGGzaR64TYZi80dEvqFfx9fKtlz/WCdPLSuPV2auZVl2OimcUof4vL1f5B1ifJ
         hVlS8RBVbCV8pgBfX4zyrOP4Z/vCK4fZ3qPXF3hFyg+4Wj63fkTyX+ilSTWhro83wDdv
         RGQOwLWQh0in73XVn7R8VCLBVzmgRcTjeBQ9e8xV6TVT46uTQKlNAZj7UDgg80vXRhfM
         54xw==
X-Forwarded-Encrypted: i=1; AL+hErFiKg0s7pQbaCqjyvcRyfJjeQjHOTQzFyuHo5lz3zsciQsAyB1ucajqadIyHZKK8+mMyl3GY7ahQcCa8kE1h1HtQOk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeKFLZVU9kRZmVUIuh88+GY3GOG4EeLIQTvEpos44BvVNyZ++s
	OFiFZGvwK3aRSGvHVr39uB3UTZpl7asjL3lrS4AcB2lH5YXZeaPIu+OZ
X-Gm-Gg: AZFdTZfBuxAZdEUILwa/w0oFTI4UvNTS42kpF13wzoXvBUMLuyRz98WfNL0ljgXFAJz
	PfC77iv9Lp0PcS2y8ALHckCUlfqYXsnj5BqZd40xtAWfPQr9ATVb+DcPRtSoFPF9FOYk80cY8PK
	L3V94j9oE14Ymd9GLfXvI6TKQwqAUNTNWW/d9TIfvhYe2NRG9y41qqPy10BJ22fNmRGUNd13GRF
	I1ZwOB3G7hdlCIU61qBQ1GWbe8uw3JVcbkvxJjd0eq3Qsd960yvOOfxPqzk/IYJWV99u5lbk/Oj
	Pp9obrKEv1TxnsmEYeMOBoR7btWTf9RA/ZJW6s5SiDf9ZYcFq9U7DNVKOcMaekwnyqvUMFYs0uH
	s9fVSTyJfrLvEhkVsIJSnCpRtMvx+fmg9MQKlWAUMIMgTO1zN899SEPyAOS5YN4GV2RFcVST2KN
	ElT5K7XxHy1y9It2Qf/c5cdsRywxN+yATgy6MwEGpjbGQcnMpq7PwXF26MGPBpVkj1l6B0KOE5u
	y7Sx+DArv4qMNd+owfZLMGqi05N+kJRAMwLtWtXImzireALceFW2Bh5p05GVAdT2buC4Rl7Jfoo
	C0Ow2HglBkA9v3xGNJOheLMiozluY4FraUaLLjpuRlmuLjHcaURVUWdM/XYeG2GBo1Gnx2PwgVO
	hF6WjUBEXxgDd9EBaIx3v3g==
X-Received: by 2002:a05:651c:2103:b0:3b0:3d29:b7d0 with SMTP id 38308e7fff4ca-3ba07bdb7f2mr220851fa.9.1797371921880;
        Tue, 15 Dec 2026 13:58:41 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9def7e4c7sm1245611fa.36.2026.12.15.13.58.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 13:58:41 -0800 (PST)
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
Subject: [PATCH bpf-next 0/3] bpf: Remove uprobe_multi breakpoints from forked children
Date: Tue, 15 Dec 2026 22:58:32 +0100
Message-ID: <20261215215837.43356-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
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

A uprobe_multi link with a pid installs its breakpoints in the target,
and children the target forks inherit them. The program never runs in
those children, but every hit still traps. Patch 2 has the child remove
them at its first hit, as perf does. Jiri suggested this in [1].

That only works if the pid filter accepts the target's own mm, and it
doesn't once the thread group leader has exited. The target then gets no
new breakpoints, and with patch 2 alone it would also remove the ones it
has. Patch 1 fixes the filter, as Oleg suggested in [2]. It's a fix on
its own, and patch 2 depends on it.

Patch 3 adds a test for each. Both fail on bpf-next.

Links with only return probes still trap in forked children. They have
no entry handler to return UPROBE_HANDLER_REMOVE from, and giving them
one would make them sessions in handler_chain().

A forked child calling the probed function 100000 times, on an arm64 VM:

  bpf-next      75481 us
  this series     188 us

[1] https://lore.kernel.org/all/ahNzlAfUnymDDGOR@krava/
[2] https://lore.kernel.org/all/20240827104052.GD30765@redhat.com/

Odin Bjerke (3):
  bpf: Fix uprobe_multi pid filter once the thread group leader exits
  bpf: Remove inherited uprobe_multi breakpoints outside the target
  selftests/bpf: Add uprobe_multi pid filter tests for fork and leader
    exit

 kernel/trace/bpf_trace.c                      |  27 +++-
 .../bpf/prog_tests/uprobe_multi_test.c        | 145 ++++++++++++++++++
 2 files changed, 171 insertions(+), 1 deletion(-)


base-commit: cadbaaefcdbca2eaa437ea4b3b94bc821d146690
-- 
2.50.1 (Apple Git-155)

