Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796039659;
	b=Ez62jdEciD1PunRoIJ7BLv4CCAcL0EmYvklYOoOcc/65+RAFAbAaKr8LTLoGnHHCEZ1T
	 al8S1yVo6/LSsUMlGq2/IlgADfEfTD6D2tm72hfU/TsovbPG7rrpfT+kRUnDAJ4Iwx3Vq
	 lBRwSIdhcR8qAKe4enrZEL/IyXE7nW/MgPMn3CDDvXch7B1UXVn1OzRRTUpJhp9jKlrj3
	 W8R39vwrvfHAvIrMpYpaq8Y8cUmOz0Xb7TCv6q7nAdlq1kdWcQ9c+xc2ZqYdFNnF/pgQw
	 EAFhR4GFjt3WR8yEOCOagneomaO5mINBsacSwhJJ9RZag7FgTD7+4tnyn/pi8Z6wdpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039659;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PBM6XcoxCg/JScof0P/KOylrrFhQwLOe1rRjlZF5vS0=;
	b=oo9aIoyfCqbQCe7ajUa+Z2DDRRzeGGtJKX4WXjnAHmb/XSdQDW4XNXTS+cBwD2i/fzdN
	 I4KS3LwMkQKgg6ISRe7apaHQBACy2I1pyfZtvAY180SDOIPtkrd88KYFWRYAtFCmIh+v2
	 rsxZchLvfNwYU7B3X+7cj14F+jDteFGkDmMjmqCju58xpg3bzpEC5FlDLdOM2xq+3C66b
	 H+mOk/NO3/oFuLC+ALgi8UBjuwNBHikmFcKXRQX1zQMaetp4puCzkmjsgmsr0MSkbRtOy
	 BgVvPQMl0gFxrbge9fto/bQhC8W/POdWgtucURNepSKXHZKyblEMDFacbfarFWmTG3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dlrY7zx7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 026C6606A33B;
	Mon, 30 Nov 2026 11:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dlrY7zx7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796039658;
	b=w4wdcPJv9uDuKULIhbZ2BM6+Du20tTX6DtwBpByKyjH8B4PHQTNiEyInQMkdbk9g50Az
	 GdPcgmsjfgUlauuxpFL3kHNdIVOgFVzC4R44HW8CBn/pfvMBYttFV2SXGPj6cs86eWogm
	 dtvQM0wjvPiVQOhkLB1IRc3MCASa8TiQmuEJuytcZck8X4wiE7+m4MaSUa/cHmksvAfY5
	 QISAIRc4A0jxasOh3es5WyD2MLRFI404nCBZ3jv0sGSNKhhIBVE+GmVGlOJwvxLfeoS3B
	 bngcQNR/k9yWXx9Oh7NUo6HemS/PLJtzGaWNXicaU+GDev6tJCf85dd8I7oHobOkb+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796039658;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PBM6XcoxCg/JScof0P/KOylrrFhQwLOe1rRjlZF5vS0=;
	b=EW9atihdB9gytuEZu6llc50rsFFnIJDb83vcArzneE8m4cS+b8s2rziVy3FS3/JwsOhR
	 Qfn1ztSeMmkM6AMikqQgtJaTp++HlKmspYSOo2WgIOE/Vht8nVVUPivUyOWwV0rSLd2HO
	 zQTrySSPxf2iyrtfMy1xVywZC6Lrzl+vYFxu/610gSqICkHbwEYZT8MNY7Y7zpc23K52y
	 RTx684a3Oy2o1P0KXH23DvlQUjKR8ZG5IXFbXwtzlZfXf6D8oNRb/iJ6P+06/JtiL7UyB
	 0YIBNumU0xrz3BrG7BRVmFUoLvFt3/pBEB5vl+1sVvjZiwBJDRI4P2ObhlVrtO17szA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0C39F1F0092C;
	Mon, 30 Nov 2026 11:54:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796039658;
	bh=PBM6XcoxCg/JScof0P/KOylrrFhQwLOe1rRjlZF5vS0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dlrY7zx7LVLEr9GFWgxjSGYDmpkU+sRpoantg0r64r64RMheb7AwvmZ+G5xPQAIyK
	 w7RBW9WyMfoTRAtPxmRwF7cb6S6JBB+HCB43Enu26gS2Z0rX27pqtqptm1jX/2yPQS
	 mggWPrzP8UTJIQqEzIgyehEcdJy5yCAoJM+mFYSsT6/elh5rJHlULS+Q4BKqF8xNE2
	 +H5tIIWFk4Oo9Kzv+Y5HzVw9Ys9loxrtZKPqnLDZ4+U/apVw7xQcF+BO3kSxpfqAK+
	 E9p+72LwGLy5kCjTq1rsUPlQY4aKQBiuwtYXAGHO2ET2QU0SarhcFICkPF2qcZCtXl
	 +p7/NLG6sVxKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8BAF44E800;
	Mon, 30 Nov 2026 11:54:05 +0000 (UTC)
