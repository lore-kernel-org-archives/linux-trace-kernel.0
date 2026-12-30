Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650683;
	b=1C9u9xLDm+iu1gG5gCpbrL4qkfo/AS0FbsGcJN4jfMyqDWbhV2OKG6WqZxjiEJgvR2VV
	 Qwbs+upRQUcyaIOjdrSAcjiB430nYhxu38hEBUBfzugsIWRLrCSt9IqlUm/MUx+bnLVxv
	 vndCFmmkAh25gOI3Ry/UbRIuT3/QD2Ru7bRZ+nVU9kAvRndrMMXqNKUZ11e6QbKNtV/9L
	 ubxg39yo0KnX7+d9ISNkleRNLLLZ4ucOd42yIE8W1+u2ghO8YOB59NT6b5t2WLoM8NKMW
	 OhUp9k5silXKeYyYqZgNDCFbYsNV3n2Xjfay6cPXwlNr5Bc5OErW/fBHFkyO1DC47Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2hM9GF0an73Z/b/R4o+XAjkFDKto4/PnnaHZQxGIp/Y=;
	b=KuauR7iM2bsfuZWx2wVXPREV1+tAo7Od9uenpOualpTmriR+dNcH75Rd7ctizOU7zZwF
	 iVU/UTkeYPY2bNDL/uUEyvkKKhpvUgleHDPLjDKr/X/8jJ29d7uxGtqkL27wnEgAOboCl
	 FCjz+WXoq7gbn41MVciAvDY6NbtT9hMU7JQCGwyWYda3McQsYQAclOsXC7v4vxxtSFfcQ
	 jTbVl0om7gaz8W76+i39VIt7Bd8i8a3Oz6AaaGkHX74300HlnAkFWXSBVO5mzTq8WRf4+
	 iZUq7zwQbS6yw1PLdYVg75DNLIcauIQsAfatsqAZdyutA2wZE2w1gRs04X/obBhLHZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSaU8J0f;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E07A606A683
	for <linux-trace-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E07A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSaU8J0f
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f16b711e33so2103056f8f.2
        for <linux-trace-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:11:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798650681; x=1799255481; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2hM9GF0an73Z/b/R4o+XAjkFDKto4/PnnaHZQxGIp/Y=;
        b=GSaU8J0fqU9xGDg9LnJFkCOusYRqB1xMw39j9hls6IQDKG4bpMQ+xqJyjCp4yJEkLo
         LusR60nYQBtXJRYWctRIxf7/3FNak89vHh1jUXnvdtVd+wgTQUKijqDMJV1aw/Yd+j6a
         KtTrgUT3s3RylYafgwp4u+fteXRwQBYY0GICHGRzX81lA+VdTbbpJPytx/OUQWRKG1H2
         JB/hLtpT49RpUPNgeXB3QGCYyOa/nyaiSAsDtvNeBWTRooMSCtwHeuUW70BXdX6R8+KR
         x+iN0VkI0vSCFFicLZC+2sfq2LlBqcHsV6ZzKAC9AkXpVl9qjGIuyUsFPLyU8dleYxzk
         t2vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798650681; x=1799255481;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2hM9GF0an73Z/b/R4o+XAjkFDKto4/PnnaHZQxGIp/Y=;
        b=L1EVZi0ddQ6b04y5Vw2zLldTiLsEOn5I4f9ZUR/XB5n3NpEedUDlA6iTHtHY6GwETE
         SOlmSpUNnJVn3zYL8ne2pYxFL5TSSy1o3PiGoQzE0Lk1h2oyzj4hZ+Xy/Adcju89OhsC
         lrvD0Ls2uFUDe78+9k9srhKl+DOOHAkAYIjOGa/eO6F1EkpPDUtrYHDN3x1vAwgZTn7t
         lFdOCrI74ozftsWYRk8rE33f70E/GaFEnBSJ9czA8gMIHRQyQ0F8HUgO26LWBHiCHKwl
         /nmNPPC56UnWW7MNTxRASNsJYHvJZZZn2VHVuA3mSZTVXPwbohbv+QJBEk44jyraB9J2
         Ot6g==
X-Gm-Message-State: AB4q+uEe9B7FgWVUIdhvIEgkbHOY1HdDvwHW88Y8rSyV9DeFs+NSHEkp
	IWSrrgru+N/L2T6qA/U1APF8DzTAAqR4Rxg08wv/tJPU58Agc0pvSyFL
