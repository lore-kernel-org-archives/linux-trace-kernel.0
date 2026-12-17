Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472597;
	b=AOyzGswfZh+8dZxH737qMNUJx3al4xrNV4l2jBnNAPJmPWOZUNqDz6xuR36hYJjTgWG5
	 IudLckiSMjyNcnfyilI2cUCefwB0pL/uyq/W6OMGyQ2cDNStJUXaMrHVP3XQrhqoQFBYP
	 nc0wtStjtfTc7JMhE/jAHfpqlK4n2xbQQO09FhNILxAUbOIgQJcMljbtSYKebk6jF+G/Q
	 OqwrMQjCqT1hVj9DTtOgpeBJUJzN4QrOcfiLfoc2S8jutFDyGjLFG8sOuJxPE7Uf1T3Ui
	 JqCz6hvza61aUxo9792zUIV2FaAujmabvvDeK/XuGOsXEfEfnqveEXE/GcDtmUXouEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fw9+TaCxqmo6/qYkBjfNBWLmPT9XFIbAbslm8UJG79M=;
	b=JWy7N3s9X7+hw76+82YNHASSNQwwo1gzkwXfiicViGaAby5A3U+llxBXXVRUF3GCX6ip
	 BU6CvzSto+npOJw1b+rfJIScZqCS1i0SYZrYaxjuuXVaNOFu99UyoGp8NOwmYHsYBDcbB
	 CNVBnx05nxd7JIZGvh7Mvk80d0JHocG61x9A8G6lIzkiPQHCxd50rh4irKPb+eIyAMLVd
	 JYAu7clfB4ojG36G+dNJtgsl+HZJBx66CSV2IE53uykGjuaJD3mbk4gLDXlQ6cV+av2Yo
	 /eUn1o8KZlCJp0YtTUJHfcQK+es/pScNHIVX3TGB69lhnSeYiHrPHXQjRcvkh41WjUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Zqwx/bMf";
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 686B8606A329
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 686B8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zqwx/bMf
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b2069b8551so2467491fa.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797472595; x=1798077395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fw9+TaCxqmo6/qYkBjfNBWLmPT9XFIbAbslm8UJG79M=;
        b=Zqwx/bMft/h9nNZotQL1wK7kZ+Nvz6mATrvuhMY1DS+La7b0tSAB+lD2RyudrkXa2H
         FT75u4PKbGQM0BxehVFj6eLZHsfkpfj/8939DWdcbsqK7/TV0KIQ2BImwwXs5h3Pf+kW
         IVG1KJ9vI/CtUOoKYtV+5s6tZQuHSqycbwaRxxToKNbpbsoKp7CZqrQ5SEsXuwbRM0Qf
         VdnJKtnge3PRNAk5C9h63R7zvgvsUPekkgx+WID9EFcEKoZWhT4asAnLLMgK6+7Jdgu4
         v1eoDoTAEy9cBQy+GoO+exEJl4/H22uVGkbmLNYx0HdWYqnf+uj+UC2M4l0ZfFW0yHlp
         SsKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472595; x=1798077395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fw9+TaCxqmo6/qYkBjfNBWLmPT9XFIbAbslm8UJG79M=;
        b=OmPFEjbKHx3tHMhhMFlu4PKqrcg2mlL5MShlztnQ+o1npE6G18ZIgq/2T1/FrSbG1U
         /0fNIjrGDZ+/xjg7lj9j87wCcrQ2uaXS/nCWu4VvbASZ880uiuVkrF6NLmxe7cTMpUXR
         GwbVfjfvXA9VQMAScU6HLjpe3amBYemMSCAgOaB7dd0gwGRWku5+GE4EUYc3IoVMHJuv
         58IX+HS2aQmOCp2taErWpWibz9Ju/wkX/aIhWjZk4yY0ojK7oRxZAP/jImY9k/sOmCMD
         HdRxy3qL3i7tDfSM8imySqU9IGK40j3JTTj6ZzO3tvCdX45AHkk2ZNdl5n+V0wMBSogO
         TxBQ==
