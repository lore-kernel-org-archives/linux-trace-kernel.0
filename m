Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329586;
	b=thPck379ztpxqjPu6vJ5rfYrD0kBdfQZCTePYT/ygMdD3tq+tzCTeC3dP0tpLwqw3JiT
	 8IHAOi3juYmpVakKbypPVfor+l9SGWiDZ8YZzZaHo01/nQV8C0K+UxAK5Jsckf8mttRkG
	 CBZrRwnBKgjyIPbi1rCtvFL4718nbk19mezGQYP2KEUliBOSzo5XfgBZ2QNIwjxUk2kDN
	 FvjA/sXL1tLvUlRwfIXDqW4MZ64FbjQGvVNHMzebMy72iF7VBP//+i87b7sn71wc8x1xs
	 Vd0wKg5Uy3SLDuOQlhGGjm4yWnTJ8Tt4WrWrBdD+dOtFy/Xw1BIWfM96/Fnavt0HmTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=b/NdPl2iQ/9HfKnBa3hdmsq8VbsDtJB66yn9pQVmyFI=;
	b=HhRVk9NZBP4DV2V1/dEVKgojaMlXP2kAumXgvdhfQGndpSHb2HUMav3QaZuOtggoeAH/
	 D6eMdH7iQ9Hg9s583LRYaPPxrWbqL+ifWq2Ozgr7fa3TA5T9D//2/ugm696MYhC+13w4e
	 qh586Hg02cTdxxEdTYvKoNcNclWhPAeEeG30UVxnQHyaaYC7XdUHSyFbO2Pk1wx/+sZNX
	 GrY1xnwoEksBoG/H1Lqi+KyAUHmffkBeGzaWLbnsDpHdT4tlTRCkDhihV2FqdMIkoH904
	 icMz6W+v//kjGYU0i1YrPAfSczFYq88Yq6Z7HgzuV/vdbJ6YzUGlBc05bOpSZQLn7PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrUW9ir1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E5C606A33C;
	Thu,  3 Dec 2026 20:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrUW9ir1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFB9E1F0093A;
	Thu,  3 Dec 2026 20:26:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796329586;
	bh=b/NdPl2iQ/9HfKnBa3hdmsq8VbsDtJB66yn9pQVmyFI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mrUW9ir1KLoNeL0TnVvW3OONuuP7eTTKfB6GcAfijwckb14A1oFHG4Ll0q7J9ckNB
	 t74ovnJsDy9kEcSkw8G3PN6nDt07ylWpjctqTa0B/FszlAf07qC/z8xi4nlKVMmSvL
	 KZPQNhjcs2pSfMDlodoNgaP10dJOhaAfecKriQTXQ6cnHROfQGx7RIZOOd+5Bi/QMY
	 d8hf7feVHYpTK906kzVxgn4puQmyISv0/mLVtiS4ofirE231XNSz33rAAtYcoNusQ4
	 P18UIuaWXlgTr0FQFYceanf7kpuuBx3TDrv7cCSWdYthfjAexb9g/vvn9K4txSzfZh
	 ivEQwCWnFfc9g==
From: Chris Mason <mason@kernel.org>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	jolsa@kernel.org,
	song@kernel.org
Cc: eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	yonghong.song@linux.dev,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjambigi@linux.ibm.com,
	petr.pavlu@suse.com,
	linux-trace-kernel@vger.kernel.org,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mason@kernel.org
Subject: [PATCH bpf 2/2] bpf: Reject kprobe_multi links on coming modules
Date: Thu,  3 Dec 2026 15:26:17 -0500
Message-ID: <20261203202617.31741-3-mason@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203202617.31741-1-mason@kernel.org>
References: <20261203202617.31741-1-mason@kernel.org>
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

bpf_kprobe_multi_link_release() hits a use-after-free on struct module
if a probed module fails to load.

get_modules_for_addrs() pins each probed module with try_module_get(),
which also succeeds in MODULE_STATE_COMING. But the error paths of
load_module() and do_init_module() free the module without checking
refcnt:

    module load                         kprobe_multi link
    ===========                         =================
    complete_formation()
      mod->state = MODULE_STATE_COMING
                                        bpf_kprobe_multi_link_attach()
                                          get_modules_for_addrs()
                                            try_module_get()
    do_init_module()
      mod->init() fails
      free_module()
                                        bpf_kprobe_multi_link_release()
                                          module_put()
                                            /* use after free */

The fix used here is to pin a module only once it is live, as
btf_try_get_module() does.

Fixes: e22061b2d309 ("bpf: Take module reference on kprobe_multi link")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/trace/bpf_trace.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 7ad178c3d04db..dbe68a0805db9 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -2780,7 +2780,10 @@ static int get_modules_for_addrs(struct module ***mods, unsigned long *addrs, u3
 				skip_add = true;
 				break; /* scoped_guard */
 			}
-			if (!try_module_get(mod))
+			/* A failed load frees the module despite references */
+			if (module_is_coming(mod))
+				err = -EBUSY;
+			else if (mod->state != MODULE_STATE_LIVE || !try_module_get(mod))
 				err = -EINVAL;
 		}
 		if (skip_add)
-- 
2.55.0