From: Mike Bazov via B4 Relay <devnull+mikeba.sentinelone.com@kernel.org>
Date: Mon, 30 Nov 2026 13:54:02 +0200
Subject: [PATCH bpf-next v4 2/6] bpf: Mark programs that keep per-CPU state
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
Message-Id: <20261130-bpf-preempt-v2-r2-v4-2-bd28389dfd64@sentinelone.com>
References: <20261130-bpf-preempt-v2-r2-v4-0-bd28389dfd64@sentinelone.com>
In-Reply-To: <20261130-bpf-preempt-v2-r2-v4-0-bd28389dfd64@sentinelone.com>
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
 linux-kernel@vger.kernel.org, Mike Bazov <mikeba@sentinelone.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796039644; l=5156;
 i=mikeba@sentinelone.com; s=20261022; h=from:subject:message-id;
 bh=07bIBLsxywPKjxE5jtoIsppwONhtknwFb+Q3dnY+Qac=;
 b=WFRgfx5dAF7IFyN7silT2+Ud5iXwoSv0nsbUKDifg5c9vFFyQCHrjSQjhH9WxiwSC1PCJ5CxL
 v3KOES71AbOBUkKT97oEvLSSHCQ8kJJYrQ4f13WgEyDTGQPU1KehNcw
X-Developer-Key: i=mikeba@sentinelone.com; a=ed25519;
 pk=DBXcQ0qoCkgacRsRwT1JU7oOWpWSYuTyLiXMfNLcP+A=
X-Endpoint-Received: by B4 Relay for mikeba@sentinelone.com/20261022 with
 auth_id=1284
X-Original-From: Mike Bazov <mikeba@sentinelone.com>
Reply-To: mikeba@sentinelone.com
Content-Transfer-Encoding: 7bit

From: Mike Bazov <mikeba@sentinelone.com>

The next patch lets a second task into a tracing or raw tracepoint
program while another task is preempted inside it on the same CPU.
Some programs rely on that not happening:

- A per-CPU map value that a program looked up stays its own until the
  run ends: programs use these maps as scratch space.
- A private stack is per CPU. After the previous patch, struct_ops
  programs that request one are the only programs with this check that
  still have it.

Mark them at load time, so that the next patch can keep their runs
apart on a CPU.

Set prog->percpu_state when the verifier sees:

- a helper called with a per-CPU map, also through an inner map,
- the address of a per-CPU array value loaded directly,
- bpf_this_cpu_ptr() or bpf_per_cpu_ptr(),
- bpf_get_smp_processor_id(): the CPU id often indexes per-CPU slots
  that the program keeps itself, e.g. in a regular array,
- a tail call: the target runs in the caller's run and may use a
  per-CPU map,
- a private stack, in a struct_ops program that requests one.

Only verified code counts: a per-CPU map referenced in a branch that a
constant in .rodata disables doesn't mark the program.

Timed may_goto is not marked. Its budget is per-CPU memory that the
first insns of a run reset, so a run that preempts another one can
renew the other's budget. Marking would avoid that only by running the
whole loop with preemption disabled, for up to 250 ms. lsm, cgroup,
struct_ops and uprobe progs, which have no per-CPU recursion counter,
already share the budget this way today. It is left to a separate fix
of may_goto that covers all prog types.

