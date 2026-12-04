Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796405242;
	b=LM2jlRes4FD6ogLgU79S1cJOxLAiuaCVORVjigqVc20RrS/5O0RHgzCPm4GSscMNMb0l
	 6SWpr5qgQf56PQ8abC7yyl3o9hbS77WO4EtSQ4g6YDcK74ehR8/bAqcFycJy5c2nxGFi6
	 2WgyKkFaM2eOm3GzuHx7NUPhahv+yD9vQAAml5aWaDd4VJ7tUBDa7OHiamgauGuTGHVZR
	 SwvWs/Gia6qAoaLQx6olkS+/RW+QbYk9AURFL/CwAUKxEme9+z8rQRQibbGKUGJptWko5
	 P82j9d6bfXEFB5p0qE/e+rOGE/JngCQajFZiszIi0P+ldAHVYddMLycuUipvGO8tF/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405242;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=sH08zpNQEaiAoSI4xcQh1zOvXDsV8d+DG4umdNNmDUk=;
	b=JykXp21Lbav9BxtcNp1eV2DgkRJ3nK2sdgxlAHpm98ss6IllxchNI1VpaFXiA2KYaRUW
	 egddXzBqRCl7ksOhOf1t33AMsUBKwW34BmeFCxDyww1fRNSQQCwe5a8hRklF06aZV/J5o
	 B6jZ5mwIerWgYRHz1imLgBHgaL99B3pcv08hOOgCS3wAOPo2Xq/VZoZEVZ+10Ki+uk/vr
	 Eushif6qf3WIJYUhh/3iO+0pnpd4n9X+234f1SbNOPxhcXPpI5m6+nwhtQcBieC0PTWPt
	 pKRl0fQnEIeYbHc+AMqDipuu9lsLCZgg7D60JCjdQ+39wOeTFbx5HZkcWAIgU9g1AsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qxurMEwx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.2
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011002.outbound.protection.outlook.com [40.107.130.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E5F1606A322;
	Fri,  4 Dec 2026 17:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E5F1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qxurMEwx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hrB8BWvWWbXUiWKXwBJQXCLxOXzmqsu9DT9gLL4cHqRX/3Am6tCvgUyyBZyTF+vGyjkVv1ITWI4kgiBUct5yU5vd5nWfJ/cr74ZQu9eHhw+wFPg5ubhXzm+2JxycWYepuRS9dwXEO5sI7garz2NXzlIy8XUNfk7xlm8DBUaWLxeqiA4MEOTpLwaxp3QfuYJ2Kdrhyyxnr+RZenSh9yOdijsrX1rxwyidC7e81l4oiCxJ1UZsnby1VY1LWDnEqRM7H0l0cop/QYdLh73e07SlZrm4cZt6VhWYLVTclMmDLifcjjNBM+XESE+ZHwFe+doDUIiNvLWU5mEmefmV7SM4uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sH08zpNQEaiAoSI4xcQh1zOvXDsV8d+DG4umdNNmDUk=;
 b=n5ZTwUQSPKP/yHmKSydlctNVnfGBriQIvohljEtCZlRMisv+FG/wxbiiUPPKn18QxrdTmmoI4AEmGh/dctK5aDClN453t75HUmn3HIOM/Qvx7PSD5NeBN9vaDpNB3Pe7c0w7wejYkN+kGiNDvlfOhA1xeFpzeaL7vWIOeIXztDAjiTIV1JfZuCpV2XhsCz/JCkHr6vZaMJTcUKb1ddzqFno2V+V1htlH5BkjnWY+oshCwYnzgLN8/Erl1qW/9uCPl+U7xa39/iHBL4WP30OCgj/c3K2sZFb/usz0wW5dsAR3Mo+iZZtdQ4dZZi+WguCLEh0vnQ2nS0czS+hbsRUHOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sH08zpNQEaiAoSI4xcQh1zOvXDsV8d+DG4umdNNmDUk=;
 b=qxurMEwxJBIrR0CxjrR7syBLmTTmfcLS4vNa5O2TEamLiSTi7kFk4nR4a1T0RBOOKWCZe1SeX3mm8wUgUEV6yEaE6s+3WmkEknYFYlNOZ7kAd45uHXp6u3tt5JVKU/lSAPP9jojdO5O3p2JcMqJYZoZehkjnqmu99atRZzJOIiyc+y8tspkqIjmsWYspPMx+W+cyH/DLThEASfZIwJNuiO/WIR8rcab5DGT4VhlnBLo3ZVO/Jswskt4HdudwtHQvW5LGpZcqm1kuRh6kkQo4DivF9UaD7I32EkoUQwjHGTtnInpXIxKfVVOgLEu+EzOd1Uf7QDAVnLECAn7JotZmBw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB12210.eurprd04.prod.outlook.com (2603:10a6:800:335::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 17:27:15 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 17:27:15 +0000
Date: Fri, 4 Dec 2026 11:27:02 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Markus Elfring <Markus.Elfring@web.de>
Cc: linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Bharat Kumar Gogada <bharat.kumar.gogada@xilinx.com>,
	Bjorn Helgaas <bhelgaas@google.com>, Frank Li <Frank.Li@kernel.org>,
	Hyun Kwon <hyun.kwon@xilinx.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Michal Simek <michal.simek@amd.com>, Rob Herring <robh@kernel.org>,
	Sean Anderson <sean.anderson@linux.dev>,
	LKML <linux-kernel@vger.kernel.org>,
	kernel-janitors@vger.kernel.org,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Christophe Jaillet <christophe.jaillet@wanadoo.fr>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Subject: Re: [PATCH v2] PCI: xilinx-nwl: Use devm_clk_get_enabled() in
 nwl_pcie_probe()
Message-ID: <axL35g4qQ5fUxGeO@SMW015318>
References: <4d62f3cc-f1da-46ea-aab7-1c69770399b3@web.de>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4d62f3cc-f1da-46ea-aab7-1c69770399b3@web.de>
X-ClientProxiedBy: PH8P221CA0060.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:349::9) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB12210:EE_
X-MS-Office365-Filtering-Correlation-Id: a304176d-7efa-44c0-2fb5-08df522bd731
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|1800799024|366016|376014|7416014|261102123227099003|261021121427099003|261021123027099003|11063799006|56012099006|10067099003|22082099003|18002099003|261009223027099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	YDjD6wbux8s9Gna/YfvdQlW8I1bfirCTfIba7SvvTPWBrfPICKkZYgsWAskeZ4Ecl+/UF1RrDqxVkZgAIIaNncj0JJ8XOL2Cd7Lwch/WHWPs/qvpRtCKD7YJeo4UGFfd4oczWaHcKvNQseEEoaOUcidGd7xQn0eAhHWNgVv7m2BUch/iQCZf9O5NVKCWFjbbB+ISvIfZt0JuZogq+59Cqe9cLjeWsrwj5beENvFBVi5XxI49Wxh/rhNTi886FEl1+2zztdpNJXbmDBjOH/yL4gYAAWkGT0C2NQAA6Agaa189gI7RE2ZAcywJOXbtFWLUyCaiNvQdPsPywZzWcA98nnNe3y5oiQ9CQ5RL20xMLsf/Wxjj/iAMeydiTBCz2wm8QwAynG1GTwR33scq89Z5r5lOX4wuqnU+5CTShdSLr6xI7gos7KO8Clm63AEorHYQzLJ+hXlhVudeGuHDPtkeUkLDCwpBcspoq0drlXw+VJ305dCq/KAV/Hmke+aj+/rB+xxlzM1byuBFs3EnrxGkybeR2NkEQdgqh39fJY32oeViM0FWmkmqc3Fg7iz4GHIKTtLe7dGK5S8XR4dGVk236szuw9TsX6LBGoGCmtQPr2Bqz8n0+r7h9klEFZeG9lpIR2OQHjUWz0KFLZZzhfZiCuVWSKpvCQG4YYrhx3N7kJc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(1800799024)(366016)(376014)(7416014)(261102123227099003)(261021121427099003)(261021123027099003)(11063799006)(56012099006)(10067099003)(22082099003)(18002099003)(261009223027099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TXUwVWV2bG5tdDNsdWNsZzBxSC8zK3YvdEJPR2gzaWgvM09tZWZ6UHhYd0Mr?=
 =?utf-8?B?cm0yRnVYYUx1VHZERGEwQjROZ2ZDcXhhUDlFSUlKZGtGVWg4ZDB3NmJXUnpa?=
 =?utf-8?B?eTV2RmVadjg1OXRHNFAwT1dGOUg2YWJkZVJsY2xCM2NzTWtMOVJqc2p1VldS?=
 =?utf-8?B?Ukx3SGNiUWFNRnhCSmxIRFQvYW1Wa2YrbndNNUJHZTVLSHlWNWZXcWt1U0lM?=
 =?utf-8?B?NHpYOExZdzZBWGU5SWY0V1RHM0FrYlA5VHN1MGUvTGRTR1BsKzZLNDRKV01h?=
 =?utf-8?B?SnlzQmJndkJ3NnE0K3NoV01ZdlYySE1FV2JvY0p5bTViMVluRGt0dFJHUGZP?=
 =?utf-8?B?SlRxRCtzdVRrRVo3UUlvaGJXOUUxMXV3R25iK3ZuZTZHTnh6cU14S2xHRmMy?=
 =?utf-8?B?ZXE1KzUxMXI1ZEVJM0t3Wng4VE1Xa1JRaTJMU05wRTNNVVg1SE9SMEg2SEhL?=
 =?utf-8?B?dEsvRTZWZURpcjRERzBYcFArclFHRllYZ2duSEU1dlppU3M1d0dYd0s3dlQy?=
 =?utf-8?B?QnlHTXIwcWlWb0hUQ2pobkZSRXRTMWUwcWUzVktOWlFra2ZCRlBBaUNTYklG?=
 =?utf-8?B?aTVXaWo0c0FoUXdMYndIeTcyd3loRXZHd1huQVpPbnVtRUl4eFprNTNqSXls?=
 =?utf-8?B?blZzalcvWTI0eHVYa0lIQ1NERnc5V1ljOVVacWh3ZnFZdk0vN3V4S2hKTU43?=
 =?utf-8?B?dFE0a2d2cHJpZU9PYXFYM0orU2VtSFJzamdSSG40dVN4WjJrK0ppbWlDa0lF?=
 =?utf-8?B?TnIvb2taV1J3RUM2NTExU3VUaVVpUGk3bXhtWWl5YzN1c3BpMklYd0YzRnVJ?=
 =?utf-8?B?V3VXNWxjL2xqY0NRbUZRVnpaQWd1S2tocUE4T0ZqSXRLWG12RXZ2KzJqM3pz?=
 =?utf-8?B?U0pMOWNFWEN1TmZ0MkVJbTFEcXZPQ29JMjJoblhvWm9PVXRDVTRTamRtUFF0?=
 =?utf-8?B?bmJJVlJIb1M2RGk1bHJ5TXBkN3YveWdiVys3Z1Fvc2VmeXl2dmc3QlZFMUk4?=
 =?utf-8?B?QzF4MzBaSHgxNjh2T3lkbHV0aXN0d01RT01GYmsxbzB1cndrb1FFZVl0aitn?=
 =?utf-8?B?eCtSQllLQ2V0SmNFazk4SG5lZVVMMTJlbU1SOEtFbUMzVkhCakpmY3VYVnFh?=
 =?utf-8?B?d1dTRlhZREV0TWxYckNJSUJYZmJubGhsQjdVWW5GMVdhaSt1Q3h6S21Cd3VW?=
 =?utf-8?B?MHkxLzFCSEtKamRlQTZ3eHpHSHdMaU9GbTZwajh3SVpVYnVYQ1diL0JPanV4?=
 =?utf-8?B?b0h2aWdjbEZNTEhoaHhtYmpLVlUrenFRNTIzUkdDQ3NZTXdJZjhqTHFsTW9R?=
 =?utf-8?B?RWUxdjRKWVhpT2xvL3Z0VVc5UkJRYWNxaEhVYnI4N0RXRzZFWkRmU2ZlUTBq?=
 =?utf-8?B?djlETm5DK2tpelpZZDhORWh0ZjRKRVBvYWNUYUpubHRESXd2dk9OYXFWUDhs?=
 =?utf-8?B?OWlWQ0thcXBQSkFEeGJVOGFVWmFlNGg5ekZmNkpkUEIzMDhOS09VekhRaEIv?=
 =?utf-8?B?dGFTUHhHSmtwMEtaN3lKTWtUWFgrQUlwUXhUbWJoRW43a2VCS1JhK3NvR0pj?=
 =?utf-8?B?alEzakFvMGVJU24zZ3hvOTJIblVXTDRMWkZyYjc4SWZ4aDhPL2lmOWpvbEVL?=
 =?utf-8?B?ZS9mbDg4SDQyU25Ld0ZhSG9sMDVId3VzOVBCNTNReUhIT1Nsenp3a2RVNFNQ?=
 =?utf-8?B?WmlDNG53b0NUMDl2OXZNZkFUdlorN0ZNY2ZySUd1Y0IzWEFGdUxIaThCZkxU?=
 =?utf-8?B?Zkozb09qR08yM2Nad0txL2hWR1YvdGxpZ1BkZUVhWWRtb01kZkswd3VLdWpl?=
 =?utf-8?B?eGh1a0dDYXRHTG9zUDlOQ2dhTU1CVmFNWEFUUUx6RHYwZUFlckZ5Z1FyeC91?=
 =?utf-8?B?cFVSNGFSbHloeGRYVmZVV2FwWTRYZEE3VHZHKzhtdE5Ydlc2bHc4MU1NaU1s?=
 =?utf-8?B?OEsyNFI3VkFlUzlxS0JRbGdGa1phZU1uRnh6MmJjQjhGNGxtUDNqcHdvU2hu?=
 =?utf-8?B?VVd2K3M3NmFjbkhiZ3kvYlA0RUI0cTNORW4xQURxa08xcElSTXdkdnNXK1Q1?=
 =?utf-8?B?OC9VTlV2ZXpDK3FLZktNTENqMTJ4VkplV25reEF6TmZzZjRJMmVULy9sUk8v?=
 =?utf-8?B?Y3Z6V296Y2pxb2xLM2NvQitiRUJZUmFnNWR3NWNkK1lwU0JTRXF5TjZjNXZR?=
 =?utf-8?B?a3BONjJqWThnRUYvL3ZMSDN6dU9EOEZ4dW1qUGZHSk9ncGV2ODhDLzMzY0cz?=
 =?utf-8?B?SVBzcUhUZlpTOERhV2V1VHRuZzh0RDNQSC9WMmFWWXpHZnkxMDQycjN1cjF4?=
 =?utf-8?B?QU9qckViQndzN2kyZDd2Ylg1RTJaU2NwT0J5UkpvNWRqOG00R3ZIVlErdDFR?=
 =?utf-8?Q?BPDLD7FDn3ZRQy6lNuCnaTeYwevFFbxiU9jVF?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a304176d-7efa-44c0-2fb5-08df522bd731
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 17:27:15.9299
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DDaGh4jwFLukf5Ds/L2MSzW+7NAHYW0546hLLuVIuq3E5/bFuN1CDpCS8Ro5XY85/MxClFQx7uiMGHB9I5+xOHcP8SWfbSqb/9/wEfL7WQXR24+QzKsL2aT3aIuaJa1w
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB12210

On Fri, Dec 04, 2026 at 03:22:39PM +0100, Markus Elfring wrote:
> From: Markus Elfring <elfring@users.sourceforge.net>
> Date: Fri, 4 Dec 2026 15:00:34 +0100
>
> Replace the combination of devm_clk_get() and clk_prepare_enable()
> by a devm_clk_get_enabled() call.

Nit: Need a empty line between paragraph.

> Delete a clk_disable_unprepare() call on an error handling path
> and in the implementation of the function “nwl_pcie_remove”.
> Drop the label “err_clk”.
>
> This issue was detected by using the Coccinelle software.
>
> Signed-off-by: Markus Elfring <elfring@users.sourceforge.net>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>
> V2:
> Frank Li and Manivannan Sadhasivam requested a different change description.
>
>
>  drivers/pci/controller/pcie-xilinx-nwl.c | 13 ++-----------
>  1 file changed, 2 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/pci/controller/pcie-xilinx-nwl.c b/drivers/pci/controller/pcie-xilinx-nwl.c
> index 0dee19fa24ca..fd134317e9c4 100644
> --- a/drivers/pci/controller/pcie-xilinx-nwl.c
> +++ b/drivers/pci/controller/pcie-xilinx-nwl.c
> @@ -844,20 +844,14 @@ static int nwl_pcie_probe(struct platform_device *pdev)
>  		return err;
>  	}
>
> -	pcie->clk = devm_clk_get(dev, NULL);
> +	pcie->clk = devm_clk_get_enabled(dev, NULL);
>  	if (IS_ERR(pcie->clk))
>  		return PTR_ERR(pcie->clk);
>
> -	err = clk_prepare_enable(pcie->clk);
> -	if (err) {
> -		dev_err(dev, "can't enable PCIe ref clock\n");
> -		return err;
> -	}
> -
>  	err = nwl_pcie_phy_enable(pcie);
>  	if (err) {
>  		dev_err(dev, "could not enable PHYs\n");
> -		goto err_clk;
> +		return err;
>  	}
>
>  	err = nwl_pcie_bridge_init(pcie);
> @@ -889,8 +883,6 @@ static int nwl_pcie_probe(struct platform_device *pdev)
>
>  err_phy:
>  	nwl_pcie_phy_disable(pcie);
> -err_clk:
> -	clk_disable_unprepare(pcie->clk);
>  	return err;
>  }
>
> @@ -899,7 +891,6 @@ static void nwl_pcie_remove(struct platform_device *pdev)
>  	struct nwl_pcie *pcie = platform_get_drvdata(pdev);
>
>  	nwl_pcie_phy_disable(pcie);
> -	clk_disable_unprepare(pcie->clk);
>  }
>
>  static struct platform_driver nwl_pcie_driver = {
> --
> 2.56.1
>
