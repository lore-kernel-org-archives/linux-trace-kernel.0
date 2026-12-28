Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442527;
	b=oEr/aU0SoKrFTOQTH0HxI39OhYz1AdZHYj1SCbKVj9AqsqfJ3pJzB4n4JAROGi2iyWUA
	 7mR/vKHBDYF+95QYHQJob0gBpLGwJ3vun4zCxPhS+GMI1OaV2bw6WobMHGZPh2CUL1TwC
	 9AEE22/lkw/3Y+Z3aU7TDUFc1Do9YFbyOP34HPJwYAUk5Jeib3/+RXdaMAS/i7ROrkm3Q
	 ILYSS30z/0jAVNEheOuY23DODevqLulN8TMLpGP9AUHsq1Q/+ayn70scQL1ieK12Ndt0m
	 4FPcndbBbnEvjCFTD423Bl1YJ/vyGcDmALFDmsGnCHUagwEEJt19VmCLGOevDxBqLAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qseIrDHEKE/4E74KD6x3KHKMVn6nmsu0BCPHfBmQ2VQ=;
	b=ey4qHgf62c6St01d61bdbbI8Xem7twdiEUck5Q7NqD+70YWTnA3rPReM4FQ2u+nSKPb3
	 wzKaB+9/bgISBEeDualBH2W2CwYecsEXpnR6f9FuebJ/C7aB4GZSfqxGIkFsDQwPFkR6w
	 ixlxO5psce56WIQhQVvE6M8KFVp5BN4yyB34fCJHeU65q0vVp5itC25Iq5EOichPAKQnL
	 UXzcWiI9oNCTYZwBL6W6ZPiMn3CLEtLYx4LwItqVuSpOBxjiXDgsIFsraie6ypVD7hpQ1
	 VpoLjejNxFLwj7PQSyg8etUMsoSyvKruDL9Ijmdma6rucXbOptYTxbqFcQ+8Liuf/wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ioF93p/0";
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF61606A682
	for <linux-trace-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DF61606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ioF93p/0
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-92106d5371dso70365836d6.1
        for <linux-trace-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798442526; x=1799047326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qseIrDHEKE/4E74KD6x3KHKMVn6nmsu0BCPHfBmQ2VQ=;
        b=ioF93p/0qMR3TDN/sMMzjcXjRHyi4ICQOvAFhMCJANwnEHPZrfXe4k0n/Y713XHytJ
         DUccOjHB3YxmSEkJY++wwXMhi9Ls9NQA5K7b6sCBfGtlgJobMWbH7Z1TcKU7Wf1igc9F
         dKhKQKaAIw6OMfGAmY72be2MSMBIseBMBYqoSsssE0LfBFcXyxLLZlRFPBuYtxbnSloi
         0ChLYrJn1/y7uF1ewRM9JhkHRfHRLp1lHn05mq8tMJvZ3NfLfGnoicY9bupE/06mMY0w
         jg+WoQ7yaveMPw9SRXHHR/exE8aclSTOWe6clijwydxgx48YL96i/lqPBl3B2RvGaNud
         B7tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798442526; x=1799047326;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qseIrDHEKE/4E74KD6x3KHKMVn6nmsu0BCPHfBmQ2VQ=;
        b=EMLvsf4WG3Y19dAfcH3Dqx3kiwvaaUByYOkIDisfh8FxGn5ejGWjPgnvrqGm63eLdu
         DkaiMGKMeK74PGZG7J3MK+qHgIEmVm3PdTjPjrVOgZxC2eYcFbNcwC2N2Cv1IXOYL8QW
         1dDq7CCipmpMJGetth/Z082l2loUpYPj4t8uHEgqAykHw0V1ha2meVXKogA9Y2OKeCIs
         Ck6gXw2KZ9QC+HSVZ/46ZTPhIw8c1NC42k7cijfdwYeyfw10TKLTKKP/47rG/QYu80SI
         mlYaMl/1wVY+aUsoiX6YLvbifBGejo8FlfjGnuXw7kje2DKrrprz0tYZyUcte0ome/Lg
         VHug==
X-Forwarded-Encrypted: i=1; AL+hErFGnu4UEOrAavqtzLXaPsABpOQkIjs79PZXGo/GVxnoeyMJzVkuTXTGLmfr5+gYTQexk07M16xMuEos90O5ZirAJGI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEul8lSG8zkmDfjEK1Aj3tfpCn8IejVq1rvsFiSiv1Rzy2zgoni
	tw4u+zufH1gRBcfotb7QC0rVzOS1jt+pdIixmSkH1Mox2eaOeBrohGh8