X-Forwarded-Encrypted: i=1; AL+hErHKfQtIorySrTaAltn9Ybe4bSQBFFplnnUTQP+iRgq24J4+3ANrlmiifVJoB7fKWUtIUT5hVJierYtvNuglI0tC8t4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0OGelDfqqZ8b10/cfTqbfQc3WIhy4YMoZZ9432ISsiz0f+OLA
	YM9I/6eyRNCs6yl7s9mi48b/FFZA69Xzkw+elUu5JeLNcSSSXIunVrJn
X-Gm-Gg: AZFdTZfTuP4FZM60kEknbp9wyDBvfnBQD/rACyV2ph8f+CLDs7HdqNPYF91T9Tkq2Cj
	cZUYMp7+ycVO5IGA6RdQiKPzTH+Hl/5OKTfzNuy411B7lRIHkNLz4Ul/31TP26FYFOeBb5I+NVV
	9l3uDn7PPnAcV+tvJdhkWJM0Hl4RewdpZPuQhqo+JEWWeow9y3ZP1+D4SqtQ/rHkalFeSMiIMdt
	o+rB3utwE9u1io/gojg+LrR8qn9MEbHlkqHmrIGyJOvyRStkUvHwjJ4V632TR19ptZlHQpXPhRI
	TVQY2JzUlcI5LLvpsnyVm9ehqJ/0iSjbBwfWAr1uzUMzqdVMUuvVFUAY4ysoMaNaY4T7N9aq1b4
	tNqfGY+WgrRerlcAqq57OaGt1+TNFRzViiltJi1b9Ki6g8cT0203I5MVh3zN8SJf9YkCbGebcc7
	Kp22cLwsigpuWDfv0cqwggm7Hlj7sWKdV8VID2me3ROFwnpDVMH039lrYi7KW5WL2YN+ZUaA5KA
	PB5xcN6U2LiIIFgDQQtA7LW9pAqjpEm0lNWlTGW+2CjL9PEz9u1rh1Jp7DTElh/dQ47uTmWh60V
	flwmxdAG4gh/iIcqwu6zdJKGJl0ugrNfDTAaWKQ3VZE3Rha7PBfKfpn7YLxSUOvHP9MdbzX53Um
	vChgY4Sq2e5TGk7QhPMX7uA==
X-Received: by 2002:ac2:4f0a:0:b0:5c1:4c4a:f026 with SMTP id 2adb3069b0e04-5c55ac691e6mr95437e87.4.1797472594323;
        Wed, 16 Dec 2026 17:56:34 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040d1f4sm1468166e87.55.2026.12.16.17.56.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 17:56:33 -0800 (PST)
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
Subject: [PATCH bpf-next v2 4/4] selftests/bpf: Add uprobe_multi fork removal test
Date: Thu, 17 Dec 2026 02:55:44 +0100
Message-ID: <20261217015555.30191-5-od.bjerke@gmail.com>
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

Add filter_fork_remove: the target's thread group leader exits after
the attach, and another thread forks a child that hits the probe. The
child mustn't keep the breakpoint after its hit, and the target must
keep its own. A vfork() child shares the target's mm, so its hit must
leave the breakpoint in place. The program must run for the target's
hit only.

Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>
---
 .../bpf/prog_tests/uprobe_multi_test.c        | 164 ++++++++++++++++++
 1 file changed, 164 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c b/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
index bd826f36d5ba..49f3a7228b19 100644
--- a/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
+++ b/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
@@ -1339,6 +1339,168 @@ static void test_pid_filter_leader_exit(void)
 	uprobe_multi_pid_filter__destroy(skel);
 }
 
