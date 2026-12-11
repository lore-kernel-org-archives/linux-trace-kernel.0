Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954119;
	b=ld550wBC2VVymv7MKMBSXVb4BjJQyGq9/K0mr+TYrWhuOrH2t4bCT3GJBMzuR2So+rAO
	 bz71mPU3CGKPJMnXuGBloNaEPxwA4PTl0lx7uK+Gt4oPN2Drv4jZ/Rt6rXhtysX7k5dvP
	 4p3DErbGY944rfMcplZDUx2rNazTd1tXoxGVt69vjW5QzOi9R2ahlWKgr6kqnW8J2W/Ps
	 I+JFSCsrQBJY43urqwXxHvaUdRnP5Ii7ppv6iwelj/fn4NuGZxsFwHYMKgbBw5Qz14s6U
	 pX1VxGGDqISdB7rKJYzHmT3O0bGyd0AvhfJlpnCWUj3CR1wxjYoGrxPDkpoXa8bhu/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/h3lQ+Cml8FJThiEp7M3+AmIuqvhbWJPBiy3KfLN7Ko=;
	b=RXUjXyK1VDpkDoHjcdqYA0mVfMQWy2xe8IUrVEkeXE9EulvV31fyK7Sr1PpC8ime4shk
	 xFHaSgw5DGGvSYwcDboh30X+fS4mvb7NGAioxYBPG1QrgwPB9itzgLWthg9VBeSBuj8ap
	 5DZEOu4ft5j6XJqQO6UcXGr8wjY2te7mM8wNOPod1laJ0Cbd3gFC/kR3en+RxJzKx9AUT
	 yokLg+4GOdixouTBPqzzZ/uSoSJ+frSNMVXbIILQmi+HlNw8e8ufpMQDLEwEwbKTpKjwB
	 cmVG+8Et7pLDMWThyqkpFrMeQ0iZGTts/n2+iVsDnqMM1lKUc2YaPM3JQgI+7uNK6yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+zxHVIb;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860EC606A325
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 860EC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+zxHVIb
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94965745d92so18434885a.2
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954118; x=1797558918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/h3lQ+Cml8FJThiEp7M3+AmIuqvhbWJPBiy3KfLN7Ko=;
        b=J+zxHVIbujXZBIeXU8NyDcMeq56upOUDon/Udk8PJ750msg9ueARwgC9LJ2KkFrwOY
         Rw9RfioMCAtYp1vsJn2XBkdAqNCdgOn+0Mv+qBAuapwi5ItBqr50mu5JPzOAeLG0MvCX
         mNLma3AKeHqAl6YhxW6svO81hEfm+aUz4IQZIjeqinH56GW7OzlnIbP93vGJ02/1VoEx
         7y58mapkJQ/YIHyfGDfVmIliSIcVDmDgbx/jvdYkxFjmIY7NGIlWw9cobm3Khz0dRHpF
         Eb34DIP7mq2BZyQYpTb7LeXpxr/6cXfLF52m7e8NCVgwh0zv4OpTWpvyMyRrfT5kc3Tp
         x+wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954118; x=1797558918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/h3lQ+Cml8FJThiEp7M3+AmIuqvhbWJPBiy3KfLN7Ko=;
        b=ftAG51CeQTSnxahjC+QMRraNJwZY95irn76QbwCS/+MSaFN9XAd7J47i6z0xBJxH1E
         aA1XZIVvE4dFX502Q9raj8EWWgg4F/2HU00em4Yhac1MDZy2h/PQngUSQv3/iYcyDybj
         m1aMTHaBV5S0TAOq8f6n37OS7jwxtIlRXm32Qd+/bDSrDuAZgU/sVCIz62G1ahJfG3gc
         WIpVJlxcEdo8bV6Dro4lCbcz9CvVJ5QyiuW7w6ljG9KJIzZSOMVVWygfnNqH3nLsyxD3
         PIFDENJOWQzyhMI43YtNOcRtcUHvjE//aOIi+B0pGSuaWrXFlQRf9QVk0rBP6mSG+LNg
         TmJA==
X-Forwarded-Encrypted: i=1; AL+hErGg0gNBo2CXp+Kqk0QUzlVjjRPIDXJjl69F9pDOoqJXCXtx0tkhZTH6NGQnzOYWalfZiqvl9bmA3UcKm5YphVudxzU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jMfKZ5jXk91lTbbbP+Etc74Btwcm9v6+Brp4J3NzpG+0naB//
	B9+ibHXMLcHuxlWmMYCweYk66hgbtjyeVcEC55NprUEq6XsaqYq8QAIn
