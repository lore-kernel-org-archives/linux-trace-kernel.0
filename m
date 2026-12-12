Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797116548;
	b=SrV12B0+8Rg1H+Yef3nj/bP7yy6qp5xdzzbBLAjaNrdPUzrOb/yZDWScwpo7CeP2yny3
	 BQ5OjYqD51Zz5AkarwZMYtxoTAZ1vSXNUdwrJ0rGDcMVDC+sNfa3uE+W+b7Etnapa6nHu
	 JI7jnftR42p90Lm3jOu2fI9+5wRzvk7hGG8UXwO33nb/77KC0TBnIsraJzrMaCOFWNdKf
	 ZOC/IMM3JCZeSvpxuN4jLi+0ItzVz95wHtSSjF2kGuzbRLGM2k7EZAzKzXXXbU3KKGSbo
	 BA7qcp6t+XjytBzdbivZx99D8UFoQkWD2QNQrxVWrTHIVCqQxZuF5q0RYivwiYMqmVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116548;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vdGvdtOB6mhtPvHJW6ywrvQTNO4S86XuoJPGRHwVrnM=;
	b=bHhB46DWHqZ3QrYldQn1UBhrZoNEIHuqnpP2vKvwyRqTgSdnowjBEqoC95atEYeSk10A
	 hw2x+rsC7YD9Hns0UsQcidrgAtGGWoQYGOg6xaq7IWGzziUqCHOTmzF91iVV0axi0KTPB
	 BBOABRKOrORJX4+XsB4zIQzQg4lSeigphZe2bQKFh9t49q6koRj0TzVPXud/6fHp3tSXi
	 d9XSZhLeUT0OHbLdEJHtCRV1VsaSSo+GfUi2CvgnFaXb7jVhrALWioHDJgCWHaItQZzry
	 PuW+LqiYwTm88orTb3NvhsDH+wBLN6LqB2RQ4V2k1AVDW284vr3MhWQoupaIsxh99xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b30e7OV9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26743606A696;
	Sat, 12 Dec 2026 23:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b30e7OV9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797116547;
	b=B2nyNWUMEGJzU3P1Ep8Blh6kFhzWgkSgIAuFIrhc0PphbZhaa26mkBPnunbp/dGh5QBc
	 wH+YCg8taXDeV/N0h0I81NHerMKlwk94KPnTF5uUP5L3LZ9iW67lOlsQYG6Gvxte9BdJg
	 mI4jPuJkQv0ZzEu75tUKZTrYiZn1oFMQqIgIOQYT7G9i8HsrngdpO4PyU2UB+FwZ2oy8i
	 Cu19erH4IXDxcKJptwnNlPnnazeEHbLp3xiealVjOXuJ7Q2lDi0FCZhK09YeYYrXzNPEO
	 Oj1wTvLzy19svIWWEByP58y42Yuz5ImoNUzuhSO4uqbe4kTKzslT85WKUewoqmPK6vA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797116547;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vdGvdtOB6mhtPvHJW6ywrvQTNO4S86XuoJPGRHwVrnM=;
	b=UZM1oz5Nasg7p8jIvWur+aBDe8b9D/GXH5pQVGb2/D6iwfP6+Y8dZC/ZTRIkLYAneCEY
	 awtsFlnYcjTv/09nSoGH/KMioSEiF6HNlK2ZyPgxZdVtD502CJNL1Mo42r8TgVoIVbkX3
	 /uUTkZNWSIoyXt+aTfsqs5YGUeK94SWTVlFCyw1lys5xMX1ODANSfWgvnKzIPJ8uDi7Mv
	 AezqfD+yRjzlRw7Fyc+6PL2M288K8rSlZeHiknN4pIA29AVmirWrSGGCLS9I+uW5sZtxO
	 3tZeHcdWecbTjRFhD9Jn7QChCE6bebEDQ+ozjamVLB1aNdzp8aJ5WFq+h9ezfN3IA8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC2421F01564;
	Sat, 12 Dec 2026 23:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797116547;
	bh=vdGvdtOB6mhtPvHJW6ywrvQTNO4S86XuoJPGRHwVrnM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=b30e7OV99z5m2BgKb6NTseqCQT2H+e1kIkGR9S/9ve5jRgtDiJsQa5y1ResoVcBkM
	 eoUnOfHg2iawxk62EEtX32MKXg6HVxZsIUOLT8NPHulQ+0u/KVrRAcSB+eL4N4yjKk
	 Ef3ANrzeJiCwsZQRD+9LikUAg8+LgS+W1r7QtdKAtkCsXk2Uh8g2kCXKCRLvnS9wZY
	 Dqskn/HtdknOVP2Hv33pjfVcWCHG9O9HOsSEgMhf88s77G5g7nBDZ0oSc7o5F3XCVo
	 pzfQU5mBszIDClpUmiAZAiYnYe6xGqehah4qa20FHXYMseKujjnkIkGqBMJM70VzP1
	 oNMi9mx2DuHKA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 77C8A53106;
	Sat, 12 Dec 2026 23:02:25 +0000 (UTC)
