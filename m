Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796217349;
	b=vo6PM8owSqvd92hQF90Yq00iw1ni12Tv2ECJU+MS+uJquioyxkVsiJ9kOSy64v34ehj+
	 ieUENqwWgo6EoMtVnyIrHzGuS+VGSNWPNNnpMuBKIDj0p//ReABpANeiE+s/SkfYhx81n
	 NZHr1sgP8EYqC6QWMTkOtjqx74Pyy9B0p4BZKqwzIvAo5T6Dku3Y1vwEusZmN31tmUREC
	 BFqp33MWzM0edk/PCKoIz65L5JD9XPJSHF8ID17uZ2ENbrsPYyfvCTkISN7Za79i/Esmf
	 MVRq0+Y96sloLynRbJtxO7DmYZzVy/SlF3+R/6k9HWeSysno1x+WdnyP6XQraH+adDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217349;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5YF7WVD6r0arNqZQXi6iz8ck8TLUqhQb7RK8GGDUl3Q=;
	b=chf/3VspuZMw+Sx3J3Qsgf0J28UXoKWdp/ROHen+dwqVNR+uYRixuXONL2Wlm4R6Kfxb
	 vq/Db3DzmpgdnZeZ2FQzzvsysPlr1ABgEa/Z0pFeetHoG3WbaGOGmCQX0fhV/UKzsHi+G
	 TX+8mj8I/g+F4QzEzRvFRNScg2lwV9SoZ9HBwVL/a1B3mwdmZ9WJiIgfrrBuLH9+iqMho
	 qgU7s+HLYHl57Ep5dTIXojthFLqHW9yOhmr+Ti12uSWfVQMses0Xgcnf0ctiNJmtj/m5/
	 ycew9JopVvqpKOSSAgwJ6+zWAMiYUEnIkOEjUVtpJv4+YAKaT+3UvNpmhcKvVHTuW5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LroyEoWB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269A2606A329;
	Wed,  2 Dec 2026 13:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LroyEoWB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796217348;
	b=2zSqQi6fLTurbAx8Nb4pj98qJSKRMyIh/51YWOYUejLW4Et2K1UFGQ4Hqj6b2QaDhK3/
	 fYbxuOs0TU6WOaWS/TTbs4EbRp9LAhInTTPRXk+F9SuoEut6l0BYtsfit0XDqlENsdmpH
	 yaNJifZqSZA1K5yk8A6zKPWjE27QZmFbCgYvp4Hy+g2y8wbiWwwCaQv69015ih3RFj+zU
	 A6201nwfYRpAOUm3qroj0xK4YKzzfgUXP0mf1D4UO1DzkZ43aFlrhHQxaTj5b0gdjUncI
	 2j6OAjz6F6AYGM1kBR8wzQfz3TBbqCEUST4JHVVWrMgeK0c34U4LtOq+frCCGrnntIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796217348;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5YF7WVD6r0arNqZQXi6iz8ck8TLUqhQb7RK8GGDUl3Q=;
	b=JpZ6Mu9leLIFxGV/66SFpDxbvwz4F2UDppq1Kwwjw9kuh8K1ApHZzFrcHM7/YnrTa4oF
	 EBEbO21atTa9aeTOM51O5qyWUoSsKxY9/kSczRfvgS8dwKJztvzw+VMAj1dxoX9ysxGtJ
	 4oSuVTzFjZZ4q7C5Ec0G87bl907coo6V9wZomJw7qdDafHs8qFYztcHJGfog4Y+5rcPQL
	 lq2SDHPed4aPb15Df70JOOsLwJnwsCP1wzOsTQlZ+NOcS92xDCLue9vLQZhtwXCuyOQIX
	 L1sHT8mNTRDyY1W66S6SxyueNKQzgccjr+9y0+8XAjNKnif4xKIKjWn9YDWIKtEZ+ig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 392781F00896;
	Wed,  2 Dec 2026 13:15:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796217348;
	bh=5YF7WVD6r0arNqZQXi6iz8ck8TLUqhQb7RK8GGDUl3Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LroyEoWBRqJ8DdtjTASkUxdofa1PnlD3/Yih4jpoM5uLqoRAi+8BMWPQr7UI8BNaa
	 NDy6v6zi8kCANlaphtaarknjM0ljN6aKwo2bo1cZYdDUJRS+YTqygLy8B19+TNUmUf
	 YCe8stu51HutBVy0Mq4E/Qa5bjdqIAkAPnuVc+PtE6dyiTqfEZZDjqthj7jTZK71zE
	 G6/JJ9QgBuNZU27/SNCg9HgVro20+1+8Zau3frusS2D1jUrn9MBayaDHhq9zOs6XUs
	 ZLrmBbTFc7EH3xEx5GRMhoNOyDzgxVcHpLpDl+zODpZ5t5IWrb8GS2MyViHeJ+PrtM
	 zBb0A4KmLQLMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B9B6A4F3F1;
	Wed,  2 Dec 2026 13:15:45 +0000 (UTC)
