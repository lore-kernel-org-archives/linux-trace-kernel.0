Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677543;
	b=j8DTEWHHGp2hgOEx/y/3Q+uNY2huTKWwlqtmNOS9YhvRHD+2gNAaozqqAqC3w8RU4xri
	 z9P0PKWJ0+ej36in30XpDfNn+WLWmTUEe6gcVfnja2YrpM8nNuUh3ZSObSY2i4JabqMhR
	 p/4gu7zm2l/flLK0u/PM//7KTS7ez6tMzImbJH1/Fx/1GzrU5Se0v/1Ppt0r5grKEJRK0
	 onqyr8uA2Oa/pEWrHJBBJT9rdyhCDN3sFF+qB858tL2sVbQGIJkd7u6He96Tk/NDfQ/qd
	 fAnHWZFB8jRopIDhPiza6iReNAkq1+CI6arGoAgofQUZtHA9wmPq3C3OYHyjdfrtR3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CBHgVM20BfkaPCQasJvxwIHa/yBgne5DdUrARICXR3c=;
	b=NkozckQemZFySIq/q0adjN8ZuMvbwe8DzHgvJLhEqMudZbsO2IFyMdEH4N1Ah6dWKJw/
	 gqpZGl1h4kzudteQDa4MPR1vaVhOvH1ewxpuuhtqhnqPw9jK2WoW2w0Y6UOHdn1xoTr1Z
	 sjlwLJHLvx0m+Weqmc7aKteYfjnn0dYJ/m+w2yQ+fLGGWu5p/VB8TPiLLTUUAZxd/qNqw
	 GTXtb8Tq5H78rTPK25NiH71E0YCr8yIvdZZ6ttJ+KWc8gADYpZMgAnRCHy8YnJGIr0jqC
	 aVyxL8X3/wothK4OBGKKpuEfpKXI8mtDtHvU5h9f6PCGjuFJ5kR/g8EqNj5MI8rQk9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fz2k13/f";
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E1F606A32F
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E1F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fz2k13/f
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-921ddd1c983so43243266d6.2
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677541; x=1797282341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CBHgVM20BfkaPCQasJvxwIHa/yBgne5DdUrARICXR3c=;
        b=fz2k13/fAKqwWX76CQFailStPiSunT446pRCdD9MLSDKsH6Fbrm7XOqvU89YdS6D4E
         aYGmZpr46P6QEIRXKLk1MG1MW3aFkWAXi1TGoNoZ5rGIjFP3e1Yme+XxBxtpXzk+pQXo
         ziOE/M+poKBq403+haG7JP+LsEsJ+s9LTkJ5aIZwN92RYF+Xb+OW0RSE5TqV6CJmN7Jl
         ryUfb8Y/I+KPaEQITFhl0ysof5tnYnXm+DKqtcBCxZ7xemaTZ5rkZHqFAAm1no4wB+ja
         l1gEu6Ym7ts7x+Z0zWSZ7NCG4coh3LB+xwQPeeNKnjMlErLuCJQNmd/SVDV3CxLu76lW
         OXgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677541; x=1797282341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CBHgVM20BfkaPCQasJvxwIHa/yBgne5DdUrARICXR3c=;
        b=s4OW1Zc0mNhBWEIIZ5OpR144zMtvNmwCZ7OMbPcKg244jXDCeK7BJ0d8CMsJPLT3qL
         bczepe0vurE6phzK9m7A8cMrOBXJHiDIxKIyJFvdZj2EyhxWVMlhWBUahBdQRwSuv2du
         FKNERgV2tjDvgPd4c5kcKS05FwIsFQ4gy5/8Z6jQVHZaixxGNMsesxfN3n6OnVaON6p7
         g+M5ercRiRFP8R0P7bWNe1/ORDSajkGFYvGT5QIbRm3OsyifhMYYEyKETLJe/KSk5Xqh
         Aebyl3x8r4OGnCo6h52iGlqkrpQE0p+vuUJnTUzndQdfdwjoVgMInhUMUwt3g1DEWfok
         Av7Q==
