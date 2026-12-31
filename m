Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720859;
	b=WeZo3rFRcpE3GzEwzRDm8CVn7hN0IbLCdgcookeZrdgzMHnvDugcQh4btKG7IlX5iR0D
	 q0DL1YEsLRwT0/o7Arz+Q1BrCsJTc8IQzVt78Qf5H6vRhpzRup3lG8OmIQKlWIfdIJ+fc
	 DRq2jXuTN9Hn+UmYkIw7DEaQBWdO3pFagO9aRjR7dar6rFB7sBTwvszdldmFluvT/FtV0
	 L6sfvOoI6526rrzL/CVAwEuEwqzDxjmVhdHiyxj3v1kdZ9vSEHJlc+XExm/GE87Scq6tE
	 uNu9d+1wi067BeLT5NPUctUrftI/17evPggkrWIOB0gqkB4Gvnk+Xwb5xdv2ut3itvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720859;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aSMJ+54uM51yJpCa6k23h5JZ79wkfuQLbtMUX8MBhQs=;
	b=QekyG+LoMd+qV7OwtIMyS0kA0QzWrKTAs5dcNIoSX3bwn8XmKPZsJ3v/Jptm+STnRjpQ
	 bYfHDlExBYu0WsgBKwpy9sJhfm7tEZoQ5nMVEN+qMZymmeHoua29g19PlFHzP3YuQbLaj
	 DWkONWAKaP3qoZUn0Wk5YTc5xF2kpWKh8qZRzIYoEeV7Vu8X9Q7/IYJdxbtbLz/4Orz/v
	 /hguS3+NPtn1DRf9U5d5TJ5zpjHa3qjR4r73zPzOx1O7PMbEGazYsRO6y9RlJocso0SFM
	 +tXoj9WiXXAbtMYzP+DpUeWFNxLLOvksddKK3OCj6KNfcjMltyCXywGVUXtSPnSTbpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gS4cMR7H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD0C1606A68A;
	Thu, 31 Dec 2026 12:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gS4cMR7H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55AFC1F000DB;
	Thu, 31 Dec 2026 12:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720859;
	bh=aSMJ+54uM51yJpCa6k23h5JZ79wkfuQLbtMUX8MBhQs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gS4cMR7HEQIEiZy6ELrvRcPlBQiWw2sHJwu3zg/+6eO3Tfnykfccs9GLP/C/fNmsa
	 J/w99EOOxdjsZdImi+zwtDhTO3DcOAy4kuiPBLwQlPdvRauiVxJ4Nq0pZeu8w5fLcw
	 SLoeIqYuFqtvzCWCRLUO+aESHn4dFtEsSb+c+NIzMK2QS8MM7plSa0sVZUTi3gDi9s
	 RqjOfNGVCKJdXuhCrLXCS3UdeSUoRz11Yu2OGKVy2Kl2fuGo75svKYIf3Q3oQdW+f/
	 GnVZvy3TEq87GGJLWmyTq7ghRwnUeUNqw0TZTu5eM4pTmTetR5IgJtKxmvNk+SGBYX
	 UL3Ashu7I37ng==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 18/26] fprobe: Annotate concurrent accesses to fp->flags and fp->nmissed
Date: Thu, 31 Dec 2026 21:40:54 +0900
Message-ID: <20261231121228.93954-19-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261231121228.93954-1-mhiramat@kernel.org>
References: <20261231121228.93954-1-mhiramat@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

fp->flags and fp->nmissed are read concurrently from fprobe callbacks
and BPF link info/fdinfo readers while updated from disable_fprobe(),
enable_fprobe(), registration, or other CPUs' callbacks without
READ_ONCE()/WRITE_ONCE() annotations, causing KCSAN data races.

Use READ_ONCE()/WRITE_ONCE() for fp->flags and fp->nmissed (including
kprobe_multi link readers in bpf_trace.c), and use enable_fprobe() in
__register_trace_fprobe().

Fixes: cad9931f64dc ("fprobe: Add ftrace based probe APIs")
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 include/linux/fprobe.h      |  8 ++++----
 kernel/trace/bpf_trace.c    |  4 ++--
 kernel/trace/fprobe.c       | 16 +++++++++++-----
 kernel/trace/trace_fprobe.c |  2 +-
 4 files changed, 18 insertions(+), 12 deletions(-)