From: Mike Bazov via B4 Relay <devnull+mike.bazov.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 15:15:13 +0200
Subject: [PATCH bpf-next 1/4] bpf: Refuse struct_ops programs with a
 private stack in prog arrays
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-followup-rt-stops-v1-1-22562be9ddb0@gmail.com>
References: <20261202-followup-rt-stops-v1-0-22562be9ddb0@gmail.com>
In-Reply-To: <20261202-followup-rt-stops-v1-0-22562be9ddb0@gmail.com>
To: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 JP Kobryn <jp.kobryn@linux.dev>, linux-trace-kernel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Mike Bazov <mike.bazov@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796217344; l=1345;
 i=mike.bazov@gmail.com; s=gmail-20261116; h=from:subject:message-id;
 bh=Wa1r9ZiQ4SmqYMS6e15HHxwusc7JyIPGILpYpyrFLZg=;
 b=JHBy3h561h1fPxDjEcViYV7pWi+NkV4ulwz7YauCBb8ckegh0pCgTFKFzc/ZrMtVD8Badtot4
 PTCcg9CMBihB564YHo0KTLTvlqlWgW8tLmAHHWdPIneKFFj5OMLF4dY
X-Developer-Key: i=mike.bazov@gmail.com; a=ed25519;
 pk=Rr9fagn0pNA+bs8tgc6DXZpRAhl/maU6BeqkttIR7DA=
X-Endpoint-Received: by B4 Relay for mike.bazov@gmail.com/gmail-20261116
 with auth_id=1544
X-Original-From: Mike Bazov <mike.bazov@gmail.com>
Reply-To: mike.bazov@gmail.com
Content-Transfer-Encoding: 7bit

From: Mike Bazov <mike.bazov@gmail.com>

A struct_ops program gets a private stack only if the subsystem requests
one, and then its trampoline runs it with a recursion check, so two runs
of it on one CPU never share the stack. A tail call enters the program
past the trampoline. The caller is a struct_ops program of the same op
and has no private stack, since a program with a tail call gets none,
so it has no recursion check: two tasks on one CPU can be inside it and
both tail-call into the target, which then runs twice on the same
private stack.

Refuse a struct_ops program that uses a private stack as a prog array
element.

Fixes: 5bd36da1e37e ("bpf: Support private stack for struct_ops progs")
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Mike Bazov <mike.bazov@gmail.com>
---
 kernel/bpf/arraymap.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/arraymap.c b/kernel/bpf/arraymap.c
index 508706d0c36..564a736275a 100644
--- a/kernel/bpf/arraymap.c
+++ b/kernel/bpf/arraymap.c
@@ -1044,6 +1044,7 @@ static void *prog_fd_array_get_ptr(struct bpf_map *map,
 		return prog;
 
 	if (prog->type == BPF_PROG_TYPE_EXT ||
+	    (prog->type == BPF_PROG_TYPE_STRUCT_OPS && prog->aux->jits_use_priv_stack) ||
 	    !bpf_prog_map_compatible(map, prog)) {
 		bpf_prog_put(prog);
 		return ERR_PTR(-EINVAL);

-- 
2.43.0