X-Gm-Gg: AZFdTZcllfqLyRE3qQIK66r0qSSwJvRNCCmv7QF5H2eze2FMlV3GV6qaBX4WjmtpJ6o
	pHXPY9+/eh/AIyZYjTQVLNPpRQNsZ3uBAy1rawKbHWvqFJuGnddkqHyfo0ow5QuNSaGYgQ+Zp/Q
	3iI521KCrDsSSWTtaQsnzwQO8mCWwmECnEuxVJM7weRd07eOvdpV7AphmpEdvwntHHDNQK2V27V
	sNFIlWf83019MycMC7jDqyNEU47Av0YNKzfh/SSwDR31MF3TQSqv2TqUCmenvoBOLiaPAgbmbZm
	1QJR6hL1fcBLbrtZsf0Mex3NVZxzsYP10ZjloZu4lm0Es+RBgeYSaV/MlH06npQ/zGtuFMmV3+O
	crf8uYWogs/Cm3p+Auh3dM36MxJ+9wopUPyWzD10WtTnZS8kSTk0uk+rjzUKNavSIzoZ+sQJ0L/
	djANiVJhqpYBzhgMhdbHv7viV63dCO2J/mI+ubLlQl4RPQLqlfIsxMT/cicUw8nDfabNLgEM5XG
	IxoCuw3Pax887FkN73rD2sSC/3FH7yP3MoDgPod7F2PDbOCr/c7ps7GFIjq5LQD1jwJomG0Jxgf
	00B0p+QyzeLxCDZ1V6TdEVsQkfcd3tF3i6rerPtVOIWxt0dMG6L9uR/YR/HbdqmkonIA0Ytzay8
	4d2Yz747otNMIfc1E1U79PHNUKUdKWTIjVlm+yKoDEAakMT3YwU96XVc=
X-Received: by 2002:a05:620a:1720:b0:944:6d8:9c52 with SMTP id af79cd13be357-94ae6db111emr159348585a.57.1796954118545;
        Thu, 10 Dec 2026 17:55:18 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c65sm106127685a.24.2026.12.10.17.55.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 17:55:18 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	x86@kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v3 1/2] llist: add __llist_add_local()
Date: Thu, 10 Dec 2026 17:55:01 -0800
Message-Id: <20261211015502.55084-2-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261211015502.55084-1-evanfengff@gmail.com>
References: <20261211015502.55084-1-evanfengff@gmail.com>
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

__llist_add() adds an entry with two plain stores, which the compiler
may reorder.  That is fine as long as nothing else looks at the list
meanwhile, but not when an interrupt or NMI handler on the same CPU
walks it: the handler could reach the new entry before its next pointer
is set.

Add __llist_add_local(), which sets the next pointer of the new entry
and only then makes the head point to it, with WRITE_ONCE() and a
barrier() in between.  This orders the two stores for code that
interrupts the writer on the same CPU.  It is not a memory barrier and
does nothing for readers on other CPUs.

rethook_hook() will use it for current->rethooks, which the stack
unwinders walk from interrupt and NMI context.

Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 include/linux/llist.h | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/include/linux/llist.h b/include/linux/llist.h
index 413249764f7b..705c7dc7c14a 100644
--- a/include/linux/llist.h
+++ b/include/linux/llist.h
@@ -270,6 +270,28 @@ static inline bool __llist_add(struct llist_node *new, struct llist_head *head)
 	return __llist_add_batch(new, new, head);
 }
 
+/**
+ * __llist_add_local - add a new entry to a list that same-CPU interrupts walk
+ * @new:	new entry to be added
+ * @head:	the head for your lock-less list
+ *
+ * Like __llist_add(), but @new->next is set before @head points to @new, so
+ * an interrupt or NMI handler on the same CPU can walk the list if it reads
+ * the pointers with READ_ONCE().  Not safe for readers on other CPUs.
+ *
+ * Return: true if the list was empty prior to adding this entry.
+ */
+static inline bool __llist_add_local(struct llist_node *new,
+				     struct llist_head *head)
+{
+	struct llist_node *first = head->first;
+
+	WRITE_ONCE(new->next, first);
+	barrier();
+	WRITE_ONCE(head->first, new);
+	return !first;
+}
+
 /**
  * llist_del_all - delete all entries from lock-less list
  * @head:	the head of lock-less list to delete all entries
-- 
2.39.3 (Apple Git-146)

