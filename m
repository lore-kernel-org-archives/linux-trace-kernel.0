Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214746;
	b=mkB7loVvyU3zq4BnW2mpimOxu+mRqck4OvYhhReBZigK7nryuPwxCNksOlTqjdNeEbZK
	 uZayJ2LT6YeAXpI161HPaZ6fygi7KYluogP+iBqaguYWj4LTeP3rRKFZtSpP/ADEksTMD
	 OExwGYhc9hJsVN2+0uL087X7M03x3dWEp7MA27XBMFki3o78HFKDJvNfjdzid7dfPVdwY
	 FFS7vao00YXD8JPdy2at0TTx0lbrGuGTNAgKh24iy9c/sGWaUwSyQpiEBvDqfxFElKtkq
	 IMDY8mJijxLtjWPJkdgcjD80rEO1UkMbjz7HtHpfDL2pERk0GSSMP+Is1BIKS9+RV1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214746;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eJXuNxyz+AkcSVE0AYZRJfzJYLQmTtpbzVA1zLWK0LU=;
	b=e0sKq1NnboVS4FgP/IhXkZYZLEjmMwCGx36syy/YLqwCtZAHBUfqRKtPKtxPjrvj1lLN
	 bUJbt0qKdHHq2zaBnR7WfdsR335VK09A4Fg2orvqoT41XjjRCSVMgcVzJEQ9v1rY2CE8q
	 NuZkwzSqCLj72OREbT9cPqC/ynoe04Ja6RD+kznDk8HYHu122rBJ6zMTvJ/UdZswD29fG
	 L7Q9zxd9t6/AVwvp9VKZr1Li7PCDWkV2LOxtbMY7dDgbAp8p/CCIaEtYmmXReGOfGXGC+
	 6s9pNyimYjLTau+H13q6SG7bqwBHAvDT6BuJq9zHQ7d3lzgwLW99yGrA4Z1oW5ZowdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NnT0QJRk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F35606A322;
	Wed,  2 Dec 2026 12:32:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NnT0QJRk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B5BC1F000C1;
	Wed,  2 Dec 2026 12:32:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796214745;
	bh=eJXuNxyz+AkcSVE0AYZRJfzJYLQmTtpbzVA1zLWK0LU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NnT0QJRkdVBnLbDDxITWN+uUHR8sAgsxYgNcd275F4gIKA5v1VXEild/GR1DNIKd0
	 Y7pyeyQ380Z7DBkAKcpHNnvrBFyhJOq699jdk2BJa+enJlS14639HD1043zda5POoP
	 ePaS6hkQHKrsb6xRRLbOv3GKggbz36LttfEVCE/vN6Wqvz2saSxZ0YMz8UWXikK1Ej
	 1l9IqFMbh5lQo0I+PczeanEW1E9R8eK7JElBzZHavSZTuLADiF84KlBUtFcqCffDqO
	 Alg0VNaCB7o3Bj8V/cDo1oSRet8+DKbqVJWiqUsOri4kpYXyevvMTX819hLfGpJWm5
	 aA6MPBheRRWyQ==
From: Jiri Olsa <jolsa@kernel.org>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	x86@kernel.org,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>,
	Alan Maguire <almagui@kernel.org>
Subject: [PATCH RFC bpf-next 10/31] bpf: Add fdinfo support for kprobe multi inlined functions
Date: Wed,  2 Dec 2026 13:30:14 +0100
Message-ID: <20261202123035.10335-11-jolsa@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202123035.10335-1-jolsa@kernel.org>
References: <20261202123035.10335-1-jolsa@kernel.org>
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

Display the number of registered inlined instances in link's fdinfo
as kprobe_inline_cnt and the number of skipped ones (the ones that
failed to register) as kprobe_inline_skipped.

Add the missed count of the inlined instances kprobes to the missed
value in the fdinfo.

Signed-off-by: Jiri Olsa <jolsa@kernel.org>
---
 kernel/trace/bpf_trace.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 2151ae84b18f..a3ac65f2e00c 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -2629,9 +2629,13 @@ static void bpf_kprobe_multi_show_fdinfo(const struct bpf_link *link,
 
 	seq_printf(seq,
 		   "kprobe_cnt:\t%u\n"
+		   "kprobe_inline_cnt:\t%u\n"
+		   "kprobe_inline_skipped:\t%u\n"
 		   "missed:\t%lu\n",
 		   kmulti_link->cnt,
-		   kmulti_link->fp.nmissed);
+		   kmulti_link->inlines.cnt,
+		   kmulti_link->inlines.sites_cnt - kmulti_link->inlines.cnt,
+		   kmulti_link->fp.nmissed + inline_sites_missed(&kmulti_link->inlines));
 
 	seq_printf(seq, "%s\t %s\n", "cookie", "func");
 	for (int i = 0; i < kmulti_link->cnt; i++) {
-- 
2.56.1

