Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345456;
	b=YOQ/VOqsJqUVSopqgkR82wJdw5wOQb5hbyq+evIVr4aNXRMVO4L8Z3CE56vLfnR1IGeS
	 iQTP9oTmiIweQy+IZd+ls1pUKTFsZEmT08nrlLeKNthiyKdKzILZQGqwqdXrK5QZLsTOY
	 YLw8WGDLC4h49lPXpnSdEQVu8Cr92ahwoFc2XbkVpN0y1Xlja1xSg8kU14RwMO8Qx2ac6
	 7eBSAVJXsvLJZIfCiBB7bsyrv0jeK9aGmaI68mw4DwP8ugmKiAjjkQ8cVOcUO8UZlm/8z
	 lk6m7whoVhPxl24iq09SlKSPifPL3I/jfoaG5mgGe+vee6ETShFM9mmyI5OQF4Jhrbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345456;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=lAXjlY1ULsSOQfB7U8UcyPFkq6fbWU77nfinIzAfn08=;
	b=WPyxJL/CU84RwYSFJ6hnwkm3hbz13ZMhU7C0/0fLW2wcq0k7DRSUrBB0nkItEYdhUOEv
	 0ziZuvs4G0srjfyH9XWtsb2Bg9RMZXp1zyA/IyBMqrqP+DS6D4NVwKkhH83kAfyeSI9X7
	 StEK5zyinKqLo2cALuHwpOrYLB9L+k7s9C0pk+AtfGkAcIel6Lqa3ncdgQafztli6ZjUP
	 102ZwpZWfyyJpoeiSitqrqCKkS/vBvZZzQi+QxVDcEBKxNV0gO7S6LMW48VO0MIdQtx6C
	 5Q27OgxCUAzYmpUbyahx1waSBe5aRGPX5koDFtG4QLp8+82fy5+o4Zak3eB9zNIKDDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=uxr3LCKq;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2EC606A683;
	Tue, 15 Dec 2026 14:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB2EC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=uxr3LCKq
Received: from omf02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D87A816070E;
	Tue, 15 Dec 2026 14:37:28 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf02.hostedemail.com (Postfix) with ESMTPA id 064CC80012;
	Tue, 15 Dec 2026 14:37:26 +0000 (UTC)
Date: Tue, 15 Dec 2026 09:37:25 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Thomas Huth <thuth@redhat.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>, Yury Norov
 <yury.norov@gmail.com>
Subject: Re: [PATCH] tracing: Replace __ASSEMBLY__ with __ASSEMBLER__ in the
 trace_printk.h header
Message-ID: <20261215093725.529da460@gandalf.local.home>
In-Reply-To: <20261215081645.84511-1-thuth@redhat.com>
References: <20261215081645.84511-1-thuth@redhat.com>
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
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: 064CC80012
X-Stat-Signature: i4iow7o7fj8qbzjra1mkw9jfmm1se3n1
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/fnnTkR0YROuCu3twPdbpWAqDrGFq2ZDc=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=lAXjlY1ULsSOQfB7U8UcyPFkq6fbWU77nfinIzAfn08=; b=uxr3LCKqjb7vOjjXnvGa0yiAkmFmFz6zHoqMH1ZjPsusHDWLaX1oelK0LZpva8B2QkbE5l8SuQ+KUiMRWG6Ds8/XHPTstEmVchcg0rtUoCYaZbIoS0MuUPTPip/vuFlYgblh0BlEBblW1mt/D64ktDAL04iz1/aW5ZE57+ApWyc=
X-HE-Tag: 1797345446-591685
X-HE-Meta: U2FsdGVkX1/SsmVbgTXEl1w0VtFG/Ghw7FBimIYVbH/9Yi1A0Zt04NaYP+5X155+FpNhPtxQUFSKLli48sfLIzU1JPzzUNy03CndIEj+eEii/3+6C41KPuto15sK0EQ8wzhe4lq38QzRMQVMO59fbJWWDqe3oqjBEoluhKvZ++iHBoxl/Da1ddRLizNg0C41Ce6NmgpvwLEbTThvwm17M9poYWrBso4GeXrObUGh4z96E5JkWuhO60tvWAQalPkX5Qeo3LAsgiTBhohfmYWvHe/8d0TNZGf0DYcOHtmDykNI0kitp/drEbsnU/vIMhupeH+nbPLnZbjyleMt4TPGRr4XnC9Ft83m

On Tue, 15 Dec 2026 09:16:45 +0100
Thomas Huth <thuth@redhat.com> wrote:

>  This fixes the "tracing: Remove trace_printk.h from kernel.h" patch
>  that is currently in linux-next. Feel free to squash it there if
>  that's more convenient.
>  Alternatively, I wonder whether the "!defined(__ASSEMBLY__)" could
>  simply be completely dropped here ... there does not seem to be
>  any compelling reason for assembly code to include this header now
>  that it has been separated from kernel.h?

I agree that it's pointless to have that check now that it is not included
in kernel.h

Can you send a v2 that simply removes it?

Thanks,

-- Steve
