Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123617;
	b=0Ynm9lVsMUS6gqxbG5tHk56Em0PBGpQI3/s8ddYkwiIr8/dGjI7XfgDM3Rt7vGMu+ADD
	 sk1S4agu+gAVXO2Ncwwx7x+TM9zRSuyN6ek7B3FjRP9LrvjJzIgN/m7SSIZOP5yS+wlE8
	 9D12mJtH8tAsz78kCr4TmV7EhHVbipe/V1gwNaqoFR8HJ+mR043uf4cIQ1Xnmdo6sqelE
	 vDleeve5DHgLq26f4nNOBpqJK6NjlZuuSsOCM+fcvZLlDy6m9eDv54RAZCO3amaR6nzC3
	 TH3VRR+2yFPJrj1y0NLfQHtQ0v1G/Ihc7tXycSLA64iJ5gh+bhupQb7muUN6cPToqVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=;
	b=kBfpe96M1dsZlN3+WRt++spyeoctzHggdQZnOAN7ifRZjv04ybTkSoVfG9us41BNU1hr
	 E/0fYYV+QZLS33vOaVJyTStDeK3LRPB6rYBAuuzY7G/fFkoKBWLocvvKiAZpISHGoiDyk
	 KWDrFFZIJ0Yz+Aos4o2fEq5zKn0/OR9zAKXkumfrUjLLSFZFX+HbEron1IP68yxrKy/la
	 ZJMj15JIrXXMBsfEeHvHVzw6cAgVsemAXW93rm6B5I1fIZwtu2jqbZRf+hKUfyyKVFj8D
	 k6ElTVnZNrFzrAiqDKzYrLSFSRuswMxHVqwULTV+rPMCnPTB7XP6FNbf/hLXKyULL7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZhxyI3rY;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09961606A68C
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09961606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZhxyI3rY
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1638315f8f.3
        for <linux-trace-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796123615; x=1796728415; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=;
        b=ZhxyI3rYfK6NLinxd+DpvfGnAIH6gox5gyyZU7wepBblsYMSfAmo+6N4yHVQBqJ5uJ
         egspR5zGGyO4weOYZ64SWeqqEVjHqH13B6EaWCjLZiB74loungX/74pYrabzMX946aq3
         Vfh+1Q6tcUwdvQS1HrpSrY0sb11RVbqiJLtpSLPb2KxGd4JksaNm01VdaAW3fv4SJwIC
         ZOwr7X4l+mxfM7J1VcgbmczXrUQ2MNYbjdlG4CrYH5C4EqI5IgJs407Lfj35dfty9JIE
         mEcg/YCNPKvyK/NUupJReb4SE6DHixLCNpUVQcVBjvTOBV4Za7OdadfnfJUM/k8/8Jiy
         LXrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123615; x=1796728415;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=;
        b=BXAwuAzd6tlPJoZ7X5b9ghVb4nEf0we3/MJ9qyCbXybMj5dPm3lcsCdhroCVM0/Wm5
         E7yxO/UnnnAhXZMnyGQKKdFsew9zO9NVb68zqbTFKXdG5LRIqLW6P6KnFnA+DDL6fegJ
         2/un47NcDwc0Gjuk23CfwJmWNWBU639O4TkyDWbLDXgxE0f9OGIWWRcvIisxaPCFapJS
         Spx1vDEZn6g3jvE5wobNrUjAcN8CvCe7ueMhlOT8ZLWX9YOA5a/fX2pRJZv/LRKPNK5L
         7WYL0E7ztpmNa8kfM+IZN77fdvKJdXMNWS1Y10lwtPxNH2l6oKITWzQblfTF06D05IHY
         q90A==
X-Forwarded-Encrypted: i=1; AL+hErHQ+57s1f/sezfLbO2dpS2r6c10T1Y7++sB3j6WFDBWabW/dt4dt1L/aKkh5043zo/VjTkkTr/qPEOVevTkpbMu8hk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VleIRafXHuIm4MRnPS1YSnCVrODl21jREvp7uKZUqLm2Oe8os
	l5gbjVBygpKHpDpniPYvz/vt/8QJK+iJIybNxqZUhFuF6P0sG/C0cBe8
X-Gm-Gg: AZFdTZcd5UuUa7izQUOm9frCsn8U/d7hTet4k54SGpHFFdKg8BIFyOLtsNST1QG79ZR
	a4mCS62TeRG9ntDXN+gv9+pRD5s/NR203VuD48femq0pl98VCpiBSv5dtZh3zXq/SdHHmyaJhXq
	KEJXoWBB+tEtDX0kSI113ZXlu9iyq2/VkyONDYzR+LBlvHCQTz8+OuSmvhUl/QbYJSWDz2nBJpD
	phijHwpCUH7EsPqGia+j+Pdk/J7KzC068RH4/OULfyEca9BQnPCQr/nwugEe+XWm9d/VH9WPHCb
	X0zcVF1a/q/DLvk3tk44Kobj3L4IoQ3fyMpWLbSKr/5tSWF6ofPw3WfTkDhyvV8I77QnVOmivfm
	7FD1JjNGDlHWrMyCSGL28Gr/r6cWsKOesKBo24mVIiJ1GIbiDDzP1Ulec7A/eKu7xd/hNSFP7Fk
	Shhi80qoIOc+qQ2MNwKW3hDL7+NWRct6OdNdCcseGV1YNsYNQtBxyR6FBrAsVYjqT7bfw6udIw7
	RHmvGc29U+QD2DH+TT9pvqOuw+d9h6TvzCB7uni601vOPPJkerKJgUzFqkJnRV4Wgtld5E3ZXfm
	g6upht2MZM4KDHEIgu9BAkXupt/d1SUPxBeir2Fv3lW8DIInDX+P6Dkb7o+cINP1
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bb8881c3b3mr666940575e9.11.1796123615226;
        Tue, 01 Dec 2026 03:13:35 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1584104195e9.14.2026.12.01.03.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:13:34 -0800 (PST)
Date: Tue, 1 Dec 2026 11:13:33 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 live-patching@vger.kernel.org, linux-arch@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org,
 mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org,
 tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org,
 catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org,
 palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org,
 kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261201111333.2bc36726@pumpkin>
In-Reply-To: <20261201042201.3199928-1-song@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 30 Nov 2026 20:21:39 -0800
Song Liu <song@kernel.org> wrote:

> Since commit 45959ee7aa64 ("ftrace: Do not function trace inlined
> functions"), every function marked inline is also notrace. When the
> compiler does not inline such a function, the out-of-line copy cannot
> be traced with ftrace, cannot be a BPF fentry/fexit target, and cannot
> be livepatched. 

That seems entirely reasonable to me.
Anything marked inline is really expected to be inlined (even if the
compiler decides otherwise).

David