X-Forwarded-Encrypted: i=1; AL+hErH6y/HWu7sGlOZj799HWf79FKUIYb544yArOMOFpdtGCwemONFw2IppDak8sLdH8dkaaMD/9n98hoFWLyjBbypPHmQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIBnTanJGPIn8UelROwoK0o0bsTnuaxyAWXOZ1Fr7D8P+caxRB
	WjMj0sZDdfBJJQq97eVRmfxtrBCqlQkfdprtFhl1wRkQSaFVrk9VxUcJ
X-Gm-Gg: AZFdTZdOrIWJVtvEPEUF/pJb2yjsck0PO5WbXob2YDOLA9JgolU5pGZzu99r+DVtB9x
	HWi07c4Xeq51Y0P/3mDcPrULOTmkOVbhvGhtrcUzx/ysxnmawqFlXilqLuJevgPFP/S0kTlXAaj
	pySs4P8OJxBUDa3l6zviZa1DiE2aiTHUxAOCPxNWLyMjFGCE6p6qAbkVGshi1WUBwSyH0R8enIs
	+zH84Nok+B587DoOpoOLJID64S9w/col03GR61LEIp3dnBMxjQSvRJP3A6rDNWEVnREuxPhvjPu
	TzPoq5AkzWzDOi2w8168K1iMey2R5qXv46s1OliItNCbXzIm+V8tRkvQkPucdxwNQDw7Ja70SRI
	vMmrscHJWfjZk6gw2IT+zFIg7iIFXpYEEQWuQcv1RRPCbES6gha8XIw1JjoZvC3b2LdaAfJ3BK6
	e9jMtzYFNy66S1MzR28uj8nQhWfrxsLavKq5ABFHh9kVznNgNdtM32vUjlUrKoCmuQxDwZOwwna
	yGDwKRT1cQoUbW+pgKb/7TXYHysBIgw2qQkRjqeOR+cTSYmC5ViicqCuAS/zxBMlr1qYPQQuU6m
	YCaUXOQUaTUgvOm3JppjU83AHHIsZXj9bUIBgURnT9+/CUC14jt55YZkIyzRC5DCmuqcjeESxet
	gNumh2YgIDWXihGsw7CL8R3QpMwWhtI+Y3H6QwA==
X-Received: by 2002:a0c:f08d:0:b0:921:efac:ba70 with SMTP id 6a1803df08f44-921efacd8a7mr122434796d6.25.1796677541047;
        Mon, 07 Dec 2026 13:05:41 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e2de8sm99716846d6.3.2026.12.07.13.05.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 13:05:40 -0800 (PST)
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
Subject: [PATCH v2 1/3] llist: add __llist_add_ordered()
Date: Mon,  7 Dec 2026 13:05:32 -0800
Message-Id: <20261207210534.47295-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261207195038.15302-1-evanfengff@gmail.com>
References: <20261207195038.15302-1-evanfengff@gmail.com>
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

Add __llist_add_ordered(), which sets the next pointer of the new entry
and only then makes the head point to it, with WRITE_ONCE() and a
barrier() in between.

rethook_hook() will use it for current->rethooks, which the stack
unwinders walk from interrupt and NMI context.

Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 include/linux/llist.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/linux/llist.h b/include/linux/llist.h
index 413249764f7b..129f38ee6acf 100644
--- a/include/linux/llist.h
+++ b/include/linux/llist.h
@@ -270,6 +270,14 @@ static inline bool __llist_add(struct llist_node *new, struct llist_head *head)
 	return __llist_add_batch(new, new, head);
 }
 
+static inline void __llist_add_ordered(struct llist_node *new,
+				       struct llist_head *head)
+{
+	WRITE_ONCE(new->next, head->first);
+	barrier();
+	WRITE_ONCE(head->first, new);
+}
+
 /**
  * llist_del_all - delete all entries from lock-less list
  * @head:	the head of lock-less list to delete all entries
-- 
2.39.3 (Apple Git-146)