From: Zhengyi Zhang via B4 Relay <devnull+zhang.zhengyi.b1.s.mail.nagoya-u.ac.jp@kernel.org>
Date: Sun, 13 Dec 2026 08:02:19 +0900
Subject: [PATCH 1/2] uprobes/x86: Emulate ENDBR as NOP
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
Message-Id: <20261213-uprobe-endbr-v1-1-fc7927b91c41@s.mail.nagoya-u.ac.jp>
References: <20261213-uprobe-endbr-v1-0-fc7927b91c41@s.mail.nagoya-u.ac.jp>
In-Reply-To: <20261213-uprobe-endbr-v1-0-fc7927b91c41@s.mail.nagoya-u.ac.jp>
To: Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
 Peter Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Zhengyi Zhang <zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797116544; l=3353;
 i=zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp; s=20261213;
 h=from:subject:message-id;
 bh=WEIoX6Nz6TanKT0Uqyo61HUawhQQyNMNKbrHeF/TQg8=;
 b=43WsqO6TROGQluRZHKy5x9ntgP8+Rnc6cUp3xtaeawPBUgK31OMfKK5oEdiBK6WhRsZfOTCSe
 Aon5Qjd3vYdBhsVo33gaBy8qrXsONM8sK4jA3cEu4gPNr5sBu25vS+8
X-Developer-Key: i=zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp; a=ed25519;
 pk=aKfDhjcFRLCdA0l1j8nexj59aNDwIexoZawys+SGsOM=
X-Endpoint-Received: by B4 Relay for
 zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp/20261213 with auth_id=1858
X-Original-From: Zhengyi Zhang <zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp>
Reply-To: zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp
Content-Transfer-Encoding: 7bit

From: Zhengyi Zhang <zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp>

With -fcf-protection, which Fedora and Ubuntu build their packages with,
most functions start with ENDBR64, so a uprobe on a function entry lands
on it. branch_setup_xol_ops() does not handle ENDBR, so every hit
single-steps it out of line and takes a second trap.

User space IBT is not supported, so ENDBR executes as a NOP there.
Emulate it as one, like the NOPs handled since commit 610f6e14c29d
("uprobes/x86: Add support to emulate NOP instructions"). Commit
e7ed9d9bd037 ("uprobes/x86: Emulate push insns for uprobe on x86") made
entry probes cheap for functions starting with "push %rbp"; with ENDBR64
in front of the push, that no longer applies.

Check for ENDBR here rather than in insn_is_nop(), which is also used
for kernel text, where ENDBR matters. If user space IBT is ever
supported, uprobes must not put INT3 on ENDBR in IBT-enabled tasks; the
comment notes this.

trig-uprobe-endbr and trig-uretprobe-endbr (next patch), M/s, KVM guest
on an i5-1240P host:

                    before   after
  uprobe-endbr        0.38    3.15
  uprobe-nop          3.12    3.15
  uretprobe-endbr     0.34    2.03
  uretprobe-nop       2.02    2.03

On the bare-metal host (Linux 6.12, unpatched), uprobe-endbr runs at
0.90 M/s against 2.79 M/s for uprobe-nop.

Signed-off-by: Zhengyi Zhang <zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp>
---
 arch/x86/kernel/uprobes.c | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f4627c7bd32bf32155dedeb9617e5114..7c2d8bb81573f389d83e3ad6a2ff2dc48ae6a1e3 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1484,13 +1484,41 @@ static const struct uprobe_xol_ops push_xol_ops = {
 	.emulate  = push_emulate_op,
 };
 
+/*
+ * ENDBR64 (f3 0f 1e fa) and ENDBR32 (f3 0f 1e fb) have an effect only when
+ * indirect branch tracking is enabled for the task, which the kernel does not
+ * support for user space; until then they execute as NOPs. Code built with
+ * -fcf-protection starts most functions with ENDBR, so this is where function
+ * entry uprobes land. Emulate it like a NOP rather than single-stepping it out
+ * of line.
+ *
+ * If user space IBT is ever supported, a uprobe must not replace ENDBR with
+ * INT3 in an IBT-enabled task (an indirect branch would raise #CP before the
+ * uprobe runs), so this needs to be revisited then.
+ */
+static bool insn_is_endbr(struct insn *insn)
+{
+	/*
+	 * Match the decoded fields, not the four raw bytes: a compare against
+	 * the 0xfa1e0ff3 immediate would put an ENDBR64 into kernel text.
+	 */
+	return insn->length == 4 &&
+	       insn->prefixes.nbytes == 1 &&
+	       insn->prefixes.bytes[0] == 0xf3 &&
+	       insn->opcode.nbytes == 2 &&
+	       OPCODE1(insn) == 0x0f &&
+	       OPCODE2(insn) == 0x1e &&
+	       insn->modrm.nbytes == 1 &&
+	       (insn->modrm.value == 0xfa || insn->modrm.value == 0xfb);
+}
+
 /* Returns -ENOSYS if branch_xol_ops doesn't handle this insn */
 static int branch_setup_xol_ops(struct arch_uprobe *auprobe, struct insn *insn)
 {
 	u8 opc1 = OPCODE1(insn);
 	insn_byte_t p;
 
-	if (insn_is_nop(insn))
+	if (insn_is_nop(insn) || insn_is_endbr(insn))
 		goto setup;
 
 	switch (opc1) {

-- 
2.47.3


