Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225927;
	b=cJM3brK8YFI4NetJHy0+an0zCTMnrlWqHpE07P11p9kCHQTwfQhzRv5zGlsjRYWjEhjE
	 tTZYwydQVlffJ2bu1jd81E2Yac1h4y1S+vnal0rYlPIHJ8+bmx648sk2XL1tnC5+Ii02T
	 K3D0un3RprrYqDLD9tnvjAiqdcVhQGf9OV51LQRqOJXesgyDX9G2ocqYmnid2zkDH3IWs
	 3+aaDkNK9OCy5NifCDVZ+ISY9+iI4+FKCjFx7Qn7HusAFTeYasngRdO7H/Oml4870NiIc
	 hcNlujM1zNYHg5q6xOj84jXv85wpaRc7tYaLWPtsW9XCpr60Wg1UFnZUheoFcz5NNhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225927;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fostsS8RWajumsOqEfAt9k6wsMmtU9XAcCGcD7z4Dt0=;
	b=pgrBbVFoq0sRzesSmhbUHaVZNAePSBNEZG0YnXTMradEWegnmmwb/THHcrKAybBLgkb9
	 v10fNHM/rlTuKkFyfGMagJZndw5BC0kY/3YQopI9KN2HZGr2eGQKjxUSd13W5wlvCbgX+
	 3W1mnGfyVUUk4JdVhN4D9tRTY0zF0DuQOFdDxhc/rTuXepunzSG0YsZ8aRkIJH8mDoR5Q
	 VlHMBOPNEB1g155EuBqZWHHAJFdf4O7kW/WrYSZ0e2g0v57avo9QoRr3uXL6zCX1A/143
	 FI5uUhkzNG2Bgo2XqKmXv2ecKxLB97yTMz/Kfvka/uxzTuLCTUD2Hiz3TOSqQYDx3eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Dc+1ey46;
	arc=none smtp.remote-ip=95.215.58.40
Received: from mta1.migadu.com (out-40.mta1.migadu.com [95.215.58.40])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC0A4606A683
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC0A4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Dc+1ey46
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Rixp4i8VGXrqRuN6maU4Px5ONTi0DXwMur0osUJeAbE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796225925; v=1; x=1796830725;
 b=Dc+1ey46nIOh9cugxsksAWb519o+6B9xQmGA2lrRIuS/l8XX51PhAMWrQuW/8/fBuVnjTYR9
 4aul48nc+lDNWZqSFXFwZQNdhYDbNmJtbZ/tx84WVtjDlnES1Z2GEmyL1Y3NO3aHoJMnfN5zV1e
 dYk53P3Am9RFRha9kmDN979I=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f4ad8306cf21f47e;
	Wed, 02 Dec 2026 15:38:44 +0000
X-Mizu-Trace-ID: f4ad8306cf21f47e
X-Migadu-Flow: FLOW_OUT
From: Leon Hwang <leon.hwang@linux.dev>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Shuah Khan <shuah@kernel.org>,
	Leon Hwang <leon.hwang@linux.dev>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 4/4] selftests/bpf: Test perf event and multi-probe link creation logs
Date: Wed,  2 Dec 2026 23:37:39 +0800
Message-ID: <20261202153739.57959-5-leon.hwang@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202153739.57959-1-leon.hwang@linux.dev>
References: <20261202153739.57959-1-leon.hwang@linux.dev>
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

Check the link creation log for a perf event program with an invalid
target fd and a tracepoint program targeting a software perf event.

Exercise kprobe multi attachment without symbols or addresses and
uprobe multi attachment without a path. Check the errno, diagnostic
text and reported log size for each failure.

Signed-off-by: Leon Hwang <leon.hwang@linux.dev>
---
 .../selftests/bpf/prog_tests/link_log.c       | 46 ++++++++++++++++---
 1 file changed, 39 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/link_log.c b/tools/testing/selftests/bpf/prog_tests/link_log.c
