Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797669034;
	b=0MZlfvT8wYXn50OABM4uocbiqmnEBurIgmq62htXSh3I04w2DhEP5+Ulu7AACXu8doqr
	 C1Ju6qfq07n9i8k0KnxfKfT7ZQJUkVoVwLKacnCwohbGFboe84arpPIpIDCME63hwniHy
	 bIVHsm3eBf8R47HnJEYb3js4Znkn2h8x+x3o+lCI9CmNofd9tA/BWXl/qs5zeo6eC98L/
	 HX1FCotaa58faN5NBdK21IOchdVPJgryHcCOorLcwxeDpzELjiC4XngSrAaFE7Jh1ONRh
	 2SkT/pfsjCKuKm9nKBnffVGac+Jo3dABjKMRS7+A/TUixg4lIF3uTq/w7KaEa0i2MeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797669034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iV9rTnvoqHWB0FnBISgDZuWw03W1f9kUNK6NP0i4QFI=;
	b=j+APcyIHCmNK9haOHf25P2GsMb8VJtDsaHuUC5ERye9i87pQop7fHbY27g5YaiiuQEUT
	 OLMMGFcEyj9STS0NSb3NChvHzJSvCPAb5wX5kU0YmXD537M3L8Yp82sjB4UdiQBkbZI4h
	 lniLU2T51r1jld+ikKH0uKQwLwM06WDzrLcK5f+6nz3Tmj+AAP3kkCgAo/T6/kqVNIv5u
	 27ra9IEvJD78ov0xvlIFMj2D9pWnTz4M/Ei+1N0J8R3lmJambt34adxCl7r6h+fzHPqOA
	 W3m4B3BuOsI3/uQQYLHJ+7QH/eGXukqeNsjAP/yL+iRznqhUduzMacpmU23BDCChIgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PFtTX/be";
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72F0606A331
	for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D72F0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PFtTX/be
Received: by mail-pj2-f6.google.com with SMTP id 98e67ed59e1d1-3b094d5f1b4so606196a91.0
        for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797669033; x=1798273833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iV9rTnvoqHWB0FnBISgDZuWw03W1f9kUNK6NP0i4QFI=;
        b=PFtTX/beKd05f9+7QJHyqWoPm1LWf5CF1AU8exaRIMvXusESrRG3xUh3/pf0Sj1SOm
         +7sPA+JDcuXmlp9LRpc01Q5Y5Jt4WfdYJsdrMNy/dyvkem8OwNrvmnDw2zuldW0mNbvA
         fu0Px5uB8MdS0CKQEpasymudqjJnxKtPXP0EtS1yTzpnF5pcxlw4ArnB83nOfMz01+9x
         djwI4WJaaBGjAmsdfrjNhI48lHnJ1VEd/PEXwALcIsEg4kb1nHoe8kE1+3hQ69SfTrFs
         qnv1+6hm8HIeCYDt1bEDtPyDoHR/zITejtizlvtiZ8QPxfYv+la509uoe1weZE5htVQI
         ljaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797669033; x=1798273833;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iV9rTnvoqHWB0FnBISgDZuWw03W1f9kUNK6NP0i4QFI=;
        b=cvTZufkMBXBqdvrDFyTiTFPKHZ4q7oRrfw5GokA1nu+JWBfJB/OfaHSYrcho9U1Co7
         tfzOrZnsg5mI3S8v4TfBotuMLN2P0LOdakJi+9LdBO7W6hHD0A0ohzvSYk3WnH2had9Z
         WnJR+ZBERQ+NXQl9dUirY6K8TiQgxJhcGVtK15OCzeZ+pdptrjt28kSQpIrC5Rk7AxsT
         JWfxPM7w7wLP/0fZjSmItlAGPEHYmNnz4/JZENNsPg4sfS0X2TCFwfV0HT/E/wYdvril
         ca1NzPeAdLXsh9t0Ucn6ADzHF8c17RobkQlN+u9dsz0my259UMy4iDKOHpLspOPGH10u
         M4lQ==
