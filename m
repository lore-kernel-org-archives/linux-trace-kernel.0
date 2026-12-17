Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472587;
	b=gYZSZCUu2Zpi62Vpi79Msipfu3UgGVdwbi8k9NKKSHcPauVDrs920uRIWzJzD0IU3yU1
	 x3WyrJbKMdV6kMoR/yOmWhr1iyvR6l4OcDNHTrTR+8Zy4NxfanRo6CCNGoIL/zZsvUDJk
	 aiEAH80hNuEfKlWKEsRqExYlsUihkNEjbdfYsdvDM2P8m5MLIqfqgiyXPaWucrYls89rD
	 v5Oe/MtLSsx5DTdABwQ4V/gKFfc2qlFIpoh8FLNPknrJy3yyTNs9kUwo5PL65CJz4+HTa
	 uyxFnOhcaJ0nGbWhXFgFZSiUu4emCLaZ7gVHl8aZF4ODGiHbIH+7Wl6AOjVMdBliZ9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DVvEkSPr0+b1TetJmQsvB5A1/2BV7cfrTF5xkTSveaA=;
	b=GB7B8jmEzVhDeuekTJhNAPY8Dr/W2KTLQMPhk8dRGi1MQKZr7N5rLbOq6yZowCSVyBjD
	 pdCkKBSre4iabMda6hh/wt5BuCLNy+Aewutsa0SBHDzWo/3Vd0z2APWsiyYUv/qVoEakP
	 H2tkDzr3/IrLtA5Qurxfp6fLYDsA+qtdkK+0vB63SYXLuLaL2Xq0/wDtJ2dzBc/sX1WSx
	 i+NP/9y3SCkhXDbOb3ViyXbaVtt3ZgvAZUOgSwTnq0JLsj7CcPASAQcPmWAjOL9MLabKr
	 qfUKI9OSQdTVRUqvJ9LjzL6r/25rXmpEK6V1g51l3QT/SputDvk6VmGUG7yX+ZaH43Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pzB9YS7r;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4844606A321
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4844606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pzB9YS7r
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so114089e87.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797472585; x=1798077385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DVvEkSPr0+b1TetJmQsvB5A1/2BV7cfrTF5xkTSveaA=;
        b=pzB9YS7rvtLGd7r3M8WqGOI8uoPBjDgeq0M/mlszpsuUpNaYX3+5TVanzulVA5RFRF
         HM54K+2+7fyDvBpxW0i5DEAht2Xkb3TcNw/6AM4s37mHEqawa51+/5QTNSRVEho/rSUR
         x3mYQD53gTJwc7Ccwwr20SEijBN9lzLbX0h+HvwNgW5FLBwtWSxq+HN1ajVLGkknsEI7
         6lrsEx2FxSepO7k/I5g9AsXAmkNZoro4BSDwYBlS8JcL+e2ADHiRQUQLd11NckpX7J90
         ZeYDkYugwbWMcyOipYBJmywLo8lzg+YypSLNbjoOntV/Ee/C5hGpNFmNSUgvgdqSJdHD
         o1/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472585; x=1798077385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DVvEkSPr0+b1TetJmQsvB5A1/2BV7cfrTF5xkTSveaA=;
        b=2rBX0Qe87mXpZyuhdoCyYsKmO5CqzwKAZoWcaxEB6fyv/Btw8FdHayjrtbIAYZQkq9
         uyw+psoO/2DG58x2y1DQZQJqRUTxxnhtu8RVME3Uq/6F8Jh3FMmU6eOlyDvbDm+KWBgT
         5cm2jubI5KDEGPCpAH3XZ18R6HE1G6nibYdQ+PFHwJzTt7PiUgBwEEaX+ycrEjddYenm
         Llwz352Us1Byo1ZAPEYl4WOyyB4svPR48OclrnF8jQyY7T+22jdA+K6nCOvwcMkFw1eX
         Va61WZpYiodwZlF4zUDzH0+22lx2ecgW/leM6ZRs03oyuMY9JEK1Bqo3/MMrBo88K1v+
         NX1Q==
