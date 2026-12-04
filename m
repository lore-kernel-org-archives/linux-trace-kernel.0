Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353356;
	b=YfNTCMKbdo67iW7Pdh616AX+cb6fe+aHxVB82BbC5uWrvGC7CuJ07r6aTcmCPVnkUykf
	 7SuetcnVFM3NqQb8SU90/T/RxgibGi4QuiWdbHi3TzNJ3I8DyNwf70SyalXHtuvnZzXmG
	 f5q2KwD23IDIaAABKZ/Alsqa7TzZkcS+Go+r+lz15YALjJ1tuXpkg/X1575HqFk47B42+
	 rm2jqcRZbiUSvVLeFtEX4DHUh5U6qbQsMXDBKeBPEYd6i04Gf7DR5aRwsbP5/mmR5niQB
	 rWSe2R4voDukNsOiUbwujm4C+lRZzyofC02z+tT2FkYFy4NiCLObD/d5g0TVTSoTxiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353356;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:Content-Language:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=pqhLhMfzl2okUd2HzPdUGrdQq5BQiT40KIZB4KeTJA8=;
	b=vsvvuzhb9boxhEMQiGr8wsg22aO9zHFabJgqm2PxrBXxdtju+bkisPNFx1l149JqH/Il
	 iNYWQikHICiZMyJmlsMuQPu/ldCK/PD98O8lWIfZYgn6qcx4A5VSveiYNRntO5BtqpyFs
	 OFtDSticx01F9Z7FNjWfWbGM0ryD0W38CQJhoHVRIyP5rjbeV8mIS9Q/vZ7Clbe6uAWlY
	 XSNewOOWjE735EcGOK2WRLJlYZhIprfyrS/IiW4BZBrFDn5z6DCg9eJy2G2PYrG6rBB4z
	 tQf61duf7g8JOLFO7ah8bKO22FGbEFsw0zfz/QUQNAk7J20sFb+BdokaI6cb7NZadDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9A1E60A2609;
	Fri,  4 Dec 2026 03:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A1E60A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [111.9.175.10])
	by gateway (Coremail) with SMTP id _____8Bxd7VILRJrh5slAA--.11679S3;
	Fri, 04 Dec 2026 11:02:32 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.9.175.10])
	by front1 (Coremail) with SMTP id qMiowJAx3c47LRJrQVk5AA--.47110S2;
	Fri, 04 Dec 2026 11:02:22 +0800 (CST)
Subject: Re: [PATCH] LoongArch: cleanup dead static ftrace files
To: Julian Braha <julianbraha@gmail.com>
Cc: chenhuacai@kernel.org, kernel@xen0n.name, rostedt@goodmis.org,
 mhiramat@kernel.org, mark.rutland@arm.com, guodongtai@kylinos.cn,
 lianyangyang@kylinos.cn, loongarch@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
References: <20261203193302.2572186-1-julianbraha@gmail.com>
From: Jinyang He <hejinyang@loongson.cn>
Message-ID: <ff9ace82-1f22-a493-1a39-ef357f90d357@loongson.cn>
Date: Fri, 4 Dec 2026 11:02:19 +0800
User-Agent: Mozilla/5.0 (X11; Linux loongarch64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261203193302.2572186-1-julianbraha@gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Language: en-US
X-CM-TRANSID:qMiowJAx3c47LRJrQVk5AA--.47110S2
X-CM-SenderInfo: pkhmx0p1dqwqxorr0wxvrqhubq/
X-Coremail-Antispam: 1Uk129KBj9xXoWrZry3uF1xtF1fJw4kJw4DZFc_yoWDtrg_XF
	97G3WxGr48Ca97Grn0qr1rJw1UX3WqqFnYv3WUJr4kXFnxJrsxXr4DXan8Z3s0qF4kWr45
	ArZ5Gw1DZw1jyosvyTuYvTs0mTUanT9S1TB71UUUUj7qnTZGkaVYY2UrUUUUj1kv1TuYvT
	s0mT0YCTnIWjqI5I8CrVACY4xI64kE6c02F40Ex7xfYxn0WfASr-VFAUDa7-sFnT9fnUUI
	cSsGvfJTRUUUbq8YFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E6xAIw20EY4v20x
	vaj40_Wr0E3s1l1IIY67AEw4v_Jrv_JF1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	WUJVW8JwA2z4x0Y4vEx4A2jsIE14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr1j6F4UJwAaw2AFwI0_JF0_Jw1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0c
	Ia020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF0_
	Jw1lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrw
	CYjI0SjxkI62AI1cAE67vIY487MxkF7I0En4kS14v26r126r1DMxAIw28IcxkI7VAKI48J
	MxC20s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r126r1DMI8I3I0E5I8CrVAFwI
	0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y
	0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxV
	WUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1l
	IxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxUcbAwUUUUU

On 2026-12-04 03:33, Julian Braha wrote:
> Linux v6.17 removed static ftrace for architectures that support dynamic
> ftrace in commit 9b4d5d330fcd ("ftrace: Make DYNAMIC_FTRACE always enabled
> for architectures that support it"). Now, the DYNAMIC_FTRACE config option
> can not be disabled when FUNCTION_TRACER=y, which makes ftrace.c and
> mcount.S dead code.
>
> Let's remove these dead files, and their impossible Makefile branch.
>
> Signed-off-by: Julian Braha <julianbraha@gmail.com>
> ---
>   arch/loongarch/kernel/Makefile |   9 +--
>   arch/loongarch/kernel/ftrace.c |  73 ------------------------
>   arch/loongarch/kernel/mcount.S | 101 ---------------------------------
>   3 files changed, 2 insertions(+), 181 deletions(-)
>   delete mode 100644 arch/loongarch/kernel/ftrace.c
>   delete mode 100644 arch/loongarch/kernel/mcount.S
Hi, Julian,

Thanks for the cleanup. The dead #ifndef CONFIG_DYNAMIC_FTRACE branch in
arch/loongarch/include/asm/ftrace.h is still there. Others look good to me.

Jinyang

