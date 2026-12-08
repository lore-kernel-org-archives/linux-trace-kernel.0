Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731760;
	b=k4sFKa/beQvVDsdPZ8lildTLWGcfut6idYG+FHZWpz6lZ9fqBKbpCgI8yw86kxdUxHtR
	 hMt7v0r3+/JpHNBeYAIfid+uOTHpd0zfr/LBK8XKd4iA+jkxsESS5vfRnCm94II7nszMH
	 9WuAlvY1GckBodAHAqtNx4sx8vGcQD6QAj2sxK5zBMgBvHF84XEkCHHhnju/bQhct4cbl
	 O/kxmVtV+gjayCVf2OOOvot/Eac2srarcXl4TEdJ/y4GFz+/H/F1ANXa8LcsZozMivCgk
	 rx5Sl5zSQlrQ930rlHfBDiOUWwhUh3JNFWfDAP0/kQVtkr4xoYGGh4cu6SAHOB86nXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x6uJUS+NE68KVlvdSWY5NgqtuoBQisGAnEr/ETYRISs=;
	b=OZXTyLNPGo6fIMSCzapSnVLCUt7LreD7wHBNsp/0f/+deoHmmrPeuCXzsUv6c3hmEC0q
	 20NVBhXB3fJo6riu82H2rI58299vIo/IEXuDZPySotTztG8VBa8xRyr+CxW7secPsGoVH
	 ntSVCcwF3kaiANfpwFwUUrqPI/2bgOwL3dKRw56Oqbe54dXhs9PZOsFtlRO6c05iZ/VhQ
	 sZPcCB7RZxOGysJYf6unfPJdNVusM5ClC1hrB2xKrCTYZWCgZes6anfRK8urlF8KMWzKc
	 Cznn6YSKZr55QfxWtebrI1WKk6Y/JilWO0hwNKLeAaZSoauwJi8DuRWhrFpYi50GRzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=un9hFmLx;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49877606A69A
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49877606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=un9hFmLx
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492690dd5daso3223062f8f.1
        for <linux-trace-kernel@vger.kernel.org>; Tue, 08 Dec 2026 04:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796731759; x=1797336559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x6uJUS+NE68KVlvdSWY5NgqtuoBQisGAnEr/ETYRISs=;
        b=un9hFmLxkHdWmRLqhRo624FYxpSvUMQ6kUN5zHs9GaRZJXal2XKp7K6pOZPu8iLRBg
         wLz8yH2BT5qlnWMv/3ZVl/X+JJ+QfrsxfEKvrUARYPo1xO/8HcIFr9kJFdyR0yJdxJJk
         R0KHeb+JqMjWWkMd+KvbtDM37QPgkiuEfWHvlihPyX0m++xb+bMGbzBP1Ap+JyVPoaGl
         njwQUDU6rX0eYAjzXseDVJyGWrUWiPJRUW6Ui0U7oSrfiWooPwVGyXubB0n+sp41kQ1b
         J+0aHNNfcEKokqg4pDYcpxUsCu+ULhuUOyYqf5Qz1XyjhFbvVjp1MK+bu3Q/MABpiCyj
         AhIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796731759; x=1797336559;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6uJUS+NE68KVlvdSWY5NgqtuoBQisGAnEr/ETYRISs=;
        b=bh95IfwZgMgFGmDQyUgzeNXRLA0/TF+b4NS2wmLhKDLYpQgeL9nkbEj5EUks+KoTAS
         JRT4ujsolB48SL+o0YTA87aptOp+P7+aPtacBH/Sgmjw/EMzE3CCnsh3KsWUeD8l2TEf
         HFy7x97yXjvPvkQoVn71yAspx42tvBF69w09ISFwice3uYr1PP9usj6O8CdQRKSfmGgY
         qkZy0O/1ewm+Ff9ulITWCcje+qOhX318kkgoqoTxcoGVn5nB+ek4OWXa5MkM5aqzm13G
         Y5mKfgJINsXDjUlxonqXqC+Af2NL5naECZZexJIfaJ99x8idHJ10wZs3ia2G6rIb2fAE
         NAJQ==
X-Forwarded-Encrypted: i=1; AL+hErHcF5j7nGQxBfcnFe+6hdP1BWOB2dsVw/tTeCzAKAzPS/B+dzjf199Tdq3WEgE6q7A1nxnu/Q902HgrcxU5ZynlTDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGDHtox6ogE1wPu6UmgZk/K1w/NdzhjT/8L7TMg4a6IBCcfHLk
	219/f255WJu+dz6AG4BeevgFNvttgzgFkD1sAO6glJHQravoQZodsmJw