X-Forwarded-Encrypted: i=1; AL+hErET9vgDPH7MbEodfkd39OIKEkA/rYfgzih5b3QlH3h10gRJk2587LKjFTrl0Qv2JeGpsmUEKu7HMXbHgpbEZrxz014=@vger.kernel.org
X-Gm-Message-State: AB4q+uEq2/YiD1U8aYQZTHvK274WluSF3TCICks8A3sVsu9LecO7yRPP
	CsbgUIAJ4qM0qBJsH7XBWGOoVKoFShBVRPf9wN4KdNSg6I8GJv1S8PBr
X-Gm-Gg: AZFdTZeaM+mte5G8Wptb/m1N/yR3b2wc0kerr7koQW4+GkbiWArY9IMVeW/y18FyfRw
	k8S4s+wMWhLKiHbCH9Xr28hDIBvk5KQukXApS2MwBx8TjAnJdcxoTeIWVgi4AbFZnVMdL1vKmCv
	gQyvS8+tdiqIGVVAoHulP6J3W7AjeUW6ZvKj2wck4yNe45lmAipi2/IvPi92Jq2GtUGNP2CzdsQ
	m1fQMWU8trH3hYASavYm/qUqLo8LJAxcs0jLxlTOlQOZqdm9AyRyEU4IOA8i1GyAipGWyCagLcX
	5+wQ/5o/xwalaZLxmVrjewBacoyaMlnUCCeB2Vqb4D2kAWTzeYZmUrw9ua1ELXh8LkNN6bzmjyH
	H41Wft+BTH/WAlEuJfGPwLTA8Vz+Kq2RSyPlTDzXsFYwwcDDPl7u0VMMjFDA+QWhAyFU8S+fjeO
	ssa3PXR70FdgCql35757F3Vq5t7rO1wTaApNpi2Lwh6XlfVswuwfzP/KyY4pQHG6bYIdKIixmHn
	fA6Zd7vIQUPC7YS6xp+BiqLoBkJSlkfTbSZKy9k0n8kbJtOBU24SLadHKl0ofgouLwvgvVxlo9w
	7vt+nMAUQlP6jWphRDUi0J1E8YlVVLen35roZ1aOyP6KlKQwoWuXFrtyQ0QG2+Y0Cd4gp+HlMBu
	4Fp/SUetxDx9oZ5NwwqUD3g==
X-Received: by 2002:a05:6512:3b27:b0:5bf:a209:f81f with SMTP id 2adb3069b0e04-5c55aed0835mr94157e87.37.1797472584667;
        Wed, 16 Dec 2026 17:56:24 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040d1f4sm1468166e87.55.2026.12.16.17.56.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 17:56:23 -0800 (PST)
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
Subject: [PATCH bpf-next v2 2/4] selftests/bpf: Add uprobe_multi leader exit test
Date: Thu, 17 Dec 2026 02:55:42 +0100
Message-ID: <20261217015555.30191-3-od.bjerke@gmail.com>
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

Add filter_leader_exit: the target's thread group leader exits before
the attach, and another thread hits the probe. The program must run.

Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>
---
 .../bpf/prog_tests/uprobe_multi_test.c        | 129 ++++++++++++++++++
 1 file changed, 129 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c b/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
index 7fbcfddc3cc3..bd826f36d5ba 100644
--- a/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
+++ b/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
@@ -1212,6 +1212,133 @@ static void test_pid_filter_process(bool clone_vm)
 	uprobe_multi_pid_filter__destroy(skel);
 }
 