X-Gm-Gg: AZFdTZd0tFrnup2rmDGWo1WYVUUI6j7un4+/WLd2J6gKnr1Ht/HRvDFJ/jLpwy0LhJ3
	bwkJZo8Q9o7aXArwfVkjIQUhlWsNRvd/9+jLUWwSFsz/p2zNWkpkoqVHg5abxcCKwoWfTlFjoGd
	bZEh5jVOdNjKErbNIsILV7j2RcGGRrdgPvFlYPfM9dO52qZrM4rdmfBzGhH7K9RtPMnwlyJCSso
	yiP9G2pCn5yjBn/FxDrHYtlelDTPVZLA8y6LTYJArNmk5KfLwWjGY8g1hQedsnAlZBfHaZ7KlfJ
	cYWFVs8LGGvaN37xfrhCFxrJjd0Yzl8V4njjj3g9ZmHup9mNpk4AKXentozkmEIA5a3yWSNpPLM
	LpYvr6Won22y2CxZ+eLvM5ClBes+/YEirl8TXzBi/pV0i4Nfqw4g0u2DdJI5bbm3v2v8d+JA5CK
	eo1ME1MJ6363MBjOGWk4WT3ae3XBeLgFC6tpLIhZNgkC07PqxCJCNEgy/j80xYvsWT8W45b3mFJ
	Hj8VHUCQRwPnOeV5Ud3bHvLx1WqG3DNVBsKzxcaRNZanFVDUNWnVAoqMX6U9rymgVOYI+zTXP4p
	dwp71Bvr0WsZNP4RafHRZXtgZaCcI/7oRhKHg/8saSnNzBt2/Uv7DqOHG+4+YmMS9vrC9zTvvdY
	NAsjhIsG010nmDbAaKWbFIlJgQGMBODfAHXRw+VtlcKTOVeixhlbWF2pQ3CPRoEVPTt7SXNTZKe
	zMNuspbkSVkpxkNAGx+X2aYjDPNkplWkWfvt5tTX3nP2Xs8pt32a0or2Q8Uow4MBWuYtUFL7jQ5
	H1nEL7kmvytK/ytZfWEEfpErThypWpaxzq/yw==
X-Received: by 2002:adf:e312:0:b0:48e:6f76:de9d with SMTP id ffacd0b85a97d-4effe7bde30mr33046563f8f.46.1798650681301;
        Wed, 30 Dec 2026 09:11:21 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-5e05-01f1-fc31-fa3e.rev.sfr.net. [2a02:8434:fda5:4201:5e05:1f1:fc31:fa3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm61230822f8f.54.2026.12.30.09.11.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:11:20 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] tools/bootconfig: Fix tracing settings export and replay
Date: Wed, 30 Dec 2026 18:10:32 +0100
Message-ID: <cover.1798650634.git.edumucelli@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Hi Masami,

Thanks for picking up the replay fixes. I found three more issues while
testing the bootconfig tracing export and replay scripts.

1. Parse the config before --init resets tracing so a syntax error
   leaves the trace buffer and event settings intact.
2. Warn and omit the buffer size when per-CPU sizes differ. Bootconfig
   has one buffer size per instance, and the exported XKB value causes
   replay to fail with EINVAL.
3. Identify tracefs and debugfs by filesystem type. A tmpfs mount named
   tracefs-cache can otherwise be picked up before the real tracefs.

I reproduced all three issues against live tracefs in an Ubuntu
7.0.0-48-generic guest and tested each fix there. The combined series
passed 16 focused checks across Dash and Bash in POSIX mode on
bootconfig/core.

Happy New Year!

Thanks,
Eduardo

Eduardo Mucelli Rezende Oliveira (3):
  tools/bootconfig: Parse the config before resetting tracefs
  tools/bootconfig: Skip unequal per-CPU buffer sizes on export
  tools/bootconfig: Find tracefs and debugfs by mount type

 tools/bootconfig/scripts/bconf2ftrace.sh | 17 +++++++++--------
 tools/bootconfig/scripts/ftrace2bconf.sh | 19 ++++++++++++-------
 2 files changed, 21 insertions(+), 15 deletions(-)


base-commit: 0a531c2795b3a8cf6e3c0c59d832409d417445cb
-- 
2.53.0

