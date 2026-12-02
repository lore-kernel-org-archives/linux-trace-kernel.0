Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214848;
	b=nLWQmIOeqmj+M68myLthv3KFq69oCgf4gTsWhXrTWsEUl1wIkWNniT1hLLQ4B8ko4eIh
	 /8sfm1v7C7/ftI8y1RkopxSDhYSUXbxWm0A1N6E0ggyIntmRO3X7L+tOuuAm08LePsLrD
	 ms68RTqA9kSvrazquBOyED4QHOyBjnl2Xxn4AF+bNf3Z5H2EbaKVPslTpvba2EqNCgVLL
	 1OCkL6WBXNudRTi73B2J/a+mvnMC6Ki3estUn5rCG0J6NRsZPsuh0q2uUCGVbPdcbmOHz
	 6bOiHawJq7JEVo/3opAemD6Mph2nxohd6Zpqsch9k0DQbM5YEICcwkC3PXXVPBuhpVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214848;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Tuo4HSyLm0RBUW9Zn7orHJO/eHXh1HN+vUZbE5016ag=;
	b=M59Jcknk1a/Px7U5Fy9nEflWoe38aaBoUaMJBhx2TOOVwj1ouSVY/XjWeiUtuL6CjnDF
	 C7YUzXMFGML5FvbD9OY4Ecr8XC7d3OkTsPoAq1u4R46+ijgMXwO8X8DsV9lBFYCV355H7
	 HXEAqjxYA3w+OFU+bo8PAv2k/e1385CQeJeRn8BIHhfMCRxONgbgQl3QzOUGrXuhza4mQ
	 2LUsFOdSfXashn/6zGFMhdJeMKcTqMk5m4HndqRpTbROEQ1yXJlZ1TIFiOWEN5vbPM8YK
	 qSQ43Aj0XdNjuT0dMhEdYCpYzCM2dVmKoSjavjtRwf5//0M6CtUcU0O+yWx6CCrkPlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TnAjCCaY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96250606A31A;
	Wed,  2 Dec 2026 12:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TnAjCCaY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 288F91F000C1;
	Wed,  2 Dec 2026 12:34:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796214847;
	bh=Tuo4HSyLm0RBUW9Zn7orHJO/eHXh1HN+vUZbE5016ag=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TnAjCCaYc3YgRab7Ny1h7zwU+IOa8QaeYgblUtssZcsQi65bNeNz0zYJx6XNUUs+H
	 yF7/yf3p8AxMVA4KvzViXQi8csWy4KXOwfjkvRLWYPucloB6lRpfx6fP3xUtzYjVah
	 ghMwEIG11DE3sURqWVmfoee7SGKkHRnoZQzP7R0kA/0a6N7QiTWh3No17NHxOeLFTP
	 CrCvx0IUFEtpGIvKMh89tbkwn9ihgYE4+d5kbil4Exg6A/8tajCeJelLQewx3WqnZ1
	 F7KoYpZ6ZAxgYxRDZtOGLAcfa/erG6Fh7CONax5Dp+NNxpBjI6BWv9NZY7lWr2rdqc
	 LXoBw6Lmch8FA==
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
Subject: [PATCH RFC bpf-next 20/31] libbpf: Print kernel log for failed kprobe multi attach
Date: Wed,  2 Dec 2026 13:30:24 +0100
Message-ID: <20261202123035.10335-21-jolsa@kernel.org>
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

The kernel explains the failure of kprobe multi link attach in the
link_create log, but libbpf does not ask for it, so the user gets
just the error code.

Pass the log buffer to bpf_link_create in
bpf_program__attach_kprobe_multi_opts and print the kernel message
when the attach fails, like:

  libbpf: prog 'test': failed to attach: -ENOENT
  libbpf: prog 'test': Function foo has no entry and no inlined instance.

The log is passed only if kernel supports the syscall common
attributes, so there's no change for older kernels.

Signed-off-by: Jiri Olsa <jolsa@kernel.org>
---
 tools/lib/bpf/libbpf.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 885383def114..cc6898e97337 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -13160,8 +13160,10 @@ bpf_program__attach_kprobe_multi_opts(const struct bpf_program *prog,
 	const unsigned long *addrs;
 	int err, link_fd, prog_fd;
 	bool retprobe, session, unique_match, inlined, inlined_strict;
+	LIBBPF_OPTS(bpf_log_opts, log_opts);
 	const __u64 *cookies;
 	const char **syms;
+	char log_buf[4096];
 	size_t cnt;
 
 	if (!OPTS_VALID(opts, bpf_kprobe_multi_opts))
@@ -13249,6 +13251,13 @@ bpf_program__attach_kprobe_multi_opts(const struct bpf_program *prog,
 	if (inlined_strict)
 		lopts.kprobe_multi.flags |= BPF_F_KPROBE_MULTI_INLINE_STRICT;
 
+	/* Get the reason of the attach failure from kernel if it's supported. */
+	log_buf[0] = '\0';
+	log_opts.buf = log_buf;
+	log_opts.size = sizeof(log_buf);
+	log_opts.level = 1;
+	lopts.log_opts = &log_opts;
+
 	link = calloc(1, sizeof(*link));
 	if (!link) {
 		err = -ENOMEM;
@@ -13269,6 +13278,8 @@ bpf_program__attach_kprobe_multi_opts(const struct bpf_program *prog,
 			err = -ENOENT;
 		pr_warn("prog '%s': failed to attach: %s\n",
 			prog->name, errstr(err));
+		if (log_buf[0])
+			pr_warn("prog '%s': %s\n", prog->name, log_buf);
 		goto error;
 	}
 	link->fd = link_fd;
-- 
2.56.1

