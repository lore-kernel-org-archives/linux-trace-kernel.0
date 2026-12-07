Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679774;
	b=M1x/o9XqSAxHNIgu/XedVVJLg+oD2CQIcEUJ3wlRjEoDgzm3YtabfPSqFbM1IC+BwwaP
	 I3TxT7Q2dFtKoDbdN6dZE4/F5w8HoEccEcSebg03mRRErNKcPHihTEhOppNoXQIr0Syf7
	 27qWSdyWJDKOZiUvqsx+BhjbqxFqSM0j2euJLFATysC6ogIOAQ/2lcNcj2/D7gm9imtGn
	 YHdusRzkQaVIlWVYRe+gSCr+bM9F4yRGtTtpLbLUSvJluhIUlUL80PFTrox/TiwFBFbxe
	 l1uofpKi04jOd/+Pf37DjDH92iB2PHkgOipFkuuISdyst7Tro7DeRI8RZmLOcRyqe+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679774;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=+FmOdBV3Lw3krUeayIyfs2abbqCLO80iFtAv1YG+J98=;
	b=vUH/UXvuVo0eKQKzHHl93ZArWDexs+WlRigfQapsW4h/ecQtXVCYrrj0duYtLmXl9sVx
	 iYql+4T7cnI9Eg6SoTyXLfDMPCHVK32SHJu54PgMg/LXCP7xZURKS7PfnEquuQjV7OJXE
	 PLcv4Glp7vOwC1wgte/xQT6ng214lKjn+OfKzlvdvZGPpkns/wH8RpSVQ14A9UIQ8b1CA
	 TJeeo5+zvIZ1agvhHRaPDSC/i6GWAvvAex6ipmlXxlHluBh+uHRxe29nij0TuQvtlZtcr
	 4v/X5RUUfy4OmUXwUtWW2mmRjOiK0pFtYqNeucU6CVCX1uaXyd/k2IgZQA1Sg5hfWYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PiRGg6WV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60CE6606A31C;
	Mon,  7 Dec 2026 21:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PiRGg6WV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C9901F00A07;
	Mon,  7 Dec 2026 21:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679774;
	bh=+FmOdBV3Lw3krUeayIyfs2abbqCLO80iFtAv1YG+J98=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=PiRGg6WVnEss94pkAZqHZynvCPhZ35eE1Z88SX+B4WmjuWZIasLCLQvFvYjp8UPeQ
	 VRahjzYDxcl+FZQjhkEbbDmdEOTZbfTd/mQ6/lj5g2TVNSMJ51gT6YYg8Owzwmzt+e
	 /nuHcpyVC9zg0rlRSyiA3guYaOKyeKBoyzKP6AvD6bS4BAdEoA3FB6hv271gGVyo1T
	 YJ4ufQ8mhbl8q6PfGnY65IQYmbTShtC+5dvpg2SjGafYS+y2WtS5ojQgxRL1q7ZVuK
	 ByUFQh6TNNP3TP8dpG2XzqslVuMZlONcVOIoh4o4tWzU9DxRPMw4+ykzji7feseGFx
	 gvhOn8zirJ2LA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 14D72780043;
	Mon,  7 Dec 2026 16:42:53 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:42:53 -0500
X-ME-Sender: <xms:XCgXayTaaqh6HY3TYfhyqwTEuRcORfDBqRg2FpmB5bxwyOnHtJvmoA>
    <xme:XCgXaykNOuJPVmHw6FmRtBpYXwTzhfIxGyeUxMm3P5p81wckS9sBPUfDpfbtWkpCt
    9MZvFvK75xxossGv0aGI1YZuL8g3HrDawoYI81IZ5PWMquOWV1OA5E>
