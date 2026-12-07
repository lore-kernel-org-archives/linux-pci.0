Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660198;
	b=o0tz2GW5I5Kno0E1EzSyMBnbpyrPGRlfOhQZXsNfeQhn9SYwB+Vb2KIl2jG+1sLm2+t4
	 0GDIYeoQ5j64bc4Z43C77jEdc/DkPGK3lPHowmnfQl29y9SMP3yI4929+O/8wdkIFxFqR
	 shEr6J//a6u9CP89s4bfa6dHK+yS+I6Wr2TJEmNS8/4FPFvvWNODoepAqA0MHVokm1LXI
	 MZCGrDGsbaJV/KpvIVHcNISbfYCDLNWL3wQwd59BwKvDCS7JYZCHj+yC86AFQYiXuQC2K
	 j8q73gyVvLoRM+KaTBuAaQv3qXQTaN3Kf+ndmMFKEmW5cmfu2pPdr07JMqVChYt7Muw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660198;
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
	bh=mzxzqt1v5iNCv5AxgkicNbqQnvGtXLdHrNG9juGqN7E=;
	b=iHj83xDZ6PVcqeUeFlpJ9jfso8x8dpLYNKhjEoWYcPzxGW5yTtPENKVZwHvMchXGDtYh
	 tbVoPYFxiKcpkMSdRFSKdgSV0pXeTU4wNxDnQ89zIShWiNyW+7guLtYJt8EZtG9bC8cb7
	 TElNR4CqtRLWZapf/CRv5977D3hQpuE/XpmH22bxPA5ORT3XLYXeeYqTc9KePBrDZSiQa
	 tPXZbS/L2T20PT5FqgkBXS9O3vLs1jG5aRMEyIqhrBGFWQLZ4yvowaZULE+r/Qvte++6B
	 5ZmzEToIpA7RfT/B3NjUoCgoYCUzb7u/7uTGkkGIiJivGn43et2sn55lefXZgjuo0Jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Jp3hiRlL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.65
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010065.outbound.protection.outlook.com [52.101.84.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 915BB606A31D;
	Mon,  7 Dec 2026 16:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 915BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Jp3hiRlL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QoDnIAcDUh4PKGJNnxHNv0QcgozXkAZ64rWIuqMGRGcYfpjoIVRVDLO+iaf5m30UJ8qJgqBcq33p2aa7wiFTIHcUVyWMgIokkt7ztu0Qw+zQ3UsqwAiLHJFFATLMzZiXS+SmD/o6V1dya09+b/+3IkuSLlri0F/w/fKARew1udKJ93q0Lmzv4ZdxlHw3THOBhQYOW5fF/NaY7odtVj0JQIAK8p0MWzWmfTLCH7mwHlD/lHFAV7wTG13QvjzUImaSZtCcdjk5czj4Yx/kJIID171xN/5L9sKt6Z9dR5QpgzVS6j4Q03sZNsSdPW4uZTxumADrN8OovrbLmfbJiygJEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mzxzqt1v5iNCv5AxgkicNbqQnvGtXLdHrNG9juGqN7E=;
 b=smdD5AQIGCBg+fu2kOCXDH7mFw07ZuGtGDjqW62JFgyS+jdvilEoTWvF8UleqtNlEF1/mbCFgRWBmlSlkSYT49dZRP5MzMzcWfFmVy0+CwI8fVNh/Q7IxZty+VKia6kFAeKvb6l4HDSgzMRjb1C1EllGk6RMOpyaOEfhXWNXLIVGwtP8UG0TXxTAOpLPm79jCOqRzHJaMZsGll7VrENW40jDfjXxFH9h3CaKL5tqAIiwJcrQG0EY5uhPZeoEzuG1eOFbskSq1k+lKucZJ6HfAlFcpB4U4hgcBZLqk5hDC1z4G19wj866ZrJPnVzfucrGijx2lFJ7deQPLFNsWeEDFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mzxzqt1v5iNCv5AxgkicNbqQnvGtXLdHrNG9juGqN7E=;
 b=Jp3hiRlLiXmQ7mpNZ8hYnccJCvAl7ADmG77s0K9SBSLHycQJ8iCmcSIPWeh3XdE903U50Nc18QngNzpa0VXVK0ePlb8lDUwEyH2qGfm1dC4xycy1epcCz6QEC5BoxgXfXFanxLLDlftwC0ebz4G4IeXVia7rJGHESzto2E+HbltYsklG8zky+rvOk2g8dbK13VXrtWGrrPtbpfWc5qENhld4TmyYjAstwRFrT14aMPa3TL9tCRT95ASBl4F4E0zrfK4t6AhAv/AIorLpwT1aawfV424usYktLU/p2YCbdxLgl/DzAHt1/GZaScYCDEMc+TjkIios7v/nANgxWTZ4yg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB8532.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 16:16:33 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:16:33 +0000
Date: Mon, 7 Dec 2026 10:16:26 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Kishon Vijay Abraham I <kishon@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] PCI: endpoint: check epf->epc and epf->sec_epc under
 locks in pci_epc_add_epf()
