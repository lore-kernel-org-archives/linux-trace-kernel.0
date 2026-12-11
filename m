Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797010060;
	b=M9qZfHzDjpeRn+LiB9rYXMH74Z8nRPaaXsJ5Kgp3myyJmbuKXmvqWqgB67ceFHRX05LM
	 pWba1gA82QAWeK4cb2AGPkMKTnKiEORBC5AiROlfztcFS+nPvqS7++A8W2Fru9X6ZbHzQ
	 2blVKXVUGExB+zCOeNgfHVb6dfb8el+vYy8rcDIeL2wEpVrm51dnqVtetNMSYMOW0fN8F
	 N7+HE6y6h1A8XIuQApVvDntwRPkAMj1i2uKM4kjDdl42rCl3o+L5+L/9MH9SATf+9KPUE
	 BtWVLnm2QZwXm9M9K8uOIEpN+GdoUinFza6K2m5JR6N/xVWR7aSnGx+alwbSoyl5Bdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010060;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=FNzK5hSoietTuJ1uCLE+0JrNSNpCA3l1UcWUp5hUSgk=;
	b=BZi2fD1T8PQ8OeXZ7GqMrFnUEEhPj5lnyHIeftpHZik4GSlCSLvSoFDxpH0jq4oMk5MK
	 WfggvDyg+m/8saBuS0B4HHXZfW5SGy0SB7CgbaQF24GAsQ6OATvQsdzI5oFZFKWj4MYg8
	 E3qNHwqLJifZCsINRJtZ0TWVaExUbuHceMhLh62w642DJWFvbizy49LKkn7tNm2fIIdp/
	 /HcbL1ei+Z/4a81HS+XXgAY0lcNX+q9NOaQ0jHZe+Dl+zd0Vz0wiaFdmOAs60K0p+YcCo
	 /LKl5zs17TkCHI9kD4GXMor3sO5SZp3xID5AwH77R1RDM6kqhGDtpqJMJYZ00TjZr9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VnE2VTPh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.69
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010069.outbound.protection.outlook.com [52.101.84.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250DF606A31A;
	Fri, 11 Dec 2026 17:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 250DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VnE2VTPh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GtBEX3zHM0KZXBSLJ7qkiYgYhh4I9jLjOGv45mEAzdkoJA8p/HuNzL0/yLSmkYS8NVWC7HzUYpXL9WsoKg9YRgxYn0CZTUC3r+T74Z1Ri1/gISKEuex6+41wmY+X9TI7URiofF0cFzQNGw0mAVv6Hd1v4862PNDb6097CcvV+eYjKitonc/HPGuyla+6uBPlGZjiE/7n/1PZwDCns6BrBjYgCBgOusPBmFz8RdGkN6slxxv0f84RBx5H+XpNHUqXC+4LcEpSqn0LcO6NddO6BDA41QOn+CWAf0/Nwfobrmz6vUooAVokjBjXDlSUm70hp5/lBitbyk4Dl4tLOyxloQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FNzK5hSoietTuJ1uCLE+0JrNSNpCA3l1UcWUp5hUSgk=;
 b=U4A1UKJyw5BzvXvTMEMAh+KqOuLRtJbVupHsMrd1ITOAZXrOMTQep+PGy/pwuwJoakcFPTJaLK9o64okkL1LKVmCJKvmSrlxOJ5gyXKTsb+YKBczr6mH2IUCTVTu4W0LVsdNNU/cQrXZ0w+0QpnwU7PYX5Hv5ojQFi+IvZFReAmGfxnxrh0VQlt5KEMmyVpiaqGi60VBwZjXmqC13Xd5CqUqS7MftpBTF1pYO3FULtYru5zvswCTwIMhCqx5LlF0Qcco1jRE3sQhJjKPD8snjhCwFSfy9eLmuIPNwl1LURUyLa2s20RhE3hhAg4ySl7/v5tQJfxSG/aX3lHrCbspTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FNzK5hSoietTuJ1uCLE+0JrNSNpCA3l1UcWUp5hUSgk=;
 b=VnE2VTPhC0qemnTwlC3e9CxC1Nz5iGuPdWwXxzea6PGnD/cQfyysp3D5HV8onQ5T3VfKk9PpT0Bxsqh2qSvIkLZocJGjy9StOT+LW1F+pRgbtWcsGkkLwnh7/TvMWXCRaNgR3yfu9gkstl1r4LZmgXqSwpVOVt5zK8DKrFsmOye4/b2tahvWiEtt6XSyBQl5bM+xEVrjwOfPoRbObzoIXpgepe+p8jE2oPbP87fs+uamRQoJIAGEBG3krYKqZu4o6RmcLOYVLapXp6oeaDdPBRP7JpkuOvgmYty5tC/YRheJRq9Rlir/wCF27suaopPRrjRZj1B1I5dgct/WSTeDow==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DBBPR04MB7561.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 17:27:37 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 17:27:37 +0000
Date: Fri, 11 Dec 2026 11:27:26 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: konrad.dybcio@oss.qualcomm.com, Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	chandana.chiluveru@oss.qualcomm.com,
	mukesh.savaliya@oss.qualcomm.com, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	dmaengine@vger.kernel.org
Subject: Re: [PATCH v5 2/2] dmaengine: qcom: gpi: Convert dev_dbg() calls to
 tracepoints
Message-ID: <axwyfp8VWJvwVanM@SMW015318>
References: <20261211-add-trace-support-gpio-v5-0-31625ab8bd10@oss.qualcomm.com>
 <20261211-add-trace-support-gpio-v5-2-31625ab8bd10@oss.qualcomm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-add-trace-support-gpio-v5-2-31625ab8bd10@oss.qualcomm.com>
X-ClientProxiedBy: PH7P220CA0144.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:327::6) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DBBPR04MB7561:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6d30916c-3f87-4f0d-8f48-c02795c80313
request-id: 872fdb69-6015-4a1c-f869-08df57ac0cce
X-MS-Office365-Filtering-Correlation-Id: 872fdb69-6015-4a1c-f869-08df57ac0cce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|23010399003|1800799024|7416014|366016|11063799006|4143699003|5023799004|56012099006|6133799003|22082099003|18002099003|10067099003|261021121427099003|261026140227099003|261028144727099003|261021123027099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	e7xJ1IkXYPrIpnhZYERyHxwDIkVAC3sfYS5/eKJVVUa6kSyGD0PP+8rSm68acudwXS5NfopR+r1oKFdg9K2axPqBZjMRIxkxDJ9Zfv7QAJrq+1rnf52ZHD0yTJAxscrqCqqDM78uQ33NwmDbGRnP36YqHUUcKQxVL9aP7ubK3ssH8D5PMGHjlwHdyeTDxnvNgq9+raMWtadGPELPaOzJqHtnS/C6MSsrVA4kVKFlzXqa89gyrN5aNMS3jUs2KjCR+GYXqZlBlrqWdzA5JlrZn84BRDNgNNppazbRJU0PVikT9S27UjKmutRHov3XaayX29g4JgE7I7y7ov8mcynEuGyO4OPv+x0mBPuquCQL4imj9Cmrc64rQHOA4JAyDi3VgqtMDdWy05HvEaGIuWWypl8X4eF1c+SVwraRyTPWKmBJI1ZAwHolICfePnwfHf6Tx/GL9lMqXwCOVLBTLDLj9x/mHpKNYHNNUoUO3WPko36JgGuzZJ9ZX1kmLQqFa+x0h6uxyimDW+F7U7VEjQkem2cfnwAPeIIxgwgvd0Ar4Ldhk1hodqgv264RAe2s4jLv37PbD0g98f9g7ncqa/Lr09o97aj3rCS1M++08y4PFOTSPBQoD2l0DaAePK+pjgcV5AS5YtX/2ZYlTVFg8hNcVIU+djqdjCBkrX/HtHQn3xw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(23010399003)(1800799024)(7416014)(366016)(11063799006)(4143699003)(5023799004)(56012099006)(6133799003)(22082099003)(18002099003)(10067099003)(261021121427099003)(261026140227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2FtZX3QQ8RYeRpMgVJCiMg+TycDKmCiPOjh/BeXVyENR36i73DIM4fvCb/6l?=
 =?us-ascii?Q?TaPY6SOxMTkwViIOqkOjW6OtJ/Tk3DUtnrrBr1p6gjxkLcLCQ2Bu488qZ18J?=
 =?us-ascii?Q?92KDbJNSaWITPCOYAJltvtpAQY0v9EwKyEkZeGnAxsAwPNIbu4FVjs8VE1K4?=
 =?us-ascii?Q?kqLTjfUKBp4oqPuVnO24CAuv70C0b2o/e5n31j5I6gu+FaYFmBFgz0phl80+?=
 =?us-ascii?Q?oJPyp6QBKcb5i8S4Qfy7CFp6+ZQoVWIdA3y82vKvojw3/9hbZg5hoSCmpj/m?=
 =?us-ascii?Q?LOy8cT/DbrvNbGPrx6caxE5xytwFWdwxmNcklXp/9vc5L7K03glTQ4qduMZr?=
 =?us-ascii?Q?4Q6WlD3KZvhVEAw5IHgZshBreVMN/Nwk/jCZ3g8boXPOysErhrYyQ33daqgf?=
 =?us-ascii?Q?8UQELPVp/eAhd/encEKGYJIWxU3uNvZU/7DqlehbMhpK61BAsTd5hsuLIJQK?=
 =?us-ascii?Q?btBIZUTryOoJvxmFNyCKdBQG+Xcv1Xmz/AAlhj5b+ExUDRfewy6hPjfRNUls?=
 =?us-ascii?Q?bFxOo1BEvE80hT+zRGisnlfYF8lR7mWl05oas9u0wZFTUoqWaU0rtBLVzbEX?=
 =?us-ascii?Q?8JKPW6SI505O/G5nKpS8YjRLO8aL2yjQq9tBMJJ7zcERbTlIhwoq4XFR6sa+?=
 =?us-ascii?Q?8vgmqIIg1xVocvomp+bjh5zosX4B1n2giwryzzUFKjbT5DuWhMtlOThzJQ0k?=
 =?us-ascii?Q?ZVolzHZqNTWeHlq4F65BikaBA/iOKMIignd7yh5ZSJz7L56b6R7CSTvUMwC/?=
 =?us-ascii?Q?YzH7NlyJ/xJZW5WigC3aWpFtlC+Hn2BetOW8/W+RcIyU5seYzvjKmpJJasuz?=
 =?us-ascii?Q?0vJdTVUMggTVW1dVJhwCkjuN2irRupSHtQAl7uL2UHQ5IigeY4ysJgivEwsp?=
 =?us-ascii?Q?JaqfZcRKHLCJLqzCCecBtR8xzi5/CuELxvC6L8+Y0Szt7DUJn2ivw6HtqyTx?=
 =?us-ascii?Q?snvqmMEhmMya8NK3QpIQ4vQaLCakqgdfLUfPyO2yNW5VRfL+AuW052bH08Iq?=
 =?us-ascii?Q?RFAIe8/W9UWyytdFqBKnJiQaeFigAWWs7pfQOou/ctiJDhJOe5gnn9+a5rdv?=
 =?us-ascii?Q?Lk5bAg0s7sFydgqG7SRe7jj76ooLoUbSHBwzMAS+kg4TZ/1fKNO7SkQGFMvq?=
 =?us-ascii?Q?vx6n1lhLusOrJoDFRHNHgKkRXy2pwMrQU9LLvlr1ALQpDsMxSnkM3RjSgr4O?=
 =?us-ascii?Q?s21YLuW1qLhovPUbXaywgxoKVj2+7kgxsGcgfv+H5Vc4lrJHjiAVz9WqtAMZ?=
 =?us-ascii?Q?I6ojGeq68fgrOLfIpvl2D3Toxg0YQSffsxFboVj8aOSlaTlTEoOTC1d+K7gs?=
 =?us-ascii?Q?+B1sGDyaAFlBqaldhg7jj9oyJLT2BJdp8B/fx8lNiaIF1+ZEhjneGpwNchU9?=
 =?us-ascii?Q?4eFGA383bespzH5xDG65jL5W3OD73hj7sIhWof2BatPGPZf91ZUOyx9WguSh?=
 =?us-ascii?Q?QJkAM23ZNMcQoIrZ6GUINJsuWZ5pCMvggr0j3Bf9zFr2SLhZRVZXEbJsKs/2?=
 =?us-ascii?Q?WMBCHLuvQy+xfKYCTqdGfa9ozL0sWL50374RWSdiKo34A8N71zM0lcNLl8FP?=
 =?us-ascii?Q?e/sISnfg9/YcJuRo6cpY27ymPyPQcfNuMHa95zi5l8PGdVISYUJS3HoW1704?=
 =?us-ascii?Q?T5nrA8/wFIZIHTAt4kgdFB+lXTQqAZeax7hL5QnXSgg9xJNlKhUP7gPHh5es?=
 =?us-ascii?Q?q85lME0JWSTg6Og6a2kqPxDNw/H31BmoiSmcLvEXYDsm2yKegssyD6h3PTMr?=
 =?us-ascii?Q?/H1dHWpaRYhJ/OCzN6BBZmlMQH10uDsSQUINgZcBgjAhJPZzhfWB?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 872fdb69-6015-4a1c-f869-08df57ac0cce
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:27:37.2460
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 81sxdWmAOaKw8j/8hebJUN4A0WEg5vkEPKjoOgsOTZ8wrjKVelqbNHu6uWrQ07XempFXxdG2mcqnJTA9VAjgHsX4l/PYYcH9F7Wps7HxYP4pycWBk0qDmpz8ImOUEcG9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7561

On Fri, Dec 11, 2026 at 10:23:20PM +0530, Praveen Talari wrote:
> Replace the remaining dev_dbg() based debug logging in the GPI DMA
> driver with the qcom_gpi tracepoints, providing structured runtime
> visibility into GPI DMA behavior without requiring invasive debug
> patches. dev_err() calls are left untouched.
>
> Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/qcom/gpi.c | 60 ++++++++++++++------------------------------------
>  1 file changed, 17 insertions(+), 43 deletions(-)
>
> diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
> index 3bd1e556a317..7124e4886586 100644
> --- a/drivers/dma/qcom/gpi.c
> +++ b/drivers/dma/qcom/gpi.c
> @@ -684,8 +684,6 @@ static int gpi_send_cmd(struct gpii *gpii, struct gchan *gchan,
>  	if (IS_CHAN_CMD(gpi_cmd))
>  		chid = gchan->chid;
>
> -	dev_dbg(gpii->gpi_dev->dev,
> -		"sending cmd: %s:%u\n", TO_GPI_CMD_STR(gpi_cmd), chid);
>  	trace_gpi_send_cmd(gpii->gpi_dev->dev, chid, gpi_cmd, TO_GPI_CMD_STR(gpi_cmd));
>
>  	/* send opcode and wait for completion */
> @@ -797,7 +795,7 @@ static void gpi_process_gen_err_irq(struct gpii *gpii)
>  	u32 irq_stts = gpi_read_reg(gpii, gpii->regs + offset);
>
>  	/* clear the status */
> -	dev_dbg(gpii->gpi_dev->dev, "irq_stts:0x%x\n", irq_stts);
> +	trace_gpi_gen_err_irq(gpii->gpi_dev->dev, gpii_id, irq_stts);
>
>  	/* Clear the register */
>  	offset = GPII_n_CNTXT_GPII_IRQ_CLR_OFFS(gpii_id);
> @@ -866,8 +864,6 @@ static irqreturn_t gpi_handle_irq(int irq, void *data)
>  			u32 ev_state;
>  			u32 ev_ch_irq;
>
> -			dev_dbg(gpii->gpi_dev->dev,
> -				"processing EV CTRL interrupt\n");
>  			offset = GPII_n_CNTXT_SRC_EV_CH_IRQ_OFFS(gpii_id);
>  			ev_ch_irq = gpi_read_reg(gpii, gpii->regs + offset);
>
> @@ -887,15 +883,15 @@ static irqreturn_t gpi_handle_irq(int irq, void *data)
>  				ev_state = DEFAULT_EV_CH_STATE;
>
>  			gpii->ev_state = ev_state;
> -			dev_dbg(gpii->gpi_dev->dev, "setting EV state to %s\n",
> -				TO_GPI_EV_STATE_STR(gpii->ev_state));
> +			trace_gpi_ev_ctrl_irq(gpii->gpi_dev->dev, gpii_id, ev_ch_irq,
> +					      gpii->ev_state,
> +					      TO_GPI_EV_STATE_STR(gpii->ev_state));
>  			complete_all(&gpii->cmd_completion);
>  			type &= ~(GPII_n_CNTXT_TYPE_IRQ_MSK_EV_CTRL);
>  		}
>
>  		/* channel control irq */
>  		if (type & GPII_n_CNTXT_TYPE_IRQ_MSK_CH_CTRL) {
> -			dev_dbg(gpii->gpi_dev->dev, "process CH CTRL interrupts\n");
>  			gpi_process_ch_ctrl_irq(gpii);
>  			type &= ~(GPII_n_CNTXT_TYPE_IRQ_MSK_CH_CTRL);
>  		}
> @@ -945,17 +941,10 @@ static void gpi_process_imed_data_event(struct gchan *gchan,
>  		struct gpi_tre *gpi_tre;
>
>  		spin_unlock_irqrestore(&gchan->vc.lock, flags);
> -		dev_dbg(gpii->gpi_dev->dev, "event without a pending descriptor!\n");
>  		gpi_ere = (struct gpi_ere *)imed_event;
> -		dev_dbg(gpii->gpi_dev->dev,
> -			"Event: %08x %08x %08x %08x\n",
> -			gpi_ere->dword[0], gpi_ere->dword[1],
> -			gpi_ere->dword[2], gpi_ere->dword[3]);
>  		gpi_tre = tre;
> -		dev_dbg(gpii->gpi_dev->dev,
> -			"Pending TRE: %08x %08x %08x %08x\n",
> -			gpi_tre->dword[0], gpi_tre->dword[1],
> -			gpi_tre->dword[2], gpi_tre->dword[3]);
> +		trace_gpi_ev_no_desc(gpii->gpi_dev->dev, imed_event->chid,
> +				     gpi_ere->dword, gpi_tre->dword);
>  		return;
>  	}
>  	gpi_desc = to_gpi_desc(vd);
> @@ -1071,11 +1060,10 @@ static void gpi_process_xfer_compl_event(struct gchan *gchan,
>  		dev_err(gpii->gpi_dev->dev, "Error in Transaction\n");
>  		result.result = DMA_TRANS_ABORTED;
>  	} else {
> -		dev_dbg(gpii->gpi_dev->dev, "Transaction Success\n");
>  		result.result = DMA_TRANS_NOERROR;
>  	}
>  	result.residue = gpi_desc->len - compl_event->length;
> -	dev_dbg(gpii->gpi_dev->dev, "Residue %d\n", result.residue);
> +	trace_gpi_xfer_result(gpii->gpi_dev->dev, chid, result.result, result.residue);
>
>  	dma_cookie_complete(&vd->tx);
>  	dmaengine_desc_get_callback_invoke(&vd->tx, &result);
> @@ -1107,11 +1095,8 @@ static void gpi_process_events(struct gpii *gpii)
>  			chid = gpi_event->xfer_compl_event.chid;
>  			type = gpi_event->xfer_compl_event.type;
>
> -			dev_dbg(gpii->gpi_dev->dev,
> -				"Event: CHID:%u, type:%x %08x %08x %08x %08x\n",
> -				chid, type, gpi_event->gpi_ere.dword[0],
> -				gpi_event->gpi_ere.dword[1], gpi_event->gpi_ere.dword[2],
> -				gpi_event->gpi_ere.dword[3]);
> +			trace_gpi_process_event(gpii->gpi_dev->dev, chid, type,
> +						gpi_event->gpi_ere.dword);
>
>  			switch (type) {
>  			case XFER_COMPLETE_EV_TYPE:
> @@ -1120,7 +1105,6 @@ static void gpi_process_events(struct gpii *gpii)
>  							     &gpi_event->xfer_compl_event);
>  				break;
>  			case STALE_EV_TYPE:
> -				dev_dbg(gpii->gpi_dev->dev, "stale event, not processing\n");
>  				break;
>  			case IMMEDIATE_DATA_EV_TYPE:
>  				gchan = &gpii->gchan[chid];
> @@ -1128,11 +1112,7 @@ static void gpi_process_events(struct gpii *gpii)
>  							    &gpi_event->immediate_data_event);
>  				break;
>  			case QUP_NOTIF_EV_TYPE:
> -				dev_dbg(gpii->gpi_dev->dev, "QUP_NOTIF_EV_TYPE\n");
>  				break;
> -			default:
> -				dev_dbg(gpii->gpi_dev->dev,
> -					"not supported event type:0x%x\n", type);
>  			}
>  			gpi_ring_recycle_ev_element(ev_ring);
>  		}
> @@ -1416,10 +1396,8 @@ static int gpi_alloc_ring(struct gpi_ring *ring, u32 elements,
>  		bit++;
>  	len = 1 << bit;
>  	ring->alloc_size = (len + (len - 1));
> -	dev_dbg(gpii->gpi_dev->dev,
> -		"#el:%u el_size:%u len:%u actual_len:%llu alloc_size:%zu\n",
> -		  elements, el_size, (elements * el_size), len,
> -		  ring->alloc_size);
> +	trace_gpi_alloc_ring(gpii->gpi_dev->dev, elements, el_size,
> +			     (elements * el_size), len, ring->alloc_size);
>
>  	ring->pre_aligned = dma_alloc_coherent(gpii->gpi_dev->dev,
>  					       ring->alloc_size,
> @@ -1444,10 +1422,8 @@ static int gpi_alloc_ring(struct gpi_ring *ring, u32 elements,
>  	/* update to other cores */
>  	smp_wmb();
>
> -	dev_dbg(gpii->gpi_dev->dev,
> -		"phy_pre:%pad phy_alig:%pa len:%u el_size:%u elements:%u\n",
> -		&ring->dma_handle, &ring->phys_addr, ring->len,
> -		ring->el_size, ring->elements);
> +	trace_gpi_ring_info(gpii->gpi_dev->dev, ring->dma_handle, ring->phys_addr,
> +			    ring->len, ring->el_size, ring->elements);
>
>  	return 0;
>  }
> @@ -1549,7 +1525,7 @@ static int gpi_pause(struct dma_chan *chan)
>  	 * client needs to call pause only once
>  	 */
>  	if (gpii->pm_state == PAUSE_STATE) {
> -		dev_dbg(gpii->gpi_dev->dev, "channel is already paused\n");
> +		trace_gpi_already_state(gpii->gpi_dev->dev, gpii->gpii_id, gpii->pm_state);
>  		mutex_unlock(&gpii->ctrl_lock);
>  		return 0;
>  	}
> @@ -1585,7 +1561,7 @@ static int gpi_resume(struct dma_chan *chan)
>
>  	mutex_lock(&gpii->ctrl_lock);
>  	if (gpii->pm_state == ACTIVE_STATE) {
> -		dev_dbg(gpii->gpi_dev->dev, "channel is already active\n");
> +		trace_gpi_already_state(gpii->gpi_dev->dev, gpii->gpii_id, gpii->pm_state);
>  		mutex_unlock(&gpii->ctrl_lock);
>  		return 0;
>  	}
> @@ -1712,8 +1688,7 @@ static int gpi_create_i2c_tre(struct gchan *chan, struct gpi_desc *desc,
>  	}
>
>  	for (i = 0; i < tre_idx; i++)
> -		dev_dbg(dev, "TRE:%d %x:%x:%x:%x\n", i, desc->tre[i].dword[0],
> -			desc->tre[i].dword[1], desc->tre[i].dword[2], desc->tre[i].dword[3]);
> +		trace_gpi_tre(dev, chan->chid, i, desc->tre[i].dword);
>
>  	return tre_idx;
>  }
> @@ -1806,8 +1781,7 @@ static int gpi_create_spi_tre(struct gchan *chan, struct gpi_desc *desc,
>  					 TRE_FLAGS_IEOT);
>
>  	for (i = 0; i < tre_idx; i++)
> -		dev_dbg(dev, "TRE:%d %x:%x:%x:%x\n", i, desc->tre[i].dword[0],
> -			desc->tre[i].dword[1], desc->tre[i].dword[2], desc->tre[i].dword[3]);
> +		trace_gpi_tre(dev, chan->chid, i, desc->tre[i].dword);
>
>  	return tre_idx;
>  }
>
> --
> 2.34.1
>
