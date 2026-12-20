Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734974;
	b=ApCfXv+QYB5lBNGwovp1qiqW2PDryjgWy1R4TO7xXqmMgsfpIQbSTi0QdcJgKyNYhi4T
	 ++jWZ5yNvLffFPJqfz7bbFN1vk8LMIlCDuvhrJzm1Vyy3LAgNlVAXsci0h1JBPHM+n3Nf
	 IzhSIkxTvk0WCvaTjLTUnv7+2xOcSO6X4PaPI75qTpgaxLauvfOypjhJduSpdE/xObSgu
	 UIv1uLk4pvWBcy5wx0+K6XEzJGkJ/rM52+E/S4I7Mpa/1JnQHjHuvJP/tvz2ql+erRDv0
	 ZwGIAqhZqZugYqrTb3gnMKUIVUrhKVWvdJ0e8W6liPvbPXAAUr4SBCRRl3eoNhdo4GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734974;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DAnXOQAfZHfXlRhJl/I8FW7Z3FQ7Rm9U9gmqP+m8/Eg=;
	b=eGW/74z7msGYMRPtmoZkNZI2ZNezK/0OMSujuml/wYNfjazWskeNc8MhXQsfkmxbQTET
	 M9P4B6KJyRa0vLAPa/exQUQZKx2Nl5hvlzX2ChAqQC2l80J+9zS6l4nL9PLOmlZaQi1aI
	 Ra/L6F2R4TKoasc5GBPNX3HwzF5TCksjruft634HgHCO9SNrs4mOTOn15bsty0lCnGDI6
	 sJZ2/2Bni3yNmG8bhSGrQ8opFw5R0Yfh2PqOljHZfBNvbbUFq77AW03j6UxlqLX0NZipp
	 zRN0l1LtjV/cZvVzVD/nGc/nEdxw6BEAcpvH/Bi/DtNA7CNO97HaCYg6KzE5578HGIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RTHX//KY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5505606A325;
	Sun, 20 Dec 2026 02:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTHX//KY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 336EA1F000D9;
	Sun, 20 Dec 2026 02:49:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734974;
	bh=DAnXOQAfZHfXlRhJl/I8FW7Z3FQ7Rm9U9gmqP+m8/Eg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RTHX//KYH42trdMug+Cau2HXfccRsDyrT8w8Dx3soF0ZlJQSCu0ojeRtGA1BMoubG
	 9pG6KbNcJ2oACFF/BUMkXyHYDcGKv6UuZ7UIlU1PY2GK5GJvMxDoLC7BO+imue+x+v
	 hCWcWOs7rSHzkcYN7Gjq/FwTcqidFOlDjQD1IplvHe5jmYqZCuX0lFN52un6eSqQjr
	 pSKhh0UB/hknmB+klX4nBp74grtqiWo66HARfh8cUVFKZ4QZa0F8PtsjwQ8LOkS0fB
	 fTzCcSBJC6DWqyYuptoFP74CWd0f1TR1512Jr6oXKvwAxux3BPzTzAuJJkOcgayybt
	 QUjjsdOxAjChQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: error27@gmail.com
Cc: oe-kbuild@lists.linux.dev, Weiming Shi <bestswngs@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, Mark Rutland <mark.rutland@arm.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, lkp@intel.com, oe-kbuild-all@lists.linux.dev, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org, co+bba0c6b49150bef3@bugs.sh, Xiang Mei <xmei5@asu.edu>
Subject: Re: [PATCH v7] ftrace: Finish removing subops after a hash update failure
Date: Sun, 20 Dec 2026 11:49:30 +0900
Message-ID: <undine-1797734970406550390-fa6add58ab5f5707@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261219154204.BLuWZhdD-lkp@intel.com>
References: <20261219154204.BLuWZhdD-lkp@intel.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Dan,

On Sat, 19 Dec 2026 18:06:18 +0300
Dan Carpenter <error27@gmail.com> wrote:

> smatch warnings:
> kernel/trace/fprobe.c:1031 register_fprobe_ips() error: we previously assumed 'fp' could be null (see line 1021)
>
> vim +/fp +1031 kernel/trace/fprobe.c
>
> 944240317711bc Weiming Shi               2026-12-18  1020  	/* fprobe_graph_wait_cleanup() may release fprobe_mutex. */
> 944240317711bc Weiming Shi               2026-12-18 @1021  	if (fp && !fprobe_is_ftrace(fp) && !fprobe_registered(fp))
>
> I don't think "fp" can be NULL.  Delete this check.

Thanks for the report. Hmm, this seems like a false positive: fprobe_init()
checks `if (!fp || !addrs || num <= 0) return -EINVAL;` (and
fprobe_registered() does not dereference `fp`), so line 1031 is unreachable
when `fp` is NULL and the patch is safe as-is.

That said, moving the `!fp` check up front in register_fprobe_ips() would
make a nice cleanup to silence smatch, which we can do separately if needed.

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

