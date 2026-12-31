Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720935;
	b=xml7fKNeUnYE6vimQyfziGIzeJWOP+fNv40NmmclAgcD0X/TgWUDCG3pspycmipJv3yO
	 eIpSGlHMSI4Bf93cVVWI2+bkMHWyp8ns8gtQoChWq8TialblcYuIVS7YhwD6Nt6GTbwk7
	 PmSH+ZjHJgwU0cbC5+xb467Nnn6kw2+7cBF94HCtc56inB5AQ/rG+8t9Fs+nP+8x6Hcjt
	 MmusDIo3AkREm43x1kKbleF68GBgi6a7S0ip4gze2EGsampIEmIj0NBOhAp5IQUyX1Gr8
	 nPyTbjGCHl9rcws1bc4pnh9hNS7pap2Hm1yQhIZ/v8HiERv92VS+DzVkqxuo0kKpCCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720935;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=A4C0lMVqH+g7CpgOIDRQpom3FfV5TPkoUGlXRCaTILU=;
	b=u5S+eMH80hSJf4gqZUmf69IPxLeFz+qfTdsLMbU1YKWf2MNlQygeI7TY1rZsj+L/F0cV
	 ApXLJ8m6pagr3j8iifj9LzGhhESvLG+gfl1cohzquL2cVHfKefoaQwyb0oHMekpoHXWtw
	 bkhkfO0VfWhQ7Ga/9Q3vQWXxvZqANzsvdm8wB07BnT6B+mlmcNoJykHMVZEk8Lba472Y4
	 tf+rrM2Rout5qI6azceWSqKiPVBZAlbFMS4g6+jfewhwXcqkZUW7gCehHCCuguZGZcNfs
	 aG+/kH97qfQOVjite5T48xKzaEjVKl1FFMq1DjF/WiMAnYUg1zFMkZvbSfW8f+r60Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZigOAyc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99E5606A683;
	Thu, 31 Dec 2026 12:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZigOAyc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D10B1F000DE;
	Thu, 31 Dec 2026 12:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720934;
	bh=A4C0lMVqH+g7CpgOIDRQpom3FfV5TPkoUGlXRCaTILU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LZigOAyc/28dxeRoX8igtvsEL6q59WaQB2idSwfH5D5mTxSqEhooDnDNGvexGTn8T
	 60joc04bnqbRvI1dTcsv8ewG9mui8iREUWle8W83m6PZDs/5ynpHINGtrhz6kV1rAQ
	 DePks1qSmmC8Y2SkSarhqLzNrplzjqp8/6bV8hoc0xLG6p/VwrKdvne8AF/cZABSc/
	 Ijjm7ygumxsqqOlbo1qhMh6OoWI5kdtmWCygwcsp5BBumnP/8ZqI6mcbw/q7KpRgq0
	 GKPes/zVrTzVLF8mKzb4V5f0iwNPTfokXEj5qMQnDg8Zw9j/j3ATuyKWj+minDSoD7
	 8y4CgW829gPdw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 24/26] docs: fprobe: Update shadow stack header size and nmissed description
Date: Thu, 31 Dec 2026 21:42:08 +0900
Message-ID: <20261231121228.93954-25-mhiramat@kernel.org>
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

Update Documentation/trace/fprobe.rst to reflect the 64-bit shadow
stack header size and current nmissed semantics (shadow stack
reservation failure and FPROBE_FL_KPROBE_SHARED skips), dropping the
obsolete reference to fprobe::ops::flags.

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 Documentation/trace/fprobe.rst | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/Documentation/trace/fprobe.rst b/Documentation/trace/fprobe.rst
index 72e0fd9e1808..acf96ad9e2e9 100644
--- a/Documentation/trace/fprobe.rst
+++ b/Documentation/trace/fprobe.rst
@@ -138,7 +138,7 @@ Since the entry data is passed via per-task stack and it has limited size,
 the entry data size per probe is limited to `15 * sizeof(long)`. You also need
 to take care that the different fprobes are probing on the same function, this
 limit becomes smaller. The entry data size is aligned to `sizeof(long)` and
-each fprobe which has exit handler uses a `sizeof(long)` space on the stack,
+each fprobe which has exit handler uses a `sizeof(u64)` header on the stack,
 you should keep the number of fprobes on the same function as small as
 possible.
 
@@ -179,20 +179,13 @@ The `fprobe` data structure has `fprobe::nmissed` counter field as same as
 kprobes.
 This counter counts up when;
 
- - fprobe fails to take ftrace_recursion lock. This usually means that a function
-   which is traced by other ftrace users is called from the entry_handler.
+ - fprobe fails to reserve or fit data on the per-task shadow stack for
+   the function exit.
 
- - fprobe fails to setup the function exit because of failing to allocate the
-   data buffer from the per-task shadow stack.
+ - fprobe with `FPROBE_FL_KPROBE_SHARED` skips entry or exit execution
+   because another kprobe handler is already running on the current CPU.
 
-The `fprobe::nmissed` field counts up in both cases. Therefore, the former
-skips both of entry and exit callback and the latter skips the exit
-callback, but in both case the counter will increase by 1.
-
-Note that if you set the FTRACE_OPS_FL_RECURSION and/or FTRACE_OPS_FL_RCU to
-`fprobe::ops::flags` (ftrace_ops::flags) when registering the fprobe, this
-counter may not work correctly, because ftrace skips the fprobe function which
-increase the counter.
+In both cases the counter increases by 1.
 
 
 Functions and structures
-- 
2.53.0