diff --git a/include/linux/fprobe.h b/include/linux/fprobe.h
index 25105a04f40e..1d4b58bce137 100644
--- a/include/linux/fprobe.h
+++ b/include/linux/fprobe.h
@@ -85,12 +85,12 @@ struct fprobe {
 
 static inline bool fprobe_disabled(struct fprobe *fp)
 {
-	return (fp) ? fp->flags & FPROBE_FL_DISABLED : false;
+	return (fp) ? READ_ONCE(fp->flags) & FPROBE_FL_DISABLED : false;
 }
 
 static inline bool fprobe_shared_with_kprobes(struct fprobe *fp)
 {
-	return (fp) ? fp->flags & FPROBE_FL_KPROBE_SHARED : false;
+	return (fp) ? READ_ONCE(fp->flags) & FPROBE_FL_KPROBE_SHARED : false;
 }
 
 #ifdef CONFIG_FPROBE
@@ -142,7 +142,7 @@ static inline int fprobe_count_ips_from_filter(const char *filter, const char *n
 static inline void disable_fprobe(struct fprobe *fp)
 {
 	if (fp)
-		fp->flags |= FPROBE_FL_DISABLED;
+		WRITE_ONCE(fp->flags, READ_ONCE(fp->flags) | FPROBE_FL_DISABLED);
 }
 
 /**
@@ -154,7 +154,7 @@ static inline void disable_fprobe(struct fprobe *fp)
 static inline void enable_fprobe(struct fprobe *fp)
 {
 	if (fp)
-		fp->flags &= ~FPROBE_FL_DISABLED;
+		WRITE_ONCE(fp->flags, READ_ONCE(fp->flags) & ~FPROBE_FL_DISABLED);
 }
 
 /* The entry data size is 4 bits (=16) * sizeof(long) in maximum */
diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index dbe68a0805db..07a24777db7b 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -2503,7 +2503,7 @@ static int bpf_kprobe_multi_link_fill_link_info(const struct bpf_link *link,
 	kmulti_link = container_of(link, struct bpf_kprobe_multi_link, link);
 	info->kprobe_multi.count = kmulti_link->cnt;
 	info->kprobe_multi.flags = kmulti_link->link.flags;
-	info->kprobe_multi.missed = kmulti_link->fp.nmissed;
+	info->kprobe_multi.missed = READ_ONCE(kmulti_link->fp.nmissed);
 
 	if (!uaddrs)
 		return 0;
@@ -2550,7 +2550,7 @@ static void bpf_kprobe_multi_show_fdinfo(const struct bpf_link *link,
 		   "kprobe_cnt:\t%u\n"
 		   "missed:\t%lu\n",
 		   kmulti_link->cnt,
-		   kmulti_link->fp.nmissed);
+		   READ_ONCE(kmulti_link->fp.nmissed));
 
 	seq_printf(seq, "%s\t %s\n", "cookie", "func");
 	for (int i = 0; i < kmulti_link->cnt; i++) {
diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 9cd89fe8a97c..4f39a14f19f3 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -215,6 +215,12 @@ static inline bool read_fprobe_header(unsigned long *stack, u64 *id,
  * the shadow stack with its entry data size.
  *
  */
+static inline void fprobe_inc_nmissed(struct fprobe *fp)
+{
+	/* Best-effort statistics counter updated from concurrent callbacks. */
+	WRITE_ONCE(fp->nmissed, READ_ONCE(fp->nmissed) + 1);
+}
+
 static inline int __fprobe_handler(unsigned long ip, unsigned long parent_ip,
 				   struct fprobe *fp, struct ftrace_regs *fregs,
 				   void *data)
@@ -237,7 +243,7 @@ static inline int __fprobe_kprobe_handler(unsigned long ip, unsigned long parent
 	 * See 'Share the callbacks with kprobes' in Documentation/trace/fprobe.rst.
 	 */
 	if (unlikely(kprobe_running())) {
-		fp->nmissed++;
+		fprobe_inc_nmissed(fp);
 		return -EBUSY;
 	}
 
@@ -257,7 +263,7 @@ static nokprobe_inline void __fprobe_kprobe_exit_handler(unsigned long ip, unsig
 	 * on return or nest inside this exit handler from interrupt context.
 	 */
 	if (unlikely(kprobe_running())) {
-		fp->nmissed++;
+		fprobe_inc_nmissed(fp);
 		return;
 	}
 
@@ -615,7 +621,7 @@ static int fprobe_fgraph_entry(struct ftrace_graph_ent *trace, struct fgraph_ops
 					continue;
 				fp = READ_ONCE(node->fp);
 				if (fp && !fprobe_disabled(fp) && !fprobe_is_ftrace(fp))
-					fp->nmissed++;
+					fprobe_inc_nmissed(fp);
 			}
 			return 0;
 		}
@@ -645,7 +651,7 @@ static int fprobe_fgraph_entry(struct ftrace_graph_ent *trace, struct fgraph_ops
 		 */
 		if (fp->exit_handler &&
 		    used + FPROBE_HEADER_SIZE_IN_LONG + SIZE_IN_LONG(data_size) > reserved_words) {
-			fp->nmissed++;
+			fprobe_inc_nmissed(fp);
 			continue;
 		}
 		if (data_size && fp->exit_handler)
@@ -1004,7 +1010,7 @@ static int fprobe_init(struct fprobe *fp, unsigned long *addrs, int num)
 	}
 
 	fp->entry_data_size = size;
-	fp->nmissed = 0;
+	WRITE_ONCE(fp->nmissed, 0);
 	fp->hlist_array = hlist_array;
 	return 0;
 }
diff --git a/kernel/trace/trace_fprobe.c b/kernel/trace/trace_fprobe.c
index b83d15fa14f1..c91096edccf0 100644
--- a/kernel/trace/trace_fprobe.c
+++ b/kernel/trace/trace_fprobe.c
@@ -885,7 +885,7 @@ static int __register_trace_fprobe(struct trace_fprobe *tf)
 			return ret;
 	}
 
-	tf->fp.flags &= ~FPROBE_FL_DISABLED;
+	enable_fprobe(&tf->fp);
 
 	if (trace_fprobe_is_tracepoint(tf))
 		return __register_tracepoint_fprobe(tf);
-- 
2.53.0

