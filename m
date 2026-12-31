Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720730;
	b=zeqnzsZcVUpj1P4YTiaBocSCox6VEO+BqXsV+wKRJQKTwWotRImubblaV9YN6yfxzwkN
	 jCBGOeksvaYGIJeN4WU95jC0SEi7GT9qfCBykzkN7crJiCTc6EkPRM+vDvefDtDxPqmfT
	 y+puYWrwP3/05AZAr2uOtjWk9xxOyQH20RACwUeKaOFgbZZE96nNWyKVmu7SnSYzjXKBf
	 76wffYM251wmcYk6PQr3nRAzNi0PEDdSe+0vsNtCLp8jyC8T5AIjZrto/DboUCUy1/vtn
	 Vt1sFmT6Vzb/59hJgQXwc+P61dEDLpaPaG5McrI4CNlv9rgBSY/+zvBWAXtiRaDHXyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720730;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hnYazaODzXWrQl+yRCWMdOhANb4fdw/MXfx++7fOodQ=;
	b=eAmS5XHapxS5h4zZYU6DCM5c2twZpQrojP2Am1GQ7CO66d8XwR6D03XWiF9pti+LXH0P
	 IlQk/8ENH+QvieTo/MZyg+2aZf12riJtW/o0sP5K2CKw5tDv9Je4XeiR/MedQ8dGuYo4s
	 CWN720disrELhPrQ/+KD9XyXLbWMyGvhSSb5c6Y3AQJ4wx8/d61pLuso/JBmPxH1HCss+
	 KDL6GCRo+1hf5bkw0506Mjo6WwQowiidGaElXUPtm9gJNSHDFJEq6hdEHHdl6HaHWRIHv
	 koDwjCmk8mp0fPBqmaa2ED1a+iXd3hGmBAa7/ZmkjbO/xbX4CYoHBJDXz7/lGwXo2Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBypvvLz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBC0606A31F;
	Thu, 31 Dec 2026 12:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBypvvLz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A85441F000DA;
	Thu, 31 Dec 2026 12:38:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720730;
	bh=hnYazaODzXWrQl+yRCWMdOhANb4fdw/MXfx++7fOodQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oBypvvLztHqOsOPlrddXpWLwCrQMtIJcFaPpLo/2FXXG1AcQlbC/36C71gEmG0mVE
	 Yfruu+br8kR15eE1HN02giEUkmfDnItk7kZvOo+oZK979U4glBNG92sc/t/Nxs7Rb3
	 vVDhDljhXgJIgtYc0VYXK8VkU0OI+HbLSthJQ5ZmLKiRiNI8lsFLau1DdT7J5GfaOM
	 EYJ430Fp0yI3TTnbDVRQ5PSpp7AoT777sOqaPqdLGPWWV8k56nXk2oaxsI8ccyVnr8
	 jCDBq1UBVbMrycyfbHsAYVQvUM3550vA44e9b1SEZhFDX/ehMc7C+JeWTS9YqKn1n4
	 VX8XSDA5oXraA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 05/26] fprobe: Skip exit handler when entry is skipped by kprobe_running()
Date: Thu, 31 Dec 2026 21:38:44 +0900
Message-ID: <20261231121228.93954-6-mhiramat@kernel.org>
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

