Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738628;
	b=h9+eyxxOMjQlKOtVVwd3GHp8PIqMssJfRdmvt6ZeOvrjT/vbkBVYGEImsG7IBN3qZ/Y3
	 3TxsXDmybGEktTdBvOGsAF61gKdIh8eix00NgRaJCk5nhH9tOdJr6UwYu4v7x6Qv9F6kY
	 jyeHtvqiCUTCQv6ucXYKa7OUwYOLWg2ljURDSh4Md4nTScQ507KdQAXY6cd5Hp4lL0lUc
	 xx5EdPg27Nhpg9YwfxMuIhpEGhcXv0SewkLHJ8kwJSVhBlddb4ahLNlW7qrV7CoKInTZ0
	 2t4++ePitRULIdOZaEj4T4AtljVd6ntOU0MNvqfaCy6k13SNOf2NsvyTUT+wrMYh7Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738628;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g37zUjmkUycPLVWaLtWUZ3m3dN/xPpRhbKDTfkEU6lA=;
	b=llZLS+EqKX5G3YmoVhvNZlbZz0wD/IBaUonyQoSV8K7Nd0CfyvVGGeStQ2VKo55mDEDU
	 qLtPX4ptLHKLWbTZqZxxkX12shAd/gDA3h+WpDIKDojSyeV1BeVNmkLfejCQ/rrIVU3YG
	 ODZFJb+amAV1VcVOcF91CcVBTRsZBUMNynFrG4APio+8Em0Gh8Tnl3F09/qpfHHcDs6xD
	 Jf0yeJWK6XnySC+dKUlAdz+8lzNz66PfXEJEDfOPoO04azzg+daKE6yWTXG4eDqLnsMl9
	 ZM8+gw1TXAR/MBDO4BczyqX312VO7jPoARtiQKYmsHCC0+2cmJTFcARKQmUTlDgUW9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ha1YeXyO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0FFE606A683;
	Thu, 31 Dec 2026 17:37:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ha1YeXyO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C567D1F000CA;
	Thu, 31 Dec 2026 17:37:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798738628;
	bh=g37zUjmkUycPLVWaLtWUZ3m3dN/xPpRhbKDTfkEU6lA=;
	h=From:To:Cc:Subject:Date;
	b=ha1YeXyOG+I2nRWA1CWaeQR3vnzcjugc6m6roOQpcst1uNw2YL+NuCQNo/MkQ9RCC
	 doX7r4Yhgc/GURGF3rf8XJjqQK3DNAzFLvVm2JElXlehIsGtN1jDpLgYt79i4slnno
	 KW6h2ZbaQUbTIHDMOLsVr4scK4OzmpvgKpAz270mB86RAOhGLwxvKgF/shvYf6DERd
	 1O14q6qxUV9erYqEoPEj9tntGIg1gILyd7tzaVRxNMOoIxQnDBl9tGge8I0Xsn7sQP
	 BrW+UO4GczslhQOY5cOzPEvwd3LYuABx155RGcimkWRVOsqrC0ZsRPw9BOVB4iOK82
	 rqQtAtZcIvRYA==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Rong Zhang <rongrong@oss.cipunited.com>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	linux-trace-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] MIPS: kprobes: Ignore breaks from user mode
Date: Thu, 31 Dec 2026 18:37:03 +0100
Message-ID: <20261231173703.5291-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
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

A user program can execute the breaks of kprobes. do_bp() passes break 515
to kprobe_handler(), which loads the instruction at EPC without an
exception table entry. If another thread unmaps the page meanwhile, the
kernel oopses. No privilege and no probe is needed.

kprobe_handler() also takes any other instruction at EPC for a removed
probe. With break 515 in a delay slot, or with the code in the upper half
of the field, the program loops instead of getting a SIGTRAP.

Leave these breaks to do_bp(), which sends SIGTRAP as for other codes.

Fixes: c1bf207d6ee1 ("MIPS: kprobe: Add support.")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
Found while working on fixes for kprobes, which will follow as a separate
series. Tested in QEMU. A reproducer is available on request.

 arch/mips/kernel/kprobes.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/mips/kernel/kprobes.c b/arch/mips/kernel/kprobes.c
index dc39f5b3fb83..f934899c5e89 100644
--- a/arch/mips/kernel/kprobes.c
+++ b/arch/mips/kernel/kprobes.c
@@ -430,6 +430,10 @@ int kprobe_exceptions_notify(struct notifier_block *self,
 	struct die_args *args = (struct die_args *)data;
 	int ret = NOTIFY_DONE;
 
+	/* User code can execute our breaks as well */
+	if (user_mode(args->regs))
+		return ret;
+
 	switch (val) {
 	case DIE_BREAK:
 		if (kprobe_handler(args->regs))

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