X-Gm-Gg: AZFdTZdcfIEk2N5DdJFlpNGErW/J5JpJtr5sjRgrhQieUDNhBxsUHMGYT8PHO1YBBk/
	QnLaZGTwrEpC81UrzrepsLeCC3RZDQLydAtmuYWQfKWSgKJCs6n0PLNMyVeGiYZwoWXxVR9jGoH
	LoGpTw6egmzJDzUl0ttNM57Z1EluP5A+XxH1gCtExlldeuUbTEMirrRxQvl1iCs9flKlw82g2sd
	9DNWSPc1lGIeXEwr1h/4/YMR0aRwmuGfGiwF9mFQhzndxuYXbiiyYNaWs0jev26V/ylFH9FG6Bc
	jHzvbIPxrltrQadgLHOlg5gL5WsbWy4IsqsPvViYcqfZlucavNqCkqq+LbqgSQec7UTVZNRA1oN
	o5a/Cgj/Vlei0x1QtKe6Rxw0tO9A/o6hWtXP5O64QGKxayLJsDp6v1P+c+F2z+ltGEImIbpJUlZ
	sbPeBQ7YQkUKED3sCBXTGom4/0t1qq5s7q9VCugAV6FoWfWLYxAGo1KPeeazrOjYFBlAzZf+EdP
	gP4Esq50tYuwXTceVcswWIhmq+h53Jek7uXbY5ET2b+Xry34+GZ8cRxQPRORUkYOAUIJNHAL8jR
	VjI/x7pRXzgcU6j0lmv2UFlHm9N4t0Ze1hudcPaMAdULlIAQQvmooH4BshgxoMSEOmKv3EIZVRP
	z9dJBa/oPO/60u5vCCzVE8EWBkGd1
X-Received: by 2002:ad4:5ccb:0:b0:926:4fa4:b2dd with SMTP id 6a1803df08f44-9264fa4b49emr271299676d6.8.1798442526357;
        Sun, 27 Dec 2026 23:22:06 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5b2bsm225052076d6.3.2026.12.27.23.22.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 23:22:05 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Beau Belgrave <beaub@linux.microsoft.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tracing/user_events: Propagate copy errors in user_unreg_get()
Date: Mon, 28 Dec 2026 15:21:54 +0800
Message-Id: <20261228072154.43559-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

user_unreg_get() checks the reserved fields of struct user_unreg
before checking the return value of copy_struct_from_user().

When validating an oversized structure (sizeof(*kreg) < size <=
PAGE_SIZE), copy_struct_from_user() can return -E2BIG or -EFAULT
before copying anything into the destination. Without automatic
stack initialization, the reserved field check can then read
uninitialized data and turn -E2BIG or -EFAULT into -EINVAL.

A short copy can also leave a non-zero reserved field in the
copied portion of the structure. Since copy_from_user() zeroes
only the uncopied remainder, the reserved field check can mask
-EFAULT with -EINVAL.

Return the copy error before examining any fields, matching
user_reg_get().

Fixes: dcb8177c1395 ("tracing/user_events: Add ioctl for disabling addresses")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
Tested on x86-64 QEMU with GCC 15.2 and Clang 21.1.8 + KMSAN.
The partial-copy test returned EINVAL in all 64 runs before the
fix and EFAULT in all 64 runs afterwards with both kernels.
All seven user_events ABI selftests passed before and after.

 kernel/trace/trace_events_user.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace_events_user.c b/kernel/trace/trace_events_user.c
index ed6944bf7..ec55d35c7 100644
--- a/kernel/trace/trace_events_user.c
+++ b/kernel/trace/trace_events_user.c
@@ -2659,11 +2659,14 @@ static long user_unreg_get(struct user_unreg __user *ureg,
 
 	ret = copy_struct_from_user(kreg, sizeof(*kreg), ureg, size);
 
+	if (ret)
+		return ret;
+
 	/* Ensure no reserved values, since we don't support any yet */
 	if (kreg->__reserved || kreg->__reserved2)
 		return -EINVAL;
 
-	return ret;
+	return 0;
 }
 
 static int user_event_mm_clear_bit(struct user_event_mm *user_mm,

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.53.0