Message-ID: <axbb2my4Nf2il2Qt@SMW015318>
References: <20261206082942.1296-1-zihengw03@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206082942.1296-1-zihengw03@163.com>
X-ClientProxiedBy: CPCP307CA0005.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::14)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB8532:EE_
X-MS-PublicTrafficType: Email
client-request-id: adc58587-b11e-4df3-84f4-4a58b8f7322d
request-id: 05fe5bf5-9b06-44b8-6091-08df547d75db
X-MS-Office365-Filtering-Correlation-Id: 05fe5bf5-9b06-44b8-6091-08df547d75db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|19092799006|1800799024|261028144727099003|56012099006|261026140227099003|10067099003|261026121527099003|261022105027099003|261009223027099003|261021121427099003|261102130727099003|261102123227099003|261021123027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	TEqNfj0WE6vlttwgjQLWt4mVhCPOo3i+A6jrflba4VdQlTSKAShx/4LbU5SgXYcNUGR+yaascYQrOCXCF/tLF4OSvFpUcxj0KPNi/jgZit0vgsga7lbCYnTZjGdrHk7yloamULmexMJU4DbUcKOrgWucL6yDobGKc/DLsyyPZ9JjOYqi4vHsMS6BBZkGXHnuVrwZ7gS/nzd3xaPX13EhUPwDfLd8ECgu2YDoDjZGz4EXtDBShxqw9LEFutl44SLfrGSdS1njyrEA22Wgwnh8RcY7HoPv3cRoiLw8gq2j++f+4Lze2x3CrO7+M93U0jxBI0K0rmmHU+RzJAcouYjx7i7WPrhZa+q7fEU3+Qjy9BsoAhEsNd27W8xupcHCTnGGdfOTtHGxuwLrPtkfMYlulMg1giD2fgMfdkqSKNJrOMbss8aT2DdPYagsIPBYI649oXKz+wVcubd+qKrh25bYTdkO3kwhx+Y3xI70+w/7RD+ZaombJ55i79ce0uOtiTkgqoX8omxIIlld/ijQHFZpwg1fjrVm8IK6q8VxhJ6QbIioZr8QZh+7z4XIQNJ9hdAfK1hLpDK7dVtet8jPf5EGutc9NLlLhqHsf3YCJ7RexBfON6+FBSIcSEYuGhHEV6qPH4vVvlbLKQqeRooxyVFwBagyy1gbzAXCIlwGFubZQLU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(19092799006)(1800799024)(261028144727099003)(56012099006)(261026140227099003)(10067099003)(261026121527099003)(261022105027099003)(261009223027099003)(261021121427099003)(261102130727099003)(261102123227099003)(261021123027099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1S2DyExVh73BfPBpYs7FlQUjc++WP1TaJvKPmDTGrCiEBLyxW/HKtKPaSsLE?=
 =?us-ascii?Q?ikvLt6zBuhzMyiPmMRMknntzTjVn1isrRCSoEY+Do/azlptHOylP2XzdDF76?=
 =?us-ascii?Q?2b57k7mUvWHZcg6WUkSK1VwoILWt+t8Ryt4E7r65D6Ovgtkyj/uoq3xylVav?=
 =?us-ascii?Q?fV0bWIvAz04kx6b+5jxvzCVgRlxU6mnz3TZjCxgNCF9MvbD6QY3Ib5VtX6lf?=
 =?us-ascii?Q?yGlLj2z4pXb52ET8ya2yxA7VVR3uf2SyIR1ysGQnz7m2LD5m6mfmXloXFrzh?=
 =?us-ascii?Q?TSBZS2IZet8oZgxBnkAvMNVIYFxHx6mbrjbJsyPKEluMI/+afrDcTN4JeQ9w?=
 =?us-ascii?Q?wkK7V6iilp6yl1bE0ZL6YIivog4+sSfokjvVplVSrdXMHSydhN/8Xyk+2V9n?=
 =?us-ascii?Q?WNUyf+qJStWLd6M4DZpJv1s0KE1X462tyzylygidfiKw9mTZiMscCmYcS5vW?=
 =?us-ascii?Q?ipwgHMct2VztDHH9sodGvWplzNU0oEMa6APg1lDEWyhdnLbUQ5e2lZ689y7O?=
 =?us-ascii?Q?Eq4FedQCmhqEvKanrf7sAaUI9RNgljy866Epe66DhvTlKvS5W7eivxP+8AhR?=
 =?us-ascii?Q?YECjzdXyHOqsiE2Q3mePOBVIjx0KTjZ/YDtizHIXrLHMcOstr+X2PageVOhh?=
 =?us-ascii?Q?2DpdQ+t6/iMqtJR0+MG/mNZ0XGzywUtykXy2B8S2zWR0j07UllsUyd5BVKjL?=
 =?us-ascii?Q?Xm6du+jYGf23RPqyYgzQ33IaMoW/IdPFP7kbRrBx8/+vWEhsQjrYQyDL3fpY?=
 =?us-ascii?Q?OJvZOqdmrQxuHBcJO8doijUe91SC0DQ0HwVNpppYRz+tquXXeWJ60KFSyTYM?=
 =?us-ascii?Q?moVw5dxVjhLrbWxz/Cx0fDrd+vhcqfstvjasWsMFRIGCnB9UztOkWQ8KAq+l?=
 =?us-ascii?Q?mnlIGZQRrlB4Unx8RxETdxNyiBoODuRpOecubihN8NBttZQYTN/mFVdEHGa2?=
 =?us-ascii?Q?AAuPaJZFyjgZy1bM2ssAQTByxHUngV6g+3wytgwBquezCO0lzlONXpMN0rk3?=
 =?us-ascii?Q?uZlcpR5OW6qhqhLTt6dG/LwfjJqnHNig7mvqqNvptHG3QUtsQ8JOrEZE2EE+?=
 =?us-ascii?Q?/coWNAdigOFq9eLy85eH8k5GNNz5qdNorHnIFFRWVGmeHGnaKMVTtBDrWPyI?=
 =?us-ascii?Q?NgcuXQsZC8623XGDjYiTGSi+6QbJ5N3RMg+9NgL4gfEbdUKPd+POSs/h9/SB?=
 =?us-ascii?Q?d/vhR8IcFNW40ELKDUviBYJIpR+HuI2tJwx9XyNEnT6bTA5g5BL7/RjGw8Tf?=
 =?us-ascii?Q?QcfasbcgjRg1eW06huscMFZH+Jd38X0mwUm75MqCTRAB8zXJvgKEtbWsrmz9?=
 =?us-ascii?Q?bnQVRERivyLznaWY2fEQSfqv62rEh3ZGg+/JNzO9MaXKA11C8arIj4ZNQMWt?=
 =?us-ascii?Q?ZbwjOZpZ4Ko7g8byPai7p45Qbd/wtWGTjcEIuzMCNa/uhznNCt2aKxvOK8VY?=
 =?us-ascii?Q?0L8zGuohXbUAM/XR5hbIUA7my4MnpyPlmWSw86UPhNYyj8X45KLHukR+yL3n?=
 =?us-ascii?Q?u/uuX+3WsegC5wIzrtvSyi4SMwBgbgOypYvzx4DAU3k+nTKocJ9LCPW/C0BI?=
 =?us-ascii?Q?+3wOEVcGOSnu9PYQCCadGSl8owLJ5sWo3lWRMkdAkOedKO7QhmNeJTEL+Kzp?=
 =?us-ascii?Q?IhBUsw1KWK1YFi2T2Xuoix3Vnk9cT7sxzJyMpiLL2ajmcrspDpU2u86IsAP+?=
 =?us-ascii?Q?5j/v5aTxwU2ASEBbfJ4BlCGg7dcFjac+hEgSQqjRYuDssg31zoHijVEPr3GV?=
 =?us-ascii?Q?SKMO8MVQexrkTxH8j/fGW+iQJu37NyM7q+UtrDxygPTm+OkolxkZ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 05fe5bf5-9b06-44b8-6091-08df547d75db
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:16:33.7480
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PvAVwN1GDoVsZpVmGhyd0ODk9E83TYfE1B4g7u1nLrHxdEHxhr3Q4gL+6egVPs5HptzRf6gN9b5nfrTfJRq1hZxAyAWAhTQVqdQK/dTPiou+aZYruXjqnJOK3+nDJDIR
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8532

On Sun, Dec 06, 2026 at 04:29:42PM +0800, Ziheng Wei wrote:
> pci_epc_add_epf() checks epf->epc and epf->sec_epc before acquiring
> epc->list_lock or epf->lock.  Concurrent calls binding the same EPF via
> configfs can both pass the unlocked check, allocate two function numbers,
> and call list_add_tail() twice on the same list_head, corrupting
> epc->pci_epf.
>
> Acquire epc->list_lock followed by epf->lock (matching the lock order in
> pci_epc_linkup() and the other EPC notification helpers) before checking
> and updating epf->epc and epf->sec_epc, and hold epf->lock symmetrically
> in pci_epc_remove_epf().
>
> Found by LLM-assisted static analysis. Compile-tested on x86_64.
>
> Fixes: 5e8cb4033807 ("PCI: endpoint: Add EP core layer to enable EP controller and EP functions")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
>  drivers/pci/endpoint/pci-epc-core.c | 15 ++++++++++-----
>  1 file changed, 10 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/pci/endpoint/pci-epc-core.c b/drivers/pci/endpoint/pci-epc-core.c
> index 831b40458..14deff2cb 100644
> --- a/drivers/pci/endpoint/pci-epc-core.c
> +++ b/drivers/pci/endpoint/pci-epc-core.c
> @@ -797,13 +797,15 @@ int pci_epc_add_epf(struct pci_epc *epc, struct pci_epf *epf,
>  	if (IS_ERR_OR_NULL(epc) || epf->is_vf)
>  		return -EINVAL;
>
> -	if (type == PRIMARY_INTERFACE && epf->epc)
> -		return -EBUSY;
> +	mutex_lock(&epc->list_lock);
> +	mutex_lock(&epf->lock);
>
> -	if (type == SECONDARY_INTERFACE && epf->sec_epc)
> -		return -EBUSY;
> +	if ((type == PRIMARY_INTERFACE && epf->epc) ||
> +	    (type == SECONDARY_INTERFACE && epf->sec_epc)) {
> +		ret = -EBUSY;
> +		goto ret;

Can you switch to use cleanup guard() to avoid go to?

Frank

> +	}
>
> -	mutex_lock(&epc->list_lock);
>  	func_no = find_first_zero_bit(&epc->function_num_map,
>  				      BITS_PER_LONG);
>  	if (func_no >= BITS_PER_LONG) {
> @@ -830,6 +832,7 @@ int pci_epc_add_epf(struct pci_epc *epc, struct pci_epf *epf,
>
>  	list_add_tail(list, &epc->pci_epf);
>  ret:
> +	mutex_unlock(&epf->lock);
>  	mutex_unlock(&epc->list_lock);
>
>  	return ret;
> @@ -855,6 +858,7 @@ void pci_epc_remove_epf(struct pci_epc *epc, struct pci_epf *epf,
>  		return;
>
>  	mutex_lock(&epc->list_lock);
> +	mutex_lock(&epf->lock);
>  	if (type == PRIMARY_INTERFACE) {
>  		func_no = epf->func_no;
>  		list = &epf->list;
> @@ -866,6 +870,7 @@ void pci_epc_remove_epf(struct pci_epc *epc, struct pci_epf *epf,
>  	}
>  	clear_bit(func_no, &epc->function_num_map);
>  	list_del(list);
> +	mutex_unlock(&epf->lock);
>  	mutex_unlock(&epc->list_lock);
>  }
>  EXPORT_SYMBOL_GPL(pci_epc_remove_epf);
>
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
> --
> 2.43.0
>
