Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351410;
	b=Acdqk2f5QTkM2BRtZ/oga5M+OQTB/U2isH8mEfsSwjpTDZoli7Zxs8EJPBPgTw0ITQ8l
	 Q272Df5BTtQRaV0yrE4o02JqfYAyyZATtGvbTSgQN4d0tUmK/TByz8AgOkC8UHyvqoGwx
	 YdoVZvlIeYMjjXD7YN8uKesOMJYPVN/trASP4c00Wo7840Z4m+hapVnBu8CXrIC+Sp7fK
	 sjny8FHZ+30VyjwudJgQLiczhehDWaYxRi7puOcAcMt+BuSRXhONOQaNEgajoSIMG+f4n
	 UX+3HHwU9SnzQ23qZmU/G5qBMhrhK5qAg7/rpNfDKlFxxZkLgmaXXp4rkOaCVciGbKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351410;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Vjvs41D6Uh1s7/BtYBaWMiD03bXA3N6TbW1+1tKQrmI=;
	b=u9EAetohEWWDBYecAq2gq/vd2dRcp626HMkpo30pa2vdhYLNYdVYveVYkE4W5h1CC0jr
	 pxqmz6cUPdK8BiY2DGkk9fh07ZAZbwtpwt3KwHW6oeGV8J9W59iMBjk7k16qwnlnJjQzy
	 UBJAe3hbyN2uJzLjIhTpvCDzQjob5FVsURR9LgiHL2bVUOnT+bY+MhmZsWRAc4feVGsiR
	 qShTcXOMTA037AmRjtFs2HaI8R8S8ekJPHU6NkF8Y86cJDfHSU4UaGv18/nZNR0FgfWmv
	 3JBZMbjBLD9jDxxZ352OdiLMnYsap2LvYtWYIntGRPV8GXU0p2REquON6stln4Piqsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUIQjrFb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D83C606A32F;
	Fri,  4 Dec 2026 02:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUIQjrFb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09C9F1F000CE;
	Fri,  4 Dec 2026 02:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796351410;
	bh=Vjvs41D6Uh1s7/BtYBaWMiD03bXA3N6TbW1+1tKQrmI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bUIQjrFbTodbloNvqsHrFh0RDVS3r2tlWpJeWyC3eAo+rwRBS3liRq6zwHfyNjjt2
	 k8WMYhW6WtmcMLJjlEjQb0z2FzjK77b3LK3+2fbNaFh5yhsYQ1LFGGEMtNJD6ohxOv
	 JXuo+MG8E8cLKyOzYPhNSdJpIEpl5ta3oLC9YZ64GGUhWM8oc3YuB1CdiNTAewUwdc
	 fu5FaLVFwquxk5aqX5ecpuiWESDx3chSGaFfvzfz0QofavgdG/SCwPO2RbMSGyF3Cr
	 xHaeyam+S97jfgYlsJypUmYFBIui8cYkkjUidzuRnyieVdgruZTO09lro3Ml7RVggG
	 EG6cJQzGn3zLQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F2A2A3924A6F;
	Fri,  4 Dec 2026 02:30:09 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH bpf 0/2] bpf: don't attach links to modules that are still
 loading
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179635140864.775403.16752471492133126425.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 02:30:08 +0000
References: <20261203202617.31741-1-mason@kernel.org>
In-Reply-To: <20261203202617.31741-1-mason@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, jolsa@kernel.org, song@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, yonghong.song@linux.dev,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, rostedt@goodmis.org,
 mhiramat@kernel.org, mathieu.desnoyers@efficios.com, mjambigi@linux.ibm.com,
 petr.pavlu@suse.com, linux-trace-kernel@vger.kernel.org,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This series was applied to bpf/bpf.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Thu,  3 Dec 2026 15:26:15 -0500 you wrote:
> Hi everyone,
> 
> These are AI generated fixes for two use-after-frees in BPF links.
> 
> When a module fails to load, we free it without checking for references.
> If somebody creates a link while it's still loading, the link is left
> pointing at freed memory.  With these applied, the link fails until the
> module is live.
> 
> [...]

Here is the summary with links:
  - [bpf,1/2] bpf: Reject raw tracepoint links on coming modules
    https://git.kernel.org/bpf/bpf/c/fd535e97a1f3
  - [bpf,2/2] bpf: Reject kprobe_multi links on coming modules
    https://git.kernel.org/bpf/bpf/c/3d6bc938760f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