index 8a05d6c48d9b..73a5e876ea2b 100644
--- a/tools/testing/selftests/bpf/prog_tests/link_log.c
+++ b/tools/testing/selftests/bpf/prog_tests/link_log.c
@@ -21,6 +21,15 @@ static const struct link_log_case {
 	  { .iter.len = sizeof(union bpf_iter_link_info) }, -EINVAL, "iter_info_len" },
 	{ "cgroup", BPF_PROG_TYPE_CGROUP_SKB, BPF_CGROUP_INET_EGRESS, NULL,
 	  { .cgroup.expected_revision = 2 }, -ESTALE, "revision" },
+	{ "perf_event", BPF_PROG_TYPE_PERF_EVENT, BPF_PERF_EVENT, NULL,
+	  {}, -EBADF, "Invalid target_fd" },
+	{ "tracepoint", BPF_PROG_TYPE_TRACEPOINT, BPF_PERF_EVENT, NULL,
+	  {}, -EINVAL, "Prog type must be BPF_PROG_TYPE_PERF_EVENT" },
+	{ "kprobe_multi", BPF_PROG_TYPE_KPROBE, BPF_TRACE_KPROBE_MULTI, NULL,
+	  { .kprobe_multi.cnt = 1 }, -EINVAL, "Exactly one of kprobe_multi.addrs" },
+	{ "uprobe_multi", BPF_PROG_TYPE_KPROBE, BPF_TRACE_UPROBE_MULTI, NULL,
+	  { .uprobe_multi = { .cnt = 1, .offsets = (const unsigned long[]){ 0 } } },
+	  -EINVAL, "uprobe_multi.path must be set" },
 };
 
 static void run_test(const struct link_log_case *test)
@@ -30,7 +39,8 @@ static void run_test(const struct link_log_case *test)
 		BPF_EXIT_INSN(),
 	};
 	struct bpf_link_create_opts opts = test->opts;
-	int prog_fd, fd, btf_id, cg = -1;
+	int prog_fd, fd, btf_id, target_fd;
+	bool close_target_fd = false;
 	LIBBPF_OPTS(bpf_prog_load_opts, load_opts,
 		    .expected_attach_type = test->attach_type,
 	);
@@ -53,15 +63,37 @@ static void run_test(const struct link_log_case *test)
 	if (!ASSERT_OK_FD(prog_fd, "bpf_prog_load"))
 		return;
 
-	if (test->type == BPF_PROG_TYPE_CGROUP_SKB) {
-		cg = test__join_cgroup("/link_log");
-		if (!ASSERT_OK_FD(cg, "join_cgroup"))
+	switch (test->type) {
+	case BPF_PROG_TYPE_CGROUP_SKB:
+		target_fd = test__join_cgroup("/link_log");
+		if (!ASSERT_OK_FD(target_fd, "join_cgroup"))
 			goto out;
+		close_target_fd = true;
+		break;
+	case BPF_PROG_TYPE_TRACEPOINT: {
+		struct perf_event_attr attr = {
+			.type = PERF_TYPE_SOFTWARE,
+			.config = PERF_COUNT_SW_DUMMY,
+			.size = sizeof(attr),
+		};
+
+		target_fd = syscall(__NR_perf_event_open, &attr, 0, -1, -1, PERF_FLAG_FD_CLOEXEC);
+		if (!ASSERT_OK_FD(target_fd, "perf_event_open"))
+			goto out;
+		close_target_fd = true;
+		break;
+	}
+	case BPF_PROG_TYPE_PERF_EVENT:
+		target_fd = -1;
+		break;
+	default:
+		target_fd = 0;
+		break;
 	}
 
 	opts.sz = sizeof(opts);
 	opts.log_opts = &log_opts;
-	fd = bpf_link_create(prog_fd, cg < 0 ? 0 : cg, test->attach_type, &opts);
+	fd = bpf_link_create(prog_fd, target_fd, test->attach_type, &opts);
 	if (fd >= 0)
 		close(fd);
 
@@ -69,8 +101,8 @@ static void run_test(const struct link_log_case *test)
 	ASSERT_HAS_SUBSTR(buf, test->msg, "log");
 	ASSERT_EQ(log_opts.true_size, strlen(buf) + 1, "true_size");
 
-	if (cg >= 0)
-		close(cg);
+	if (close_target_fd)
+		close(target_fd);
 out:
 	close(prog_fd);
 }
-- 
2.55.0