X-Gm-Gg: AZFdTZdEtAfdRecme4L1jSWo0NT17KbYv7BsJD0LL2ml69+pVsdYSYlwFkLOtiSr1VH
	FqFWmhljP8MIbbMvXIN/AdwRUuWBL3JkXphdUF5dv2k9CeDVmzoCmgaeZNvpbXrW3EJWMNNB1jB
	7jdnPqJSqCffH1amKYcer3cwHqA28/YerdpF2QGEeq9lcuN/67rDcXsE+HuiZgtNqzonE3LScQA
	6OttQVp6YnMCBXbJ/V0QAEbeujiknUP+3lk9nZe23AujWRkE03fiydbR6xVE6XZb6jTxCZpBK6G
	fi9f7qF5kmq5Cx88Z1CYEmFChDRJEiAibIZbbKI6IX2HlDzLdzmmySJBLUI4VOD6n3QWymgrrjt
	177mv1XJBAr0G9KbLLAA7THVZP0tFgIL8/n3gCV4G5eM5ln8sxHYFoeojEAKYNRVbh7mQjyUaJ3
	lP1PGRyQn7n8mUcUuxxqDaLhmDeZ/GBo4KoxUc7dC+cTbHdQNfmYH84R4MTYua2JtVDoZR4t6Kh
	hsESYBSsYzNKXnGKX6LK3mB1cmXQrHspQWQOWZgJ7/w0JiRjd6NDrxtUDzWhD3zYYRUZ3eEG6co
	YG3F9MlOpe6lxyg0ry8e2TPUUEDwpxPvtreiCi8q6jLHNURrrBAUG+hnRWZMtgAATM949EjcSck
	4bHLbmA==
X-Received: by 2002:adf:e183:0:b0:4a7:9630:7b5a with SMTP id ffacd0b85a97d-4d1ec6343admr26390242f8f.47.1796731758475;
        Tue, 08 Dec 2026 04:09:18 -0800 (PST)
Received: from andreayoga.localdomain ([195.96.200.116])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace7csm28325402f8f.14.2026.12.08.04.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:09:18 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Vincent Donnefort <vdonnefort@google.com>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	kvmarm@lists.linux.dev
Subject: [PATCH v2] tracing: Fix simple_ring_buffer writer moving onto the reader page
Date: Tue,  8 Dec 2026 13:09:14 +0100
Message-ID: <20261208120915.178328-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When the page after the tail is the head, simple_rb_move_tail() moves
the HEAD flag past it with a cmpxchg() on tail->link.next.  If
simple_ring_buffer_swap_reader_page() swaps that page out first, the
cmpxchg() fails and the writer moves onto the page anyway, although it
is now the reader page:

  CPU 1 (writer)                    CPU 0 (reader)
  simple_rb_move_tail()             simple_ring_buffer_swap_reader_page()
    new_tail = B  (A->next == B|HEAD)
                                      cmpxchg(A->next, B|HEAD, R)
                                      reader_page = B
    cmpxchg(A->next) fails
    simple_bpage_reset(B)
    tail_page = B

The writer then overwrites the page being read and, after it, unread
pages without counting them in overrun.  These events are lost without
a "[LOST n EVENTS]" notice, and once the buffer is drained a trace_pipe
reader spins in trace_pipe_read() and cannot be killed.

When the cmpxchg() fails, read tail->link.next again: after the swap it
points to the previous reader page, which the reader is done with.

Reproduced and tested with remote_test.  The bug was found with the help
of an LLM, which was also used to write the fix, the changelog and the
tests.

Fixes: 34e5b958bdad ("tracing: Introduce simple_ring_buffer")
Cc: stable@vger.kernel.org # 7.1.x: 2a6d7231c79e: ring-buffer: Skip remote reader page swap when on tail
Cc: stable@vger.kernel.org # 7.1.x
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
---
v2: Shorten the changelog; drop the herd7 test and the reproducer from
    the notes (Vincent).
v1: https://lore.kernel.org/r/20261204164610.37936-1-parri.andrea@gmail.com

 kernel/trace/simple_ring_buffer.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kernel/trace/simple_ring_buffer.c b/kernel/trace/simple_ring_buffer.c
index 2dddaef638dc6..f7ec0b9a2df92 100644
--- a/kernel/trace/simple_ring_buffer.c
+++ b/kernel/trace/simple_ring_buffer.c
@@ -200,6 +200,9 @@ static struct simple_buffer_page *simple_rb_move_tail(struct simple_rb_per_cpu *
 
 		simple_bpage_set_head_link(new_tail);
 		simple_bpage_set_normal_link(tail);
+	} else {
+		/* new_tail may have been swapped out by the reader */
+		new_tail = simple_bpage_from_link(READ_ONCE(tail->link.next));
 	}
 
 	simple_bpage_reset(new_tail);
-- 
2.53.0

