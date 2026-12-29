Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563379;
	b=yTx/5pIYP7FPfY/U7JNwpx19XjKzYwT9aSU5lxA5QW+waO6WWcwg7k2HUUiD3LzGE1V/
	 EGqnL6jIxo3iwNNEZDqtgdlts+ivlIt1PzLvEQ6tSInagb7xb8IpOdAxNDlf2IvJUqckr
	 Fw/cns9rarZNkJ34wlZR+/WUzfBqYkL6d5sd3mrZCaZVQx0KKgLl3u7DpzXIa4pK3I9du
	 bb4bIGCZEP0khXXJExsfPUf8TedBFsFbAkUHUvoUGUJ4BfJHbzsz6OhUJaWOdn6rIQ9au
	 PNZ9MeHZ+o3BHxnjvHbSxU9xrYjRdAwSoqCx+nXHLeVDOyqJz4lPposteVprBC4MEBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563379;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zg2vIBsBHGIlKd6ktXVFkpbNSfryvDJp3Ageetzsyek=;
	b=20pSa+ei085GsefXrc1uO4w/jG1f0ij/MHoUHYgAXuq+riHza4pQ/jSbDCHnIpXi8XId
	 suZXNtFZdIlYlwgeU9/8anFipfMO0xeqx/dZ+H6jBDL62V7gA0EQz+TlX3hZjRFQjEYcH
	 n0/AnS+6nPcRdb9qx2d9KiddzUfDlWVC1oDd8A5eWBfJoTq7q6MNCvaL/Rs6u4iZU86Dk
	 tol/RMNxwVSnKu9IHiL5kQBlIaIQBeXlCA/B8+xSW47Hfs5TMBUieptuqajr/g0/TIcvZ
	 azXJsTdCKdlMLdyrNVVL6lnDiAD2gYWY9ir8WlTkH6JXJ+iXm2ZYc693/qHebckqQ7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iNteE7mj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1071606A68B;
	Tue, 29 Dec 2026 16:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iNteE7mj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64D921F000DA;
	Tue, 29 Dec 2026 16:56:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563378;
	bh=zg2vIBsBHGIlKd6ktXVFkpbNSfryvDJp3Ageetzsyek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iNteE7mjpZhNSQoKdRF3D46iz04QVva19403cdYjkQhYufQUCd2bRyGhD38WoELxT
	 uNQsbDLk5yhPtgU0lP4arrDaAtOg1oLASnJhoIUOuIvbgiAmXpptG7dh04LkyUTyHW
	 snm+1/8srsY4Z9qzF5ZQ/sAdUtdjjwAYpYy4y0YCj5m4Npx39X/mo1yJ3DnFXRvzvx
	 s28P+5+Jyz7F+kXLL/X5SHl8mf2CTFNianPQIerq++Q9+2tkqiQKEYkmV+9Z93vAbE
	 HUnixDbxZVc7FwEezIzT6eh76E/x+FPJw8DkMadvQricpaAZa1mXcw90A0AIytI2qD
	 bdtztByXJlezg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH 10/26] fprobe: Fix 64-bit entry_data_size truncation in fprobe_init()
Date: Wed, 30 Dec 2026 01:56:13 +0900
Message-ID: <20261229155540.78182-11-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261229155540.78182-1-mhiramat@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org>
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

fprobe_init() stored ALIGN(fp->entry_data_size, sizeof(long)) in a
signed int before comparing against MAX_FPROBE_DATA_SIZE. A large
64-bit size_t value could truncate to a small or negative int and bypass
the check. fprobe_fgraph_entry() similarly used int for data_size.

Use size_t for size and data_size, and reject
fp->entry_data_size > MAX_FPROBE_DATA_SIZE before calling ALIGN().

Fixes: 4346ba160409 ("fprobe: Rewrite fprobe on function-graph tracer")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/fprobe.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index d6bf0a78f415..c0d94d6efa5f 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -625,7 +625,7 @@ static int fprobe_fgraph_entry(struct ftrace_graph_ent *trace, struct fgraph_ops
 	ret_ip = ftrace_regs_get_return_address(fregs);
 	used = 0;
 	rhl_for_each_entry_rcu(node, pos, head, hlist) {
-		int data_size;
+		size_t data_size;
 		void *data;
 
 		if (node->addr != func)
@@ -946,11 +946,14 @@ static int fprobe_init(struct fprobe *fp, unsigned long *addrs, int num)
 {
 	struct fprobe_hlist *hlist_array;
 	unsigned long addr;
-	int size, i;
+	size_t size;
+	int i;
 
 	if (!fp || !addrs || num <= 0)
 		return -EINVAL;
 
+	if (fp->entry_data_size > MAX_FPROBE_DATA_SIZE)
+		return -E2BIG;
 	size = ALIGN(fp->entry_data_size, sizeof(long));
 	if (size > MAX_FPROBE_DATA_SIZE)
 		return -E2BIG;
-- 
2.53.0

