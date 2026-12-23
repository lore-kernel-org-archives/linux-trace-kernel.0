Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994584;
	b=rGahuiLKH+3hCDZju5C1ysm5H/xfANj0CvrO2s9a/MdHeAaaVB+tuibrXjdwo+wUdzkY
	 3zBzZDIhR09fAC3qS7anQ4XXZVCTEqRq2bQQZwaLrOHz2NO15W67KC8Iyt/kzjS5Cr9zh
	 rfCmlRN68G6Po+0XLCKEv+Ldyz2O/CdQxwzdUi0o/1vVsderbZu/VRTRXz4W6MhkZQoQb
	 sPI6RMhPp15bP7mwrtH8qNwCOmeHtYy7QG6UHeKgSW6Pads3KF2BpE8Cozi00enpK/6W+
	 G+Z/pZ0sp4FIevhpvFYY710h493daTOdtAq+UNkLPbMTvaeK0EHBICh2U9S2Is9iPCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994584;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=sQ3bHmHDT8wZLUCvuXi5IKK4pOlWcDcURLLbF0FpG9g=;
	b=bIqLQCMTpoImANLvOv71KxYtVrfldXNC3Ev7/LW+UXG5rHfpdw/YADwcy/PCYjRcMXSd
	 3bRHKHGSrqY/34IFdOHVCYLzky3OINQs9bfYTtr83hL+9+CoNTRtTR81utLvs8UMIuGTs
	 ALLib9cP+Xzj3bxN6b5yskwv0wdH0ODRv1zd3t+hAbIMMzxWoe95WBLDdgJKjECIIu/4B
	 Jn4mKyxlVPDfq8r3W1zPEwjkjznrmN9yvo5q0AdDslN9Ci6//DngE4uzCaAhcbllKpFzV
	 EWnUtYtVX7SJYm6a9ibsdrDpZsrQkvp7FSKHRoirIH6bby/Q5+FYpTESB/5xgP0menQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=VN1Dh4md;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63ED2606A337;
	Wed, 23 Dec 2026 02:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63ED2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=VN1Dh4md
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=sQ3bHmHDT8wZLUCvuXi5I
	KK4pOlWcDcURLLbF0FpG9g=; b=VN1Dh4md+Ftkgli9pq4D3bXnhOH0ThKT4RcUM
	czECi9FtEumOP11aktdsfqSyui8Lr6oWKZEJfPXxeRHiYxQb3FYtzRNEYXE5szF9
	TrPZDDdP7alkfGQEytUno+WkC7sKw7/XSmdWdOFZhIZNiiJvUyE7lpdXswoi/B2W
	1ZGNig=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgDXhR1VOCtrm9TBAA--.41990S2;
	Wed, 23 Dec 2026 10:56:21 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.96.95])
	by mtasvr (Coremail) with SMTP id _____wB3f18yOCtrTcIfAQ--.3910S6;
	Wed, 23 Dec 2026 10:56:21 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: avoid cancelling autoremove_work synchronously
 under locks
Date: Wed, 23 Dec 2026 10:55:41 +0800
Message-ID: <179799454117.30141.9211167099617767863@whu.edu.cn>
In-Reply-To: <20261222091844.799e50bc@gandalf.local.home>
References: <179785780420.243262.3671591471270705077@whu.edu.cn>
 <20261222091844.799e50bc@gandalf.local.home>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bg4BCgDXhR1VOCtrm9TBAA--.41990S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOs7k0a2IF6F4UM7kC6x804xWl1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxSw2
	x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxVW8
	Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Av7VCY1x0262k0Y48FwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48J
	MxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4xMxAqzxv262
	kKe7AKxVWUXVWUAwCF54CYxVCY1x0262kKe7AKxVWUAVWUtwCFx2IqxVCFs4IE7xkEbVWU
	JVW8JwCFI7km07C267AKxVWUXVWUAwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4
	vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IY
	x2IY67AKxVW5JVW7JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26c
	xKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAF
	wI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07UOqXdUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYKCGsqmLUWLAAAsQ

Hi Steve,

Thank you for pointing to Masami's fix -- apologies for missing that on
the latest tree, I will make sure to check linux-next / subsystem trees
first going forward.  I will drop this patch.

Best regards,
Keqin Zhang

