Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563441;
	b=qYj629cHtPVlDJ3wZapjo3tra/mAgYtAtQ9AyyTYShBKo5swcHGBb6wea67VucVa4ovs
	 9zpSpkQUh1XK24Xv5WO6iNO6d/nBO46WaAc0Ms8QVx2oQAkHuKcBdYLKOIk6GAXBYivuZ
	 VYYYbdswnH9X00pl0IZlZJhu1ci0xYtgLjquhwnKP56AJ+DJv32aqFe2rnGfuOgTimTZ3
	 0OhA4nydSh91ocNF71dOR2jH9sfPs7xng5b9uQWCuId2AocDxcevbjgtPuRXXLl3THllh
	 eLV9D2SPtFVAHrix+GbDbegPKYmLYaHkCCWB+ZThrPXhv36LXi7MeZHmSXdOsXSmdAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563441;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z7+k9GTTVgbvMJfNnyquO47Ug+FyXzYV4LWMeGuA640=;
	b=u1liRmMwijeRWr5xe39zosp0QxIFWR17fwtE7aKLciTniQDtIMzEEWSsLiXwf2ElIsUh
	 i4PcqH69a1uTJf11B/ToTw//C9kfz8IKsg6PSoG7UlztXF0bvP8zjyHsIgDhCKXl4X7Jz
	 1jj9FBSVVnpQPHv2huRqzn+4ovKI6DF8ObmQN/brYxPKD+LuA3TKM59IwFc+VBrUopH+j
	 Ux5RuzyqjZR7mCiHzEE9OxPxwllw/O4+b64FZzD7YFDHxEaUQVOH2Bi4egUpN9RZE6IKX
	 MH3fwB/xTJgqW0JZoaEM50NCwaKkb7lYJ8TXfCJB5fgocHzkMP6Xh0mXi12FPwu8Xeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yv8EOCwH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF60606A335;
	Tue, 29 Dec 2026 16:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yv8EOCwH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A6AB1F000DB;
	Tue, 29 Dec 2026 16:57:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563441;
	bh=Z7+k9GTTVgbvMJfNnyquO47Ug+FyXzYV4LWMeGuA640=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yv8EOCwH2ICAToUFiHPk/csOblEJSwdpD6OkXvZsbwMEGAr60BF4l/nLU6+1yxghV
	 xkKkI40s3xo2LDY/xVLLkfzRuAcuhGVquBA9fCedpdu6v51SpaN+WSr3lj4Z9r5pwz
	 350Eh7kyxwgygV8J7JpLp6M40dM8r7hYgOSKQ0KF+ylZ2u/cPPxfdrLW34OeqTc9aT
	 Fsa9KQPCHXvt4nsCdH9FXRNt/n/P7S4dCLLNiF19cl8F6X6l+DCIFdUPN2pRXMGRRM
	 P26xcYe/JKoEMtO3eKwcL3SQc4HlY/4MGoW+wbhu1UNEgJthQcRG2uW2tLorPU6PwB
	 N3yPEOhS6aCVQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH 19/26] fprobe: Annotate concurrent accesses to fp->hlist_array
Date: Wed, 30 Dec 2026 01:57:17 +0900
Message-ID: <20261229155540.78182-20-mhiramat@kernel.org>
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

fprobe_is_registered() reads fp->hlist_array concurrently while
fprobe_init(), fprobe_fail_cleanup(), and unregister_fprobe_nolock()
update it without READ_ONCE()/WRITE_ONCE() annotations, causing KCSAN
data races.

Use READ_ONCE()/WRITE_ONCE() for fp->hlist_array accesses.

Fixes: 4346ba160409 ("fprobe: Rewrite fprobe on function-graph tracer")
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/fprobe.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 34e698d71f16..8dab8843111f 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -917,7 +917,7 @@ static int get_ips_from_filter(const char *filter, const char *notfilter,
 static void fprobe_fail_cleanup(struct fprobe *fp)
 {
 	kfree(fp->hlist_array);
-	fp->hlist_array = NULL;
+	WRITE_ONCE(fp->hlist_array, NULL);
 }
 
 static int fprobe_node_addr_cmp(const void *a, const void *b)
@@ -981,7 +981,7 @@ static int fprobe_init(struct fprobe *fp, unsigned long *addrs, int num)
 
 	fp->entry_data_size = size;
 	WRITE_ONCE(fp->nmissed, 0);
-	fp->hlist_array = hlist_array;
+	WRITE_ONCE(fp->hlist_array, hlist_array);
 	return 0;
 }
 
@@ -1164,9 +1164,7 @@ EXPORT_SYMBOL_GPL(register_fprobe_syms);
 
 bool fprobe_is_registered(struct fprobe *fp)
 {
-	if (!fp || !fp->hlist_array)
-		return false;
-	return true;
+	return fp && READ_ONCE(fp->hlist_array);
 }
 
 static int unregister_fprobe_nolock(struct fprobe *fp, bool remove_all)
@@ -1207,7 +1205,7 @@ static int unregister_fprobe_nolock(struct fprobe *fp, bool remove_all)
 		fprobe_graph_remove_ips(addrs, count);
 
 	kfree_rcu(hlist_array, rcu);
-	fp->hlist_array = NULL;
+	WRITE_ONCE(fp->hlist_array, NULL);
 	kfree(addrs);
 
 	return 0;
-- 
2.53.0

