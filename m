Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563385;
	b=VoZ2hft2KCDcJSiRMR4yzofH/16BKc6gJzuQWrQHOj8mzyYIB6fELYy8ZecAguwD5fic
	 QZDvtqctCZRbbamzH5yGHmUbgwW76lMBicofWpUmQ3lL+YxbMPuUkCdpHUwda88AqjBNq
	 NXJ1aWnlmLIyGMrzgzuCi8kuI6/PEHfg6UocExFvROs4S6ovIe5zPKmC+aUVDg3Dl/nb+
	 3qrLrOk1CfWuT4wVT+aGlpraKGHOkNsRaSkYEl6PPnJIf5McZfKiRBSzNdFw5On0YxlSA
	 zhWEuoSDwkW7yojqX7/xQ4sGd5owmSi7HXjoTJ76QlNkXPnFIku2jbiImSwnruGVXcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563385;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=q/JBdJY/t1XX4KRA9NZ8mj5+mJ/JJFQ4EUuf7Dj+zcA=;
	b=AQeiyERrwK6VqUMJd9amKkFsc/gAmbsl4o1XSJnDL8D0NfcvbPm7U9QQVs7GWv/PDFLj
	 nOw4KpyifgJhrZiJlRQU1CnNUkJUYdSRcf3i79gNk8Ibj5lK1leb4b99lX+HAtj+g0jv8
	 /Y4hdLKEYiqRGFl0hJA4p/Mu9z0yJDztaKvvElv7ZVN99WmyhtODqBiSlch8KBdcx4lDr
	 nSHWgWAcW0+c2g1Cw9wDGcewdOXNPsIf22gEloyo9/Bzj0XTQCBguH7p5+epbB7nA+PYe
	 mmao6U3S9SxtfCOVQ9fSJhwDFcwwMdyef/lmHaSssVlrNIyDQV/zdMkuDbneD7RbfMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERURjt1n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AB0606A335;
	Tue, 29 Dec 2026 16:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERURjt1n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 652A41F000DA;
	Tue, 29 Dec 2026 16:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563385;
	bh=q/JBdJY/t1XX4KRA9NZ8mj5+mJ/JJFQ4EUuf7Dj+zcA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ERURjt1n8PkYWuQo522TCRzbFbSUBm9rCpVX+zNB9HsKUan+hTY4g66rrx59DTkNb
	 kLZoa/bxZs8j/4IA3OItzzIAR4O5BzG1e5osUxaQ/H4XoWtxhCA1gwTRlhKrBrCr5/
	 prZFxMKyoz0f1ya0iWQI01XBLGgpUzVwmhelmpuEb3cShmNw8kBbOmaoEp08gUSCqy
	 qD/r+Uix2iHEzVGnUjLRnZZoIWi1tLpf0xMS2HHx1kNMiI8smdKR96Gv/ld40THBr6
	 WMZ0kDpb+4RUI1KUa7L26U3gEgM26KBd2tBr1XSxfDl2BWiNbF/+EEyKbAHIotYy8B
	 lHmbWOaHmneGg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH 11/26] fprobe: Avoid modifying fprobe fields on fprobe_init() failure
Date: Wed, 30 Dec 2026 01:56:20 +0900
Message-ID: <20261229155540.78182-12-mhiramat@kernel.org>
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

fprobe_init() mutated fp->entry_data_size, fp->nmissed, and
fp->hlist_array before validating every address with ftrace_location(),
leaving caller-supplied struct fprobe fields modified if initialization
failed with -ENOMEM or -ENOENT.

Free hlist_array directly on -ENOENT and assign fp->entry_data_size,
fp->nmissed, and fp->hlist_array only after all addresses are validated.

Fixes: 4346ba160409 ("fprobe: Rewrite fprobe on function-graph tracer")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/fprobe.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index c0d94d6efa5f..51c92cecb59d 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -957,25 +957,25 @@ static int fprobe_init(struct fprobe *fp, unsigned long *addrs, int num)
 	size = ALIGN(fp->entry_data_size, sizeof(long));
 	if (size > MAX_FPROBE_DATA_SIZE)
 		return -E2BIG;
-	fp->entry_data_size = size;
 
 	hlist_array = kzalloc_flex(*hlist_array, array, num);
 	if (!hlist_array)
 		return -ENOMEM;
 
-	fp->nmissed = 0;
-
 	hlist_array->size = num;
-	fp->hlist_array = hlist_array;
 	hlist_array->fp = fp;
 	for (i = 0; i < num; i++) {
 		addr = ftrace_location(addrs[i]);
 		if (!addr) {
-			fprobe_fail_cleanup(fp);
+			kfree(hlist_array);
 			return -ENOENT;
 		}
 		hlist_array->array[i].addr = addr;
 	}
+
+	fp->entry_data_size = size;
+	fp->nmissed = 0;
+	fp->hlist_array = hlist_array;
 	return 0;
 }
 
-- 
2.53.0

