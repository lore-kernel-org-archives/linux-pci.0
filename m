Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.101
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796888317;
	b=qljjHz0mcJOmM6iUN9zjUKDxhbDyPOQMW+rZYmtfTKFIodcUJD/0qgqIqUQLdxUZK7Wk
	 hwkRR/CUzHR8y3F17sevlxk1v/dCZn7YuAd6RllM1/L+MZYlR5yuy2XgIv/fAY27OAB0S
	 Zs3SZWayv48MmgmAM6g9Cz9JJWnS+azZgoRa9htx13VdP2DatbReNpyZ2o82JgJdhqacA
	 HiaDGXFzViqgwiUoxwmkZAr9l4l24xxSngl+AtSX/Kh1yE+uQEp6xsmT2AgqoXwr5EAHL
	 a2EGtrNkUfk+y7a1waFUMdoKbNjDmP68UruY++j29S0E/9PWlLAxcOfh6ch9m8sw+ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888317;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=EA06NECpyUWA/q685w1AYqi41SDXH0piQpcWL07hLE0=;
	b=4r2LqTPNJXG2YSKdw5ZNfmUf472b4s6JTXVHSnWw0CCTpebBFJ4kX2beojlcm7h/Bj2R
	 WeEJqvkmfZKVrKKX4UBsNeiJcR9Hi9d93xanPqEnre5p9Os7VddFaT8ki/5lUty+Tycwv
	 ZsuznPsRrDU+OdANwVLdOqGwSai6ZHjci90xxuvdi8N+8CKtuTa2nSPtqllik1U1Ec+Iy
	 fhCXhoEtEdNGPPgG3VoVfInbLG88LYfkzTDQfaYXrU44oXVki5XFioAmE3k/MlrszjIDm
	 r85ZBESMJntQsLPDzXuGaRJkucNEMjEib6gdn7M+PSjvuxj1ZkZXHZlzgZlHxQjQcIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b="D/PVYhCR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.101
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11020101.outbound.protection.outlook.com [52.101.228.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94267606A31D;
	Thu, 10 Dec 2026 07:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94267606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=D/PVYhCR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zU5/WdicLHXSo2sYnsUd0L7sFbIjTonUm/R5OxKe+FN7AoaelcpREhAl2zYwC4TwutA2nXLKpq/VannKn+Bxwx0EtagayPrK5rxRztRSL02Ud353mOClDBWBDwxskXgAicKrfNb25T9KFBHo9I6vIxtwrGtD1WFDYh0ktw0YHxp2975tC+O5MOkPZT19jxLfx+VGmUIhCeVbbfCpXe4tkkPOL+Wf+zlwkVp+cCyf1UB+FqtWx93lYJpjGEiXytw0daiwFbPu92SjD00Rles/JVhpO+iUmVWxPld16n7+PG5AaRtRQMDpd1izHOcK0Hg/2zdvUMiUdF+mrLAGziBbDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EA06NECpyUWA/q685w1AYqi41SDXH0piQpcWL07hLE0=;
 b=tVt2ZyJ1xcN2PXMnmc3PpT8jg4hGJpJ4mzKmbxMIX7+GhFZGTSxRABNooElL4+nYqhPkVnmN09Ny8nqZCLUp/foD2HN4aVjUjew6VGWHAkjQ/7f/tScrpplKvPMlX+/IlbI7Rsbsmxy5ltZ6Ou/drFFQfTUT88/OAmvojl/Xy0ujfgjn+Nh/NG/hGxYVAvszyj/CJJA78rZJRNjX8n9h7lcVWrddMFYovYU6LDeh6gaWrvLBUcibfF6JHYZvHsmgUh3iwOIrQZgwEai4sROWwgPElB4N5qfHzX9xaND3Vz8yrbAOzfErgZMRgJB3rbW2uqgfDKqy5j6Xd7/tuvTK1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EA06NECpyUWA/q685w1AYqi41SDXH0piQpcWL07hLE0=;
 b=D/PVYhCRW9yAfoP4idj/LfQ5O6eDlfv1/rKE+O3QFD5VtAJ1Ge1duwiVQHmkSmQayrDphg9ZRzK/JTP1Utug8YPGRTYaofkWsPvH4tSUwjBYlwboFrxhFmmQqS+o8V2OT86Ejl9nebaoeEXp0GN4rOiHbd3Qmahlz1xoxgLmxCU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TY4P286MB6896.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:342::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 07:38:33 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 07:38:33 +0000
Date: Thu, 10 Dec 2026 16:38:31 +0900
From: Koichiro Den <den@valinux.co.jp>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, 
	Marek Vasut <marek.vasut+renesas@mailbox.org>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, Shawn Lin <Shawn.lin@rock-chips.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, Jingoo Han <jingoohan1@gmail.com>, 
	Qiang Yu <qiang.yu@oss.qualcomm.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Frank Li <Frank.Li@nxp.com>, Niklas Cassel <cassel@kernel.org>, 
	Wilfred Mallawa <wilfred.mallawa@wdc.com>, Serge Semin <fancer.lancer@gmail.com>, linux-pci@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 00/17] PCI: rcar-gen4: Recover from link down and
 route Root Port interrupts
