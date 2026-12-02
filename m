Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214704;
	b=J9wsLcds5x5Ub/A3rCds/+bhLxAn2kUo7m3m7s/v6qaCc+zggBqRXrX/uNGH3bcWleMi
	 u8rjdzoRWnWTsbaoKeuoaldYrRoMgV93g5ld77xn4WVXvoxY+CKcEYt/BcRRtzdTUSbFk
	 2W+bYxzT9v/aP3SMhhfyIqKYU4FVyy3mPCK0gRhY7RbGlofeY2I0NI2oRsHMrc1bLGK7A
	 7bpNdQKlwBBAaKBQQCyma00+2z6+LTncLijaQ3TzfCjOsViPYdKUjcBGK9oLKo1p36iQD
	 UagyKmlB/4ut3OtAIRImG6SBjvEEXhrwJXO9aUCFTnx8nQcMF8tkWx/H+IO7yonDzYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214704;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fC37SiKlFHim8FYG7nFoMqS4xvW7IKyW5hhxNCYxnDg=;
	b=rYoEIBe1qq7ToARlYKO71JkmLvW3F+I6jR3qkTkF8mJfsjnUzqvWhwVxGFu6RmSKUoJN
	 WZN9BX+4b14nsWqP4fRfF7uAvj6Iej4hV4Hb7cC7iov5gpHWDWRZOhbU7onCt/5ed/Ek1
	 OjEvCbT5mcNNi/ajQf9f3HrNNLN1SqYt8HdCHsyG0sEVYMpMeS1KiQp971wkEBKHBoVYb
	 Lb+OggmGuYuCcyJbHMhY2GGWI4Ti9X206m626nR6L9PcXcnnvPD0tqYqBfjytruS0NvA+
	 oedHvLFMSqAdzrDPuM05L52IjXKekx6E5xfeVCXXAtLLBD46y9G2xgnejhAR8hYl/9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcPZeVv0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A74F606A334;
	Wed,  2 Dec 2026 12:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcPZeVv0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C32C1F00896;
	Wed,  2 Dec 2026 12:31:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796214703;
	bh=fC37SiKlFHim8FYG7nFoMqS4xvW7IKyW5hhxNCYxnDg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dcPZeVv06OSqcYkLbw6RCxR8wenYl+oVFJwV0w8xMtsuhQh7cyiTh2Ay4pfPv9Z/N
	 Bf8sVjZr0XMaZie1AyHikH+WLgepbzDYfRO7Wli7ZeZGD5bMijSGaIcwAAgznhod18
	 FT4hKYOQUMvrMmfcj9lISQZSiXnWDbGBRwA+fJam6nmLTECUTMlOjoWn2k3V1+hjml
	 OXfmxqfG84a3av/78TC4WXFLx2LF4B1bHFpesNSk/z3HDWfw3ljDjgHKGIiL4CH56l
	 Wc3nzlhu9kMJtzdN9w4fZmHwFmjnZ3YX03qLgEYjZuTaZUAQeD4K60i/rXdE3RPb4U
	 TbcAM1kUPR9TQ==
From: Jiri Olsa <jolsa@kernel.org>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	x86@kernel.org,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>,
	Alan Maguire <almagui@kernel.org>
Subject: [PATCH RFC bpf-next 06/31] bpf: Use goto labels for error path in bpf_kprobe_multi_link_attach
Date: Wed,  2 Dec 2026 13:30:10 +0100
Message-ID: <20261202123035.10335-7-jolsa@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202123035.10335-1-jolsa@kernel.org>
References: <20261202123035.10335-1-jolsa@kernel.org>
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

The error handling after the link is primed repeats the cleanup in
each failing branch. Use goto labels instead, so it's easier to add
another step that can fail in following changes.

There's no functional change intended.

Signed-off-by: Jiri Olsa <jolsa@kernel.org>
---
 kernel/trace/bpf_trace.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 7b9bd6f560a5..c546e1d41be0 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -2943,21 +2943,22 @@ int bpf_kprobe_multi_link_attach(const union bpf_attr *attr, struct bpf_prog *pr
 	}
 
 	err = get_modules_for_addrs(&link->mods, addrs, cnt);
-	if (err < 0) {
-		bpf_link_cleanup(&link_primer);
-		return err;
-	}
+	if (err < 0)
+		goto error_cleanup;
 	link->mods_cnt = err;
 
 	err = register_fprobe_ips(&link->fp, addrs, cnt);
-	if (err) {
-		kprobe_multi_put_modules(link->mods, link->mods_cnt);
-		bpf_link_cleanup(&link_primer);
-		return err;
-	}
+	if (err)
+		goto error_modules;
 
 	return bpf_link_settle(&link_primer);
 
+error_modules:
+	kprobe_multi_put_modules(link->mods, link->mods_cnt);
+error_cleanup:
+	bpf_link_cleanup(&link_primer);
+	return err;
+
 error:
 	kfree(link);
 	kvfree(addrs);
-- 
2.56.1

