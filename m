Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511220;
	b=CGMuNQ7Ci/afiCTDJXiswqluu/zCVb2Pkj/qhgq3MDEaducX5Y+K89F9ykRW9swWH45Y
	 xWonvASUOA5+/v4sqpTB4fVQsH0IVup8PePBF9na2Gz9YAJ0m4JCG597RGwS+kwWX0HFL
	 FPi2v442qitXk4KE/xYdsamjp5jM8pD74TlZzGUEMFs9iJUIAuKEkx0HP8FB5P4GXnllk
	 PPPtBdZMTVP+DwyUkSglGoJ0MBcFB5hOTaP/H0x4qgLz9FXMB8bQGSjuw/0YUsVrZYvJ4
	 +DcRIvPnp+Uv5uKBJMmmkQwrB7xopRCZYBjSZvbxdEEu3FAzzOLwmQGx8SrqxpjeofQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511220;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=j5w0elt0IasYSZvdrdvanrE4NVbfkkbWydDvN330jBI=;
	b=iAaYiY2DR9DnQ5fP/tN/ZngQM+AmZHpfaPIHh3qLp2/LBqp0PS9EmcZo8Pfx1wryRQyZ
	 P3AItt8MLfz0HZEPyHCtiHkV1ytp7lqI1/T8eYSSTtAU+v7HklhwXL8v9T2oVH/oR/+6v
	 YdusnPncRL3qnKuRZdqaytZvlcpFCqBaRlgdMromW7pD3NddQ2YHWXrWPA8NF1BXRqVbz
	 EoO2sOKA/7eAuiwofCpx6RwTOLsWJWyqqnY1OIiQiP6WwzUq5MgI5BaXlIYzRHsHztOGg
	 ABz1Xvufr6FfxQVwB1M1UPzaYVUzwDQJM9Iwd1yXM7ZFTimBZwmKJ55Pj50PamoQoeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dm7V+f0E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40340606A6AB;
	Tue, 29 Dec 2026 02:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dm7V+f0E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DCBE1F000DC;
	Tue, 29 Dec 2026 02:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798511220;
	bh=j5w0elt0IasYSZvdrdvanrE4NVbfkkbWydDvN330jBI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dm7V+f0EWAvZZjAp8B3kyLLbMiUWfMTxyzJYRxew228eWdjssMQ7fPN8zyyvGVhiW
	 H55Z1z9Sq8I8NeVj4nCIK2HCNJL93TOKevkT1ABQ7VYZ2e25DYso/Nit+92JNYh0Sd
	 DPnixiL/Z1oD2zYjSibkMsk9qvm3kYhD67vlzd9dCmt18Rz1TQa0syQpdoxSR48syn
	 6dMtsTjvgb3kiBh5dpy/GWJ5jgqA8CN1krRiq3fM3vrYKsB70WXEQxqrlZW2j5yJVu
	 9alwDQRnU+ubyU6hhSE6jJy/K3lI+FRo6ci3/tKBQs75ytURSEkRPDL6t6x4fzUrPW
	 KGwt+if31+4qQ==
From: Sasha Levin <sashal@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 4/4] ftrace: Pass the data to the free_func of free_ftrace_func_mapper()
Date: Mon, 28 Dec 2026 21:26:53 -0500
Message-ID: <20261229022653.1252141-5-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229022653.1252141-1-sashal@kernel.org>
References: <20261229022653.1252141-1-sashal@kernel.org>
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

free_ftrace_func_mapper() is documented to call @free_func on each data
item, but passes the map entry that holds the item. Its only user with
a free function, event_enable_free(), then decrements a field of the
entry and not the reference count of its data. The data is never
released, so its event stays in soft mode and keeps its reference.

The previous patches fix the error paths that could free a mapper which
still has entries, so the free function is no longer called. Pass the
right pointer all the same.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: 41794f190780 ("ftrace: Added ftrace_func_mapper for function probe triggers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/ftrace.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
index f2cc36186182a..eaa492efce48a 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -5459,7 +5459,7 @@ void free_ftrace_func_mapper(struct ftrace_func_mapper *mapper,
 			hhd = &mapper->hash.buckets[i];
 			hlist_for_each_entry(entry, hhd, hlist) {
 				map = (struct ftrace_func_map *)entry;
-				free_func(map);
+				free_func(map->data);
 			}
 		}
 	}
-- 
2.53.0