X-ME-Proxy-Cause: dmFkZTFxMcolsHKho6jBlULrpbT9oJ0s0Fc1SSCDtLCbVuBuGuGIS9Tq8NHS3yk8vzZFc5
    r1MB/onAJzx+2p0twFjkmFjSvmzsa6AhhnqyPX/hgZsEiSUNqcw97kiOHt6FL6jCllItQk
    +KErYj+LvW7S/w9G3G2SHHQmsfZfKN4ctWQ40NaIiS5dhTQEsHLDcYSi3s4BcTbUvgd8sK
    fOhrQxwNuPX76PppjWuciUZKmFQtQP4d1pyysysx29OLefaJlSuWZ+N4ZLUcyA9j/rtva0
    /NRycJLXMfCex4RFOM00/+sPDR1USMLsRqvvfWYaVNOGg8Z78ffdCdXTMt1IAiSIXQWjO0
    3jQNNTDymKOgnHGEcgS0ihwPXff5L2u0xBbXVYDvoTxcoDZuEABjxvUEarhAwk2OCzOJSK
    rE1oaMaC0ThYBK7o6gsKyHdaAPoM4Bps1EbgMr7Mp/DuVdF4P8qM0ocseX6xG/EuWDxjfF
    BYZBl9l3JKUL0ZZDGxEpKhO998DMdU577AECwMwnMwXWjMd+hpMmMSfoQAf6zPMQq9OGOO
    ZnnuvFpOBL5DUmVyXl5uH6/QItpr73iC5ymWYT6m7o738qhYjQrB8Dk8vrFdxXP9fOM8wp
    SSbj8MFkzrFqXH5/z8jQJ5taGGeqtyT3zbraAVzqsvoOMe+WsBTIuCrJ8aeQ
X-ME-Proxy: <xmx:XSgXazZWSTdO8Z2exHmK2vv3mi0wsv9MqeNx-8RwjAJN7mRxgV0pkw>
    <xmx:XSgXa91Kv7q8rp4G82cATbT5IgTTNMw0XCTx0a9AtjXLD_D7_pNNCQ>
    <xmx:XSgXa0qUYlqGlNp17zCIKHkz8cKPtokuhpCiOeKdnDMAj8mWR-gOmQ>
    <xmx:XSgXa2zODUahoU4lo_NmEsjXSfK59eWyylEd-2H2_KPLOjbglnKt6Q>
    <xmx:XSgXa1A4MFdOhYe2ALbqgEcix7B8UlxLeZfLRfJ6utxN4-sMfqUl4oeG>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id D5D35F6008B; Mon,  7 Dec 2026 16:42:52 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AaFrYcZdFvaR
Date: Mon, 07 Dec 2026 16:42:32 -0500
From: "Chris Mason" <mason@kernel.org>
To: rostedt@goodmis.org, mhiramat@kernel.org, petr.pavlu@suse.com,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, mcgrof@kernel.org, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, jolsa@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261207201254.15208-5-mason@kernel.org>
In-Reply-To: <20261207201254.15208-1-mason@kernel.org>
References: <20261207201254.15208-1-mason@kernel.org>
Subject: [PATCH v2 4/4] bpf: Use strong_try_module_get()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

This is a cleanup. Raw tracepoint links and kprobe_multi links open-code
strong_try_module_get(), so call it instead.

Creating a kprobe_multi link on a module that is being unloaded now
fails with ENOENT instead of EINVAL.

Suggested-by: Petr Pavlu <petr.pavlu@suse.com>
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/trace/bpf_trace.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index dbe68a0805db9..edf4006b55e86 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -65,9 +65,7 @@ static struct bpf_raw_event_map *bpf_get_raw_tracepoint_module(const char *name)
 		for (i = 0; i < btm->module->num_bpf_raw_events; ++i) {
 			btp = &btm->module->bpf_raw_events[i];
 			if (!strcmp(btp->tp->name, name)) {
-				/* A failed load frees the module despite references */
-				if (btm->module->state == MODULE_STATE_LIVE &&
-				    try_module_get(btm->module))
+				if (!strong_try_module_get(btm->module))
 					ret = btp;
 				goto out;
 			}
@@ -2780,11 +2778,7 @@ static int get_modules_for_addrs(struct module ***mods, unsigned long *addrs, u3
 				skip_add = true;
 				break; /* scoped_guard */
 			}
-			/* A failed load frees the module despite references */
-			if (module_is_coming(mod))
-				err = -EBUSY;
-			else if (mod->state != MODULE_STATE_LIVE || !try_module_get(mod))
-				err = -EINVAL;
+			err = strong_try_module_get(mod);
 		}
 		if (skip_add)
 			continue;