X-Forwarded-Encrypted: i=1; AL+hErGSINdRMUdpnDxIwANOmCEPdLXbxa2c+wI2eH0irPDoCx8Vp2Njqz5D1znKI1BHNdVh+j/KXZCjQuYKgY6BCis/W5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQokEY35kVYLd78WxghDW/OSjPEzzURTseyqL5kdnF5EkkL1OC
	tb3APnnEEvGBCuVzhlEg+Y0ScFKjSynuZrlkfZn4MyQQ4TvrkSxNvwLn
X-Gm-Gg: AZFdTZcAqNcOxeWKGJFI1hETTGpgEKM9N1JiZfvh1hlIpkvMDRbF86zZbk4q8RBVhpc
	Elm3i07EZGSgYbnIUBljEsMY/HHbyw41iVLLVdA9Fe2Bfxma+VSStN+8+7w7kUzxueSrdmOs39F
	2nBTP7KfZlutHhI79teqBs71PBnNUzF2286OGe5c8+bI7J5636Na1y2rQf+yluwvHRoYWWiKrJJ
	Qq2sa6poqY3vpGKTnbYiJaTuTxN7EgEjIm68i75LF950X6L+6wfyRdOZSP2+dkroainCQXjk8hs
	tY5sa4QqNsRCPGr+VuuYRKxFPGkMmkau1/7INgdWb+mjqoGoKWq+hv2crcPYOAQ548PHh1bebIp
	2vF2YaBDOA35eD0oGfN+Rf35S66XWB8StpDP4KEZcReicnmm6kXUYcGtO0ptfagSxFRjhTZdbai
	gNisqEf6tu/S7nL1TvC1NhmdGNCm1t0xWSbQtmV19WQB6Ps/YwnUQnR3u648bkNU0Yl076i+NQv
	ioe4RNSOGVQOkn3VpVFRUhGyM0qEifP+pCvtEiY0HYlBYuhQIFXEe/cL7wGI96bEuDGJqEypaTg
	+3r9Pa0SS9gUT+GyzJTPACOQUEVnTzuaMcNB7bWALgP5RagPhlVRLSxx5QZZP0JsyM8B1vuAjxH
	XVJrM
X-Received: by 2002:a17:90b:5407:b0:3b9:5ed3:f549 with SMTP id 98e67ed59e1d1-3b9b654d4c8mr820114a91.5.1797669033177;
        Sat, 19 Dec 2026 00:30:33 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b087404asm1870128a91.9.2026.12.19.00.30.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:30:32 -0800 (PST)
From: l1za0.sec@gmail.com
To: rostedt@goodmis.org
Cc: mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	sh_def@163.com,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] tracing: reject cross-instance named histograms with variables
Date: Sat, 19 Dec 2026 16:30:21 +0800
Message-Id: <20261219083021.772558-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

Named histogram data with variables holds a reference to its trace
array. Sharing it across instances can make instance removal release
the final histogram under trace_types_lock and recursively acquire that
lock in trace_array_put(). Reject cross-instance reuse when the shared
histogram has variables or variable references.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: a7318172aa33 ("tracing: Fix use-after-free with same-name named triggers")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 kernel/trace/trace_events_hist.c |    7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -6563,6 +6563,13 @@
 	if (hist_data->attrs->name) {
 		named_data = find_named_trigger(hist_data->attrs->name);
 		if (named_data) {
+			struct hist_trigger_data *named_hist = named_data->private_data;
+
+			if (named_hist->event_file->tr != tr &&
+			    (named_hist->n_vars || named_hist->n_var_refs)) {
+				ret = -EINVAL;
+				goto out;
+			}
 			if (!hist_trigger_match(data, named_data, named_data,
 						true))
 				goto out;

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
