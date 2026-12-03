Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312259;
	b=29XKnpOvol0qqvWIHKu80gs9R7LYYLza7RWgelN+comb3hX+vnrCE5Ci2fMwBGvLEwBN
	 e8o3fYPi0FCjM1+BZN77HIkzfz84hm+RSoPgchlY6yXCaLzS0v77krLog9QeIxoy3uYBi
	 KNtWWvDNS2dCByzQOPxRu/OSGspFpSQ3G5LZJuLipTJqm0vr7PDIYrusiT6a4zuScAWu4
	 QBU/Tj4Dc0xrHmDENvOFRgyUBNbzb63cYQ3s6tnzpTsgpZe47Lg7Ls06LYf0CJ5AJXlR6
	 QE8Q3mp5D5p+xLGVHnk7pBk33VdOUh0ZKcdMR8QN4+kvGU3DrYuYNHES4y+6Xij1e3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312259;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=N5Jy2B5m0peHhU9/BFuj5Yq2mbkFz9OPH3r1tZh3ozw=;
	b=eFrYZKnvQyIe8lPHvMINvXtrLzGvDNN/2HV9SfFXD4Ly7HQOhxsgXJ8hcJylXExind/b
	 XEXi8WdLvG31nwU0t06uTaWT1Y/evRIZlh29GXRZLDPegre1My2fE4YYFXKdTIcpX/Lu7
	 fVPuw+paY+Xxr/d7BBPo4Z6pjonhuQq9Hlb17NlfcvGO21p4QPPjixjxXcMpZxpsthBbF
	 wJUmkBKCv+W+wV10hCCBuUNagcW6kLz5+CG1IAP8VqEVMi7QECY1g4WXfji7k11k/1QhE
	 dGDTxG4k0dwgw104g+YGZ3GbnEypu02SdhBjxdFkuinsVhVGfWZf2MzJkKUEGLcbKnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=gVaOuAwh;
	arc=none smtp.remote-ip=216.40.44.14
Received: from relay.hostedemail.com (smtprelay0014.hostedemail.com [216.40.44.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1097A606A322
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1097A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=gVaOuAwh
Received: from omf07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 09DEC140782;
	Thu,  3 Dec 2026 15:37:31 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf07.hostedemail.com (Postfix) with ESMTPA id 487AB20033;
	Thu,  3 Dec 2026 15:37:30 +0000 (UTC)
Date: Thu, 3 Dec 2026 10:37:29 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, "Antoine
 Tenart" <atenart@kernel.org>, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2] tracing/probes: fix race between probe execution and
 event file removal
Message-ID: <20261203103729.51c30823@gandalf.local.home>
In-Reply-To: <undine-1796308579583228907-e62aa3015b202709@undined.local>
References: <20261202162333.168965-1-atenart@kernel.org>
	<sashiko-outbox-246248@kernel.org>
	<20261202134534.45108fef@gandalf.local.home>
	<undine-1796263434843269538-24408f00819fcaf0@undined.local>
	<20261203081157.4150cbf3@gandalf.local.home>
	<undine-1796308579583228907-e62aa3015b202709@undined.local>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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
X-Stat-Signature: drgt37wnhn686bd5mdtc6p7474hjyjua
X-Rspamd-Server: rspamout03
X-Rspamd-Queue-Id: 487AB20033
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+FLCA6jaIbdtoSwEHMdW0d753dDiHtWvM=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=N5Jy2B5m0peHhU9/BFuj5Yq2mbkFz9OPH3r1tZh3ozw=; b=gVaOuAwheQ9c9mSa+VyOLwJcyynWcthfDxm+dw0tHmCkDTosaxe3PV/AnSJ2Rr4CT1nxUBoOGOwU0/04j8dQkfupNRHo+AacJWnR6kWg+AMRCvN2fscz0hWFoiIlGsJj+etYz1FWcFJ8keR/33/bgwFcg93PcX8J9eeqPbVEObU=
X-HE-Tag: 1796312250-387894
X-HE-Meta: U2FsdGVkX1+BRGExU479yw1R8INId6L4TKOwULogodPuN05nta2DO4dz8dXhjEDJSotiA9nN4mDRFwdrwzI+C6fzMinW4WUqu/W5icxDtWLYfjVUsz7lxMpx145cfduVwDOdjyGS91TffXsCKUGsXcuOQR9Kau78OpzAq/XaFXlr2hpE6eAA3Yktosjanb95wzjXQ3eVpb83v9TX2SdiX1BO143S+WsgNh9Nei9FqO9PaO4If/mBTbM8DBFvFHdMR050EnvKlSjQ6+X1y3dMf9RyfkUkPv9QG78wZw+qCTiW0VEHA50dNNxGPrIDh1D03l2rBbKkc+lKS9xiEAoxm4jL5+Q14fQ9726Bbm5xMkMHDQdAIMlyXA==

On Thu, 03 Dec 2026 23:36:19 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> Hmm, but it seems `guard(rcu_tasks_trace)()` can kick a lockdep and may be
> fragile to NMI. Isn't it better to use (unify to) 
> `guard(srcu_fast_notrace)(&tracepoint_srcu)` or introduce an new
> `guard(rcu_tasks_trace_notrace)()` which based on local variable (T)
> and avoid calling lockdep?

Hmm, I guess we could switch everything to tracepoint_srcu as that can
sleep and handle faults.

-- Steve
