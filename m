Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732153;
	b=ynM1MPpdQ2cLVbypwTXeNSSJzAU/ngeb9Veko9O/4bfnvL3m5eV0snOgeipIOJxjDVGA
	 lduCRMeJlbvtBVoEc0dtKTLW9dXwj6K5+pF7ZGZr/bPp0h3TOg8tsDa5CXN30EmJ+0pnY
	 n3s80DgQBWLpH/Sj8/OrQ5scD1xLg7oaSUoayF585JXNRDFtsSHiG9zT7xonoBQRLEJ8s
	 fedSj3rwUlhfYJY8lD8zpnBEWF7TDE8dxItx2fjvXkGulBCvGaTVLIc7i/VqBeJ0p3sUm
	 bIMuE1SC3CDtLBMTrBUqwENuRR+8oQSnzobXIvxJG/MTZfoktLgPmBU525Ex9fuXYVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732153;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Server:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=E0iIi0ov8VXv6hPRpgSeJaJV3sT85lZa20VI7bA4jtM=;
	b=5thD4SK+/RDWDSyyDNczsSwF9KrlDAiP9jVVIjCx/rGJqun5N5662b63nNkJX6ToBZTw
	 CmlfgSNBFmbrQ5q0H0CfzSDbezNLvIOqY/skZs2jFvRjlM6aVn7SyuGnb1MjfxTZ6T4qg
	 LUk5qJ9sJYL+wuJZSxulm5rEvKBht8S9sY14BSjjNgmcA2KfgL/PCtQrT+P3t7BqHn4Yw
	 NRsReRe4jO1KXDWRzFB50/6YvYqJ+t46ZGlt3SMKSWgrLbmvlNJjzlRzmnhuEwvANM4ef
	 sDzdjvB3m64cwOQ5tTeeVeY4QvrLLx++EvWdrKDY8OnvxVD46XvSyUxzNjxHW1DKk0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=zX3oPH34;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A602C606A32F;
	Sun, 20 Dec 2026 02:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A602C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=zX3oPH34
Received: from omf05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 089CA160ED8;
	Sun, 20 Dec 2026 02:02:30 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf05.hostedemail.com (Postfix) with ESMTPA id D482820018;
	Sun, 20 Dec 2026 02:02:28 +0000 (UTC)
Date: Sat, 19 Dec 2026 21:02:24 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: l1za0.sec@gmail.com
Cc: mhiramat@kernel.org, mathieu.desnoyers@efficios.com, sh_def@163.com,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, Yihe
 Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] tracing: reject cross-instance named histograms with
 variables
Message-ID: <20261219210224.29d2b974@robin>
In-Reply-To: <20261219083021.772558-1-l1za0.sec@gmail.com>
References: <20261219083021.772558-1-l1za0.sec@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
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
X-Rspamd-Queue-Id: D482820018
X-Rspamd-Server: rspamout08
X-Stat-Signature: iuay84sanzqfxrx493xxut5pfwbktjfo
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/rdqJE2wB/n5E/cIeS/1W6c/g6l97aYP0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=E0iIi0ov8VXv6hPRpgSeJaJV3sT85lZa20VI7bA4jtM=; b=zX3oPH34k+cDbM0MssJJND7HXCdAYumIjyiyOx1xUv3FFRqLguLJ0oRiplrhqj2N7Ck9bZKNArgZ74B9qN71HmNce2fyqMSzIx2wvYZe2V8UTMgrEmqDcVt85GaZxkv7mEOSnE23E+y//3GtEoR9LPUWZMUkdwlVJQmEeHt5u0c=
X-HE-Tag: 1797732148-181656
X-HE-Meta: U2FsdGVkX19r26OCB1rA0WP0yDY/oL71XZ+qYkfeFK+Gxgu6Eus/5SN9uG1BBTmQg0IvOLbst0hkL4C/reAUnOB76P+kYWpYtYcCXMvR8RnxIxTeMTqOK+ck+TVjuzA2R7svhYC3D7FT8AAlc9uVUd0VLYEtdI5/jIhFS7N0A3wiNAd38SDW5hRti8LilSrp9+B1waFBM4FdvCNDILdhTqIt1qmApqM2WY0lG3AKZbTiWXXeNsLvoCR/VR0+ep/QFT6KJmsGyFpSNUVqZaPIsaPsMXLxaIrkM813H5BzxQTvH+0iacglTtd6vUVM6AykzYUsh4PVhpM3fePpo0FBekHfCdJhk5R9

On Sat, 19 Dec 2026 16:30:21 +0800
l1za0.sec@gmail.com wrote:

> From: Haocheng Yu <l1za0.sec@gmail.com>
> 
> Named histogram data with variables holds a reference to its trace
> array. Sharing it across instances can make instance removal release
> the final histogram under trace_types_lock and recursively acquire that
> lock in trace_array_put(). Reject cross-instance reuse when the shared
> histogram has variables or variable references.

You can stop fixing named histogram bugs. I'm deprecating it. It's too
complex and doesn't have any known users.

-- Steve
