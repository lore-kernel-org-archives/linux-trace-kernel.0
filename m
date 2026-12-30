Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644923;
	b=tfb5JxH5dOXvwVrokIi0nrebMP6Fit2960WbQ0QX8Fuu1FTEKPDV8E4YR97NDmwHrT7Y
	 IRUFCa0d0WqtLEQbtTZpSdn3tKoxgdCT72O3gXx+cPKPVh6YW1HChmFSFmwpd0pFbYGnR
	 NkIVQ6/Qd3Aoxlr/KpgbJMU0c1gwpiECBH0hTL/xU+tiiZsbHQcDJadYSCyWgbkoWbMre
	 nc94OlZ/5kIV6mneVOqb8CTT4++tDGfLghBYZmSbgwPqxUhGR4UGmtTbMfzk9aS01Xj8+
	 EPrOpNhnnBRgP4r3Z0KC4GVITfR9llFo1mlRaq8KkFeU1O1NeUMn79Bt6VtfVdBSpSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644923;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hnYazaODzXWrQl+yRCWMdOhANb4fdw/MXfx++7fOodQ=;
	b=mydkIEQsNTvd8jwiIjMLkzXmQu29c/OmfV7QdgD4ALlBXw8bDbdLEHmEz11fFBbpcgMR
	 Kq5a6nrWeGNqSl+hNpa5AUI3bxxLPhFDUBi/hIsOBZvGifdWC6qtHJmh00NLnZXu7NVNz
	 PTbYMeEadFLFcj0qkm/EfW11VijEN3I7I5k1y1GEojnDEcIM2mQMXU/fIrgXpilH9Tt6s
	 QhGgKlF9+EEkSFjR8w8pvxvWZzsdNyIejiPJwFZx1HUQLNZrMH1iIYSA3YOsSyJrbbRMr
	 Xf/WTazE/0z6/vjR3MGfmp9YhN+YqVpIrEnDk692wz2MeQxV7oqVDB9I18H/c3ovX2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJwSh5Kk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052DD606A31F;
	Wed, 30 Dec 2026 15:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJwSh5Kk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 458F41F000D9;
	Wed, 30 Dec 2026 15:35:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644922;
	bh=hnYazaODzXWrQl+yRCWMdOhANb4fdw/MXfx++7fOodQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QJwSh5KkDaTzShtC7JOyc/YPtsCZSdSNHOZpKRij6wfRUpQfHd8FuuUq7GIpWgZn6
	 PFHvgMWtMGpRP3UyozkXA8clL8IGP29ylz6Ib81tK2DlTFEmcLDqvvXoJjRHbVTjvE
	 jBN0AqJ5Zp5790F+zTrbI7/5BF+aMgAc0LEoD+gz8Uwvfl4Be5Q/oXDhACOKD0IWgs
	 jyLHXj/pnq6rMC6p+mOi2aiDRZT+MWkNQgCjCWm0FIPk+Db+tJNKJK4rDqw7Zm9nKd
	 wKGqC6Ne0MjIvHfvaUwJ6glj+O+lPIxccea4/U4VrOYx3gq8HFeBn2V9neYV3SygtE
	 wTE0Tvx1/Wyaw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 05/26] fprobe: Skip exit handler when entry is skipped by kprobe_running()
Date: Thu, 31 Dec 2026 00:35:17 +0900
Message-ID: <20261230150245.82233-6-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261230150245.82233-1-mhiramat@kernel.org>
References: <20261230150245.82233-1-mhiramat@kernel.org>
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