Message-ID: <axpWRf_YxlA5ZyEn@z790sl>
References: <20261127031145.2521228-1-den@valinux.co.jp>
 <axazKhC9lYV5VUeI@z790sl>
 <axfpJCkd6CaN_fKd@shikoro>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axfpJCkd6CaN_fKd@shikoro>
X-ClientProxiedBy: TYCP286CA0309.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:38b::10) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:325::11)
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
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|TY4P286MB6896:EE_
X-MS-Office365-Filtering-Correlation-Id: 2d53e1ae-0bd2-499a-1bae-08df56909770
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|376014|10070799003|1800799024|4143699003|18002099003|22082099003|56012099006|261026121527099003|261026135527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	IxSvlCAOowfIvytAv/pAZXLqenvar/BYCfeHxug28rb3kB7r2g7Qfqtvwy4azW7HXdbkRb6MeHfCX44b37HhxFyRr/Hcu8bZBMWDA9aX5zfIVfyKGEL6hTv2Cu3t3tsuA9Nm1g1skvPNpwBnMCPk7kEk6pARrxpYIeURZWfUz8lwI/Ynv/ID/BuJjBe4xYisRVQHaTbLiY3WAX8Z8EHDd91edQgoJGgmh3793bWS59On9Bvf3OoJ7NOmYVyCvQ3Nbwrbpq5aGFqUPV0GSex5qlgTbhXlFmNOc+z3dFeOqJw3TyWvx6eI8XSikVvNrO5zbX57qNGeh24Kv8YL9hI8vcnErWeKYQc3zWxktOdL0mrACb9fUwwY9l1NUUIuLC66n/uFW2aMm49fhOj/Z/bv3Ga7z6qBr1CRUU/1DeqAjLjkHT1jQHTGHsQdlrTVhpYFcHMjFFYl6Y308+0y7cS5+9XUb8WET0HRrQqPctrEATsGoU6fYhnxwnGE+mLnZ5JEfVWl3DpIYYPDf8mxj6u0SQc4en6lkCC/UEhob4Zv9y6GZhEPz8Ylz55dd6wCmKwMG/sL+tDrjXpU8IbTwuzdxzQ7ImgRYD/pmZ4fR4qOmXH6dxXBMQ8p+a2Nbiqy9nxO
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(376014)(10070799003)(1800799024)(4143699003)(18002099003)(22082099003)(56012099006)(261026121527099003)(261026135527099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?eBcKOLQx/vN58zLEOblOaHmhg1R522+97KhlIrglbkoTQPU4RgWIlSRQ/erE?=
 =?us-ascii?Q?O6SUQwD7HABH3XTRoqJ78pELzbzZNQZq6UY4XxbMVDxgtCDB8Oe1Kq3d1au0?=
 =?us-ascii?Q?FQKrnHaO0QZHVEnXbqGprvDplC4g0/UDpeb0tSj+MXp29OlraLMQ9K8qw1Jj?=
 =?us-ascii?Q?c8O8vEQYf10PmMbsfWkMwy2iGfIoqF4viPdupQlZ5RfzqnzXUUy85tWBh8kb?=
 =?us-ascii?Q?FU5GYlrR7GIOg/COpIqCO+qivLeeUDtbg68wN9HPygyXXUhnnNIdDMoo876n?=
 =?us-ascii?Q?XDHS/yAa4PH0xevOMI0AxKk0CV+YoKTJrZqiXOy8ULdu82bDzcLTIOd6sUEp?=
 =?us-ascii?Q?d3bjxgKe5/koT5M5THx8oM9UT1J4k3texO6ajN8XQk9dIJu5wHoyZbc6fPKk?=
 =?us-ascii?Q?Uy4mOBcX9Eq7RPwcW2SIz3AROFsIjr7oO9RuVluV42MMvw2BG3vSoWNXBAKY?=
 =?us-ascii?Q?g0fctcxaOTUesni+IxzFmDdR6063DdU8wkw2IKseANUMDJcK0LqlPverrpN1?=
 =?us-ascii?Q?SycwdvYlkrXrJIDdnydbI+Fy6dmlsGZHRQBA+k6oN0/h5ImvU8UpX7hIv9id?=
 =?us-ascii?Q?sxHNGTpB3hBNkpwaDNJ9M1t1HUK4FdH9D2Qg9wzLiMy5zjp2XdSUDELgvlvT?=
 =?us-ascii?Q?Q7/Ao2BdUo//E77Bhbi/dH9+EaavplYW4S8EpBYu5zlQ/5KU43CKdMr6Mb8m?=
 =?us-ascii?Q?SSnBiye+XQ5eYbUHG1vtZRIA8TEnchrwgti+/KDw01IWfCpNzJMzEWmcLdOe?=
 =?us-ascii?Q?ODgxJn1RdJYoWu2XCSl16BcGUnMZWGpGbVupYTL9YCsGyF22hfDDLWMeWjdU?=
 =?us-ascii?Q?nsBr4UDbsyOw3k6c/+6AxrUc8vrY7yrun7SaK020yMCw3xpfQSIeVr7yZxK8?=
 =?us-ascii?Q?DKTHVyCqJ2MXFdg/c6DkAWZZromkXrLc+rs/xWqHJz8ROTg9yvVNFIwTQtf3?=
 =?us-ascii?Q?6MywHzuxPxWUNVSXh0h4D+42P5LUxr9vFZA/8xutyn9fN5z7d/d47G7dHGcn?=
 =?us-ascii?Q?wkcnhpuR4FFhq2YQuWP+Lzjes4xlWJ1DlIIANh/rWpqz5HO3WlI9y1Bx79Cf?=
 =?us-ascii?Q?5KWkHhQeSOwKHu/TY5ERgvV/8boKOntYfbef18OrKnO8uF2nReHXUz/SO2iz?=
 =?us-ascii?Q?jDDOMbeTZdAX/y4LOpzqGA2krPW+VnTyI9+BJFxZ6XPubxr4nYpl7aZaRiWp?=
 =?us-ascii?Q?frj493pNvRHwr94f9fzVy6mBVm9ce7lhanhMMx0izAberU+zSLg3Ul//tuaW?=
 =?us-ascii?Q?6ml+qrHLHa2Nnc4Gt81re4Egq9Pm8uSDATBgz+Q2ANF6jBm15jKV2am6PhEM?=
 =?us-ascii?Q?Zsgk9+o8+yKWdUzMDCNZkI41UTkh13NaepvI9mTppJHBTfMgScERHs+L0Cun?=
 =?us-ascii?Q?uCz9xNEMPOK5ML+CGRKq3aDyJN7z96DXNBlZonilH83T8B/lE+iXaptPayXP?=
 =?us-ascii?Q?9M69BS3O/jbNgNVpjWRZ231pmA/NitydU6evydiYntUtAXnDWx69NRr3hVGJ?=
 =?us-ascii?Q?5cGY7kaqs9jgzNaoHOH/uAi7l+13uzQIrAiTv9RWssoGeBRMoYjnkjT40eVc?=
 =?us-ascii?Q?PpM57lilS7Y3B4azBEm1VWdSQCQsRk+CGLie6lfTLDz7VNnCRmkB+naW8Yrk?=
 =?us-ascii?Q?alG+ZOS+0SeagPgS0MsAPsiD+V2EXawHlOfObnEjJgqs9OpvZ2N8gJ6T9FPL?=
 =?us-ascii?Q?TGvaw8bdk21vMSy+Wpezp8zR17cB4ND79io4jaZgaMPf5Jfc0PIAD4mXTlmP?=
 =?us-ascii?Q?/YgbmayPAAtT2u6F/cGR78oTIwBodIAaPgfKnrs6C9/jZlpcDh6U?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d53e1ae-0bd2-499a-1bae-08df56909770
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:38:33.0003
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OE2mkoqUfR9Z3AOmhiZ/SMKljJBaZ98PRsy+2YThsFIDbc+WA+7aVdKTIlsA0uRHhFkc7YFWWYjIXTPEMCOuxA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4P286MB6896

On Tue, Dec 08, 2026 at 12:25:24PM +0100, Wolfram Sang wrote:
> 
> > I'll rebase this series onto pci/next, which also has 2fcb7513361b,
> > and send v7 in a few days if no objections.
> 
> Please do. The earlier, the better, I'd think (still hoping for 7.5).

I've just sent v7 (tested on Spider with the new base, just in case):
https://lore.kernel.org/r/20261210072951.3662349-1-den@valinux.co.jp/

Thanks!
Koichiro

> 