+/*
+ * Other tests attach to uprobe_multi_func_*() without a pid, which would
+ * install the breakpoint in the target regardless of the filter.
+ */
+noinline void uprobe_filter_leader_exit(void)
+{
+	asm volatile ("");
+}
+
+/* The leader has exited once it shows as a zombie. */
+static bool leader_is_zombie(void)
+{
+	char path[64], buf[512], *state;
+	bool zombie = false;
+	FILE *f;
+
+	snprintf(path, sizeof(path), "/proc/self/task/%d/stat", getpid());
+	f = fopen(path, "r");
+	if (!f)
+		return false;
+	if (fgets(buf, sizeof(buf), f)) {
+		/* the state follows the command name in parentheses */
+		state = strrchr(buf, ')');
+		zombie = state && !strncmp(state, ") Z", 3);
+	}
+	fclose(f);
+	return zombie;
+}
+
+static void *leader_exit_thread(void *arg)
+{
+	struct child *child = arg;
+	char c = 0;
+	int i;
+
+	/* wait for the leader to exit */
+	for (i = 0; !leader_is_zombie(); i++) {
+		if (i == 5000)
+			_exit(1);
+		usleep(1000);
+	}
+
+	/* let parent know we are ready */
+	if (write(child->c2p[1], &c, 1) != 1)
+		_exit(1);
+
+	/* wait for parent's kick */
+	if (read(child->go[0], &c, 1) != 1)
+		_exit(1);
+
+	uprobe_filter_leader_exit();
+	_exit(0);
+}
+
+/* Forks a child whose leader exits, while another thread carries on. */
+static int spawn_leader_exit(struct child *child)
+{
+	pthread_t thread;
+	char c;
+
+	/* pipe to notify child to hit the probe */
+	if (pipe(child->go))
+		return -1;
+	/* pipe to notify parent that the leader has exited */
+	if (pipe(child->c2p)) {
+		close(child->go[0]);
+		close(child->go[1]);
+		return -1;
+	}
+
+	child->pid = fork();
+	if (child->pid < 0) {
+		release_child(child);
+		return -1;
+	}
+
+	if (child->pid == 0) {
+		close(child->go[1]);
+		close(child->c2p[0]);
+		if (pthread_create(&thread, NULL, leader_exit_thread, child))
+			_exit(1);
+		pthread_exit(NULL);
+	}
+
+	/* so that read() sees EOF if the child exits before it is ready */
+	close(child->c2p[1]);
+	child->c2p[1] = -1;
+
+	if (read(child->c2p[0], &c, 1) != 1) {
+		release_child(child);
+		return -1;
+	}
+	return 0;
+}
+
+static void test_pid_filter_leader_exit(void)
+{
+	struct uprobe_multi_pid_filter *skel = NULL;
+	struct bpf_link *link = NULL;
+	static struct child child;
+
+	if (!ASSERT_OK(spawn_leader_exit(&child), "spawn_leader_exit"))
+		return;
+
+	skel = uprobe_multi_pid_filter__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "uprobe_multi_pid_filter__open_and_load"))
+		goto cleanup;
+
+	skel->bss->pids[0] = child.pid;
+	link = bpf_program__attach_uprobe_multi(skel->progs.uprobe_multi_0,
+						child.pid, "/proc/self/exe",
+						"uprobe_filter_leader_exit",
+						NULL);
+	if (!ASSERT_OK_PTR(link, "bpf_program__attach_uprobe_multi"))
+		goto cleanup;
+
+	kick_child(&child);
+
+	ASSERT_EQ(skel->bss->test[0][0], 1, "pid");
+	ASSERT_EQ(skel->bss->test[0][1], 0, "unknown");
+
+cleanup:
+	bpf_link__destroy(link);
+	release_child(&child);
+	uprobe_multi_pid_filter__destroy(skel);
+}
+
 static void test_session_skel_api(void)
 {
 	struct uprobe_multi_session *skel = NULL;
@@ -1460,6 +1587,8 @@ void test_uprobe_multi_test(void)
 		test_pid_filter_process(false);
 	if (test__start_subtest("filter_clone_vm"))
 		test_pid_filter_process(true);
+	if (test__start_subtest("filter_leader_exit"))
+		test_pid_filter_leader_exit();
 	if (test__start_subtest("session"))
 		test_session_skel_api();
 	if (test__start_subtest("session_single"))
-- 
2.50.1 (Apple Git-155)