+/*
+ * Like uprobe_filter_leader_exit(), probed by one test only: a consumer
+ * without a pid would keep the breakpoint in a forked child.
+ */
+noinline void uprobe_filter_fork(void)
+{
+	asm volatile ("");
+}
+
+/* uprobe_filter_fork()'s first bytes, copied before the attach */
+static char fork_insn[4];
+
+static bool fork_probe_armed(void)
+{
+	return memcmp((void *)uprobe_filter_fork, fork_insn, sizeof(fork_insn));
+}
+
+struct fork_result {
+	bool child_removed;	/* the forked child's bytes match the copy */
+	bool target_armed;	/* the target's don't */
+};
+
+static void *fork_remove_thread(void *arg)
+{
+	struct child *child = arg;
+	struct fork_result res;
+	int status, i;
+	pid_t pid;
+
+	/* wait for the leader to exit */
+	for (i = 0; !leader_is_zombie(); i++) {
+		if (i == 5000)
+			_exit(1);
+		usleep(1000);
+	}
+
+	/* a forked child mustn't keep the breakpoint after its first hit */
+	pid = fork();
+	if (pid < 0)
+		_exit(1);
+	if (pid == 0) {
+		uprobe_filter_fork();
+		_exit(fork_probe_armed());
+	}
+	if (waitpid(pid, &status, 0) != pid)
+		_exit(1);
+	res.child_removed = status == 0;
+
+	/* a vfork() child's hit must leave the shared breakpoint in place */
+	pid = vfork();
+	if (pid < 0)
+		_exit(1);
+	if (pid == 0) {
+		uprobe_filter_fork();
+		_exit(0);
+	}
+	waitpid(pid, NULL, 0);
+
+	/* the target still traps, and the program runs */
+	uprobe_filter_fork();
+	res.target_armed = fork_probe_armed();
+
+	/* let parent know the results */
+	if (write(child->c2p[1], &res, sizeof(res)) != sizeof(res))
+		_exit(1);
+	_exit(0);
+}
+
+/*
+ * Forks a child whose leader exits once the parent has attached, while
+ * another thread carries on.
+ */
+static int spawn_fork_remove(struct child *child)
+{
+	pthread_t thread;
+	char c = 0;
+
+	/* pipe to notify child that the parent has attached */
+	if (pipe(child->go))
+		return -1;
+	/* pipe to notify parent that child is ready, then of the results */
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
+
+		/* let parent know we are ready */
+		if (write(child->c2p[1], &c, 1) != 1)
+			_exit(1);
+
+		/* wait for parent's kick */
+		if (read(child->go[0], &c, 1) != 1)
+			_exit(1);
+
+		if (pthread_create(&thread, NULL, fork_remove_thread, child))
+			_exit(1);
+		pthread_exit(NULL);
+	}
+
+	/* so that read() sees EOF if the child exits before it writes */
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
+static void test_pid_filter_fork_remove(void)
+{
+	struct uprobe_multi_pid_filter *skel = NULL;
+	struct bpf_link *link = NULL;
+	static struct child child;
+	struct fork_result res;
+	char c = 1;
+
+	memcpy(fork_insn, (void *)uprobe_filter_fork, sizeof(fork_insn));
+
+	if (!ASSERT_OK(spawn_fork_remove(&child), "spawn_fork_remove"))
+		return;
+
+	skel = uprobe_multi_pid_filter__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "uprobe_multi_pid_filter__open_and_load"))
+		goto cleanup;
+
+	skel->bss->pids[0] = child.pid;
+	link = bpf_program__attach_uprobe_multi(skel->progs.uprobe_multi_0,
+						child.pid, "/proc/self/exe",
+						"uprobe_filter_fork", NULL);
+	if (!ASSERT_OK_PTR(link, "bpf_program__attach_uprobe_multi"))
+		goto cleanup;
+
+	if (!ASSERT_EQ(write(child.go[1], &c, 1), 1, "kick"))
+		goto cleanup;
+	if (!ASSERT_EQ(read(child.c2p[0], &res, sizeof(res)), sizeof(res),
+		       "results"))
+		goto cleanup;
+
+	ASSERT_TRUE(res.child_removed, "child_removed");
+	ASSERT_TRUE(res.target_armed, "target_armed");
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
@@ -1589,6 +1751,8 @@ void test_uprobe_multi_test(void)
 		test_pid_filter_process(true);
 	if (test__start_subtest("filter_leader_exit"))
 		test_pid_filter_leader_exit();
+	if (test__start_subtest("filter_fork_remove"))
+		test_pid_filter_fork_remove();
 	if (test__start_subtest("session"))
 		test_session_skel_api();
 	if (test__start_subtest("session_single"))
-- 
2.50.1 (Apple Git-155)