No functional change: nothing reads the flag yet.

Trade-off: every program that calls bpf_get_smp_processor_id() is
marked, also one that only records the CPU id.

Signed-off-by: Mike Bazov <mikeba@sentinelone.com>
---
 include/linux/bpf.h   |  3 ++-
 kernel/bpf/verifier.c | 15 +++++++++++++++
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index fa7e1bca4edd..95e0d1bcc1d5 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2075,7 +2075,8 @@ struct bpf_prog {
 				call_get_func_ip:1, /* Do we call get_func_ip() */
 				call_session_cookie:1, /* Do we call bpf_session_cookie() */
 				tstamp_type_access:1, /* Accessed __sk_buff->tstamp_type */
-				sleepable:1;	/* BPF program is sleepable */
+				sleepable:1,	/* BPF program is sleepable */
+				percpu_state:1; /* Runs must not overlap on a CPU */
 	enum bpf_prog_type	type;		/* Type of BPF program */
 	enum bpf_attach_type	expected_attach_type; /* For some prog types */
 	u32			len;		/* Number of filter blocks */
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 3dee5dce18cb..accded7c9280 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -6158,6 +6158,7 @@ static int check_max_stack_depth(struct bpf_verifier_env *env)
 		if (round_up_stack_depth(env, si[s].stack_depth) >= BPF_PRIV_STACK_MIN_SIZE) {
 			si[s].priv_stack_mode = PRIV_STACK_ADAPTIVE;
 			env->prog->aux->jits_use_priv_stack = true;
+			env->prog->percpu_state = true;
 		}
 	}
 
@@ -13106,6 +13107,10 @@ static int check_helper_call(struct bpf_verifier_env *env, struct bpf_insn *insn
 	if (err)
 		return err;
 
+	/* A per-CPU value stays the run's own only while no other run starts on the CPU */
+	if (meta.map.ptr && bpf_map_is_percpu_map(meta.map.ptr->map_type))
+		env->prog->percpu_state = true;
+
 	err = record_func_map(env, &meta, func_id, insn_idx);
 	if (err)
 		return err;
@@ -13132,10 +13137,16 @@ static int check_helper_call(struct bpf_verifier_env *env, struct bpf_insn *insn
 
 	switch (func_id) {
 	case BPF_FUNC_tail_call:
+		/* The target runs without a recursion check of its own */
+		env->prog->percpu_state = true;
 		err = check_resource_leak(env, false, true, "tail_call");
 		if (err)
 			return err;
 		break;
+	case BPF_FUNC_get_smp_processor_id:
+		/* The CPU id often indexes per-CPU slots that the program keeps itself */
+		env->prog->percpu_state = true;
+		break;
 	case BPF_FUNC_get_local_storage:
 		/* check that flags argument in get_local_storage(map, flags) is 0,
 		 * this is required because get_local_storage() can't return an error.
@@ -13247,6 +13258,8 @@ static int check_helper_call(struct bpf_verifier_env *env, struct bpf_insn *insn
 		struct bpf_reg_state *reg = &regs[BPF_REG_1];
 		const struct btf_type *type;
 
+		env->prog->percpu_state = true;
+
 		if (reg->type & MEM_RCU) {
 			type = btf_type_by_id(reg->btf, reg->btf_id);
 			if (!type || !btf_type_is_struct(type)) {
@@ -19638,6 +19651,8 @@ static int check_ld_imm(struct bpf_verifier_env *env, struct bpf_insn *insn)
 		__mark_reg_known(dst_reg, aux->map_off);
 		dst_reg->type = PTR_TO_MAP_VALUE;
 		dst_reg->map_ptr = map;
+		if (bpf_map_is_percpu_map(map->map_type))
+			env->prog->percpu_state = true;
 		WARN_ON_ONCE(map->map_type != BPF_MAP_TYPE_INSN_ARRAY &&
 			     map->max_entries != 1);
 		/* We want reg->id to be same (0) as map_value is not distinct */

-- 
2.43.0


