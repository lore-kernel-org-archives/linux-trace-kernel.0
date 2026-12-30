Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644963;
	b=ArgeWi+foM8VBtC9ci38UrZLe1WLrNRqItD4zO+d3ztMJcnbQZlnqm9UFEkDPG5XD4tp
	 XON6VvKPiXi/DYozoebE/sE1j0+N21PHSttzq8dk7xFPo3q4bYRonATTpGRqIPG8VrDGl
	 YFs6qZzFugSuu/wcvRPBxy87hwVtVkRSX0Ei++st0CNQy6l3xU7+JwP0ZTj20nKtIsPJ4
	 lM0c2jm33IYMaReEp8zygestFAqJAnJBE3uGqKkNMHwlVCCEYigYR+7+OV6dcIzPhSaTj
	 PQON0TBBizDMECA+cVvxtS7EHayVLOsGuzUtZc4ETsUSiE8LFRwQpMh64Kukxt6GCXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644963;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=q/JBdJY/t1XX4KRA9NZ8mj5+mJ/JJFQ4EUuf7Dj+zcA=;
	b=wB+QGssgO0gYALhtVVYn6PjAphxZfUy07EuS0X5zZMn93lJqjTj0UB2V5gBL69NQObbB
	 0n6XxLBgX6FlvVVUtLnqG0MlM4+A0RkX6HF+K5f0KxMRJowYmMX03HYQ3oGGP2aDMeBhC
	 qZ0wS1ERKjyWe2OZ5hv/j05W2b001nlkF7gTt8/K94zTBMVQfi+CmnF2xa1xA2dW4cf3+
	 fAzc0Ht9e5zbC7QtzaTi3ziad6PJhs7QDl8NAklQJpuj4kjVtHw193pd3PGWJFeYkv+6u
	 5G276XKMwVNoAZYa2XtBVsmGjDT34KGvXEJXuvXboRPa7dLpxv/VcGw8ypqG14jf4eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CzAtJZvP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC6D0606A683;
	Wed, 30 Dec 2026 15:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CzAtJZvP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 547FF1F000D9;
	Wed, 30 Dec 2026 15:36:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644963;
	bh=q/JBdJY/t1XX4KRA9NZ8mj5+mJ/JJFQ4EUuf7Dj+zcA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CzAtJZvPwS4HiICgS2Zm/kReNLfjSgLGW+6WpMgc3tQvhJ0Njxc5lMApEGbZrIoqk
	 f/Zp7eN+6SyttUyEbMxB2+aU2/43NBgMmFohO4nvCC4lPsyxGFguCKzLtxDcCHYVpb
	 CKQAlpQLjazHAhS4TXgALA1PwEN/zzgdiTGOcxYS1m4OiU8g2H6gy/HehvfRgu9ZzU
	 DAxVhtSYLmJdwOPv0YDG4X1uKCoZ9b2JzN6kjctn4lGen8D+j/37JhUiNz/EQZpzRl
	 6QQ9fzTv6QN8mYI9MRxyr5GuI0aHMHQYLHYGOmfL5U4ZuKzAOEcmpB2q7Aq4th1lf9
	 1v7fZFu6xoTcw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 11/26] fprobe: Avoid modifying fprobe fields on fprobe_init() failure
Date: Thu, 31 Dec 2026 00:35:58 +0900
Message-ID: <20261230150245.82233-12-mhiramat@kernel.org>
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

