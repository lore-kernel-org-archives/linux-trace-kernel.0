Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563344;
	b=fNJTnrSJ/qjkcJhCaTDUcHSj+KjYPt0XIe3b1GswvzW3zIh0v+PX2ovrZ4qV44W/qUXq
	 +VqBXFzlv2dOTkH3N9rkp1EuQIiPzp63e94DD7C6WlH5CQROym/AB5+k03J1ARw9IfJKv
	 kNtNpvVbqeZc3goU2ZpgHsjIeBce5pkPjvoJE+zsaPNfBvU7Fx/ywVwFvdzvlPlSpB/nP
	 VIJuUT7SNh0ErytFLlutdkPM2j8sQ09Jk7NxLJaAltQ8z5wZz6G82Y2AxD0/R3/9bYyCH
	 XTgSaW+UwfpE4OdkrbeuPD5ERsQg6ubT5cVKdSywGttzGEahIj+i77uMWldsKw7vcoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563344;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hnYazaODzXWrQl+yRCWMdOhANb4fdw/MXfx++7fOodQ=;
	b=iR3f8GWN4v8oHLjI3+TYhr8f+tQySa+9T5By9XfqKXGfbHPL5WLnfUQ2nEMxXD64JAD4
	 NsjQY7mZRDlrUn6xQ1X6Oi+ceIKMdqt5yLg8yC1S5W4ijscGTt6j5N1RBkOETF4mX21k2
	 AiyrnXeXwrhXRRVgrX8pubQ1V5P5bDuiZKeXS9SQzIQVfc6Jkra8LZUFuK22OInUcYIP6
	 mxESaDATU39jg1eBA2iN+sdNjq5bBz67yHct28uCGAeOoEhuuvBz1P3TbkrcHOln4LEhr
	 pPfb5Q6Ru56TpqCeIY+FzENTLfwnUIvpi6Lx21KZBrgKGuhX98REigJ0emBvVF6JKCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZLf0HSNc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE35606A31F;
	Tue, 29 Dec 2026 16:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZLf0HSNc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9837B1F000DA;
	Tue, 29 Dec 2026 16:55:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563344;
	bh=hnYazaODzXWrQl+yRCWMdOhANb4fdw/MXfx++7fOodQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZLf0HSNc5LlcZA0TG7cftLlneAnFW7yC0bW9yHZLChweiYSHJ9g2iT7Qe0tBXoSAh
	 UDfuPdlaQVmCjqXG4Y9jEb7HDkoNQCWi/vDY9EkaE0CMONc9+m8PtuohgxRV41iaBb
	 BuaJDHxxEr21fBkvZ7xXtwa5S5I1jAb5zrrAQMlFcg1eQeKlHeK1ZoMgklvI8Jyxvr
	 3DWiEccOoFPHHgwV2qQWHQn7fkMS1sz9OQWCJISe3+dGsS21asvwkfGqsGwhCXtfdc
	 +SDVDf5T8lcAGcTVkgbY2Z89n8SlYlv/pSikzbpsYROWU5ggzLtZf1toTaO67QfOUy
	 1XNO5ZQgMmFlA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH 05/26] fprobe: Skip exit handler when entry is skipped by kprobe_running()
Date: Wed, 30 Dec 2026 01:55:40 +0900
Message-ID: <20261229155540.78182-6-mhiramat@kernel.org>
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

When FPROBE_FL_KPROBE_SHARED is set and kprobe_running() is true at
function entry, __fprobe_kprobe_handler() increments fp->nmissed and
skips fp->entry_handler(), but previously returned 0. Unlike kretprobe,
returning 0 in fprobe still pushes the shadow stack header and invokes
fp->exit_handler() on return even though the entry handler was skipped.

Return -EBUSY from __fprobe_kprobe_handler() when kprobe_running() is
true so fprobe_fgraph_entry() skips scheduling the exit handler as well.

Fixes: 4346ba160409 ("fprobe: Rewrite fprobe on function-graph tracer")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/fprobe.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index a499577e8a05..e60b8cbb6644 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -229,13 +229,13 @@ static inline int __fprobe_kprobe_handler(unsigned long ip, unsigned long parent
 	int ret;
 	/*
 	 * This user handler is shared with other kprobes and is not expected to be
-	 * called recursively. So if any other kprobe handler is running, this will
-	 * exit as kprobe does. See the section 'Share the callbacks with kprobes'
-	 * in Documentation/trace/fprobe.rst for more information.
+	 * called recursively. Unlike kretprobe, skipping the entry handler does not
+	 * automatically skip the exit handler, so return non-zero to cancel it too.
+	 * See 'Share the callbacks with kprobes' in Documentation/trace/fprobe.rst.
 	 */
 	if (unlikely(kprobe_running())) {
 		fp->nmissed++;
-		return 0;
+		return -EBUSY;
 	}
 
 	kprobe_busy_begin();
-- 
2.53.0

