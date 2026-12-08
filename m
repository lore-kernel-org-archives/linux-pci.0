Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796694783;
	b=iNnXsqR4ymAuBlu6WwJLQk/R+bmswbTt0upi17J0gffzgnOzJCKaKXBCgMmpcAje+qT2
	 68updsNL3MlSMdtrCdsPM6b4Y00y1F5xH/vuMyJqPgwoM5KGpGdIjNDu3tSizOjOFU6kK
	 Vmz5Jv0KKeu5Elc0YNlSx/DV/Jr/uEECHZ1rnwe0vlyeX4J+8jSacq9IUOYc0Uzblqt6O
	 CF4guxMadiaMVtYb3JC68jalEUJTbucF0T2xLGs4tCKgqlNafiEUmNoyI18riWBmwLfuu
	 xe2B5HXLJrU54O7+8fiM7D6MXBhLkm4FD8Ug4ZNsGuchcBLLixyOP7g5oUf3GhIax9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694783;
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
	bh=qV8oAfHDhI5haQ9midcenZa158n7DcmbW0XG0y1Lfsc=;
	b=jgcCriEywJ3v7d7Tv6O5fwfgQVlsmPT6rjmrm1rqikanYzW2wcsqc/VVyeBydsaU4tNk
	 Vppz3CUgeqiB//X7quAPRFw/rh9z+v7onYIGP92y7BeTqg4nZJtdmFpDlGKaGO4UC++pq
	 dkAEMPsjzlDuZ8kR3MJ+YznVYBkf8TB3/nMiGx0sTn0/Tso1dUt8cDPGFmrsq2EoiZwew
	 +1NWLXfL4FWwJdqZaI0DRLt/ldCVMVgV00xEJk3jNaOsIKKqnj6a63hIUvm71A6RzssaT
	 04We8BW1bO0iGPv1q1elTf/ohS0BDntE8Q0YTJUcOrB+YbXI2nZg8+ZKOG0UEYC3/DA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=N3LXwJyb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.77
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11021077.outbound.protection.outlook.com [52.101.125.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9315606A333;
	Tue,  8 Dec 2026 01:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9315606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=N3LXwJyb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eJC5qcPfOflN4be26X19J2taJW54mbW9PizfDMM3iEQPkrX/1di50b4ysdy1GpQvnQ2YNb/aQDKbme+j3kMwmoGFwG+QuiFR7KSkKYnS6OROi2h8i96LOZ0SQMQ8r68Vnef1zvIJnFnh7m3LVIOej1T3VFMLP7Dpl8vFqBemhujjhiVaUWwfA/rsUdkWePq9WpUaZ6p8g7wfRDg8WtZ50FctsgB20qMxOP/oshSiv6uY2aaRK1dZBe+7GKMzLQhMtHIg8Z17RUSnD/JO4SexMXDHIf1r4MjMQPNCM5gNuq0UvD/lCW/lJyejjNvfZs37sIUFOYgteihzlrsth5APsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qV8oAfHDhI5haQ9midcenZa158n7DcmbW0XG0y1Lfsc=;
 b=I1BxkaE5k+VgVvT3guanpd4Dn0y9xVv61R2OPq9ehlT1TSRXMYKZV71K1KTalTs04Q5dvrq3a63FkubtFl2UYNcK/cXpA6eSfkG0FP6ofYkQ4oDSVygpqdfVZwcuD+HtLgpiavb1eP/Nzyi6+TiD+hdqBNepGxizqrTW7VsTu3t39iDNJ6o7Ejm7ZLTeWHE77PUu6NWhhFiguBJdbMvfPyB1Prc/XHllUNg2QlmDwwOCx5X+DhKSyFBif76GII6TFnrvJsDDTCbUO5225YbY5a3zfVk5lOx5Ob78rq+7NAKbLxQEPPpDdVhv1XQdnbArl3UtlQA78GRcb+Z78EjVSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qV8oAfHDhI5haQ9midcenZa158n7DcmbW0XG0y1Lfsc=;
 b=N3LXwJybv8unLVI0cLF/89BAD9dvyFSSpVY3MDwSKgCaCSr+GLDWkJVrfQfGDwyupVP6FAVoiGXa5QDdqs6yd+mH09MHc7awSkxtjq6WcCxQtQ/oXatJTWq3TvVecRr0tq2sbMcwxvnLYsCQ5J2IPF2aVwcTHdLJpe6jjOSr8e8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TY3P286MB2949.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:314::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 01:52:58 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 01:52:58 +0000
Date: Tue, 8 Dec 2026 10:52:56 +0900
From: Koichiro Den <den@valinux.co.jp>
To: Niklas Cassel <cassel@kernel.org>
Cc: Marek Vasut <marek.vasut@mailbox.org>, Rob Herring <robh@kernel.org>, 
	linux-pci@vger.kernel.org, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Magnus Damm <magnus.damm@gmail.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH] PCI: rcar-gen4: Set SRIS mode in
 rcar_gen4_pcie_common_init()
Message-ID: <axbMAG2k7YQGx-h3@z790sl>
References: <20261129154135.277882-1-marek.vasut+renesas@mailbox.org>
 <aw0wuZd7GEyuH6R1@z790sl>
 <acc0d399-cb0f-4dc0-833f-ec64315266aa@mailbox.org>
 <aw_hWjIxZp3WoNhw@z790sl>
 <axGea-ozOExpmTNX@ryzen>
 <axIRrVqGQm2I_23s@z790sl>
 <axWLuOpgjLf9doYu@ryzen>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axWLuOpgjLf9doYu@ryzen>
X-ClientProxiedBy: TYCPR01CA0130.jpnprd01.prod.outlook.com
 (2603:1096:400:26d::18) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|TY3P286MB2949:EE_
X-MS-Office365-Filtering-Correlation-Id: d388f4ce-0baf-44c9-6e60-08df54cdfbd9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|10070799003|4143699003|261009223027099003|261021121427099003|261022105027099003|22082099003|18002099003|3023799007|56012099006|261102123227099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	JCgDQa6B/gtZBcpuy9nTs6//ac3BnBNHdx5iUL1QvBGI2qrNlzw72qQY0Qdm7mZ3EvaeA4IbVeK02I4Mt2C/h9iw17+MuHdaxiPJFiMQbWB4IfU4B1k7Z94mm9egpYjH0YkkuqTqO1Rp2g5i+WRV9nAscf1RB/XBn93Zn7Oxu23JEZODopQPv504wDEK5Mz7FzepOE9RLEzhAIY6Qy54KuKIYTRsVOvT6FSF5sLVr+soBO8u/Modg9lqgzZKbLvT5+93B3hXHKTFH1phkx/YIskGf7OurvNLGNqZH6139XPEeM9/BVZLAzs33PT/hTMxwy4V70+JgMkx2y4fHJNPt3YPymOVhSky3Jznu3Oda8LLjB2XJ3PDaEw2aqRp47+Q1xx9gjC+E6Y7Qc6KeXzF2omDDjvxwQz0wVGVAdhL0YXB70GePmQkg+YvldFRHCtxGsyYoZlCl6VPYhpEAwN80c2XQ/CTW/lDIzTWEgxHushC6dh15s2N1c1xuPeyc70W91yGjlfmPPEB0SlYP4uPcaPoCn6lnsI9s4UFttvNKTrhHzMn3K9qF5GkCoLo+1K7yBGp9R8iJrpKJCBfqrOEcqVZPiVMHGj/7Ld4roHBJao=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(10070799003)(4143699003)(261009223027099003)(261021121427099003)(261022105027099003)(22082099003)(18002099003)(3023799007)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IKXtbovu3vU4H7RYhI3SCUZUNbrFDwmVOeYN9XNWaN32cd7i13+omiO8bOe+?=
 =?us-ascii?Q?wGHXL+BZcQyev2w5HUOf1N5g7fKz100LsQhwfLkTaUBrBnwoj9+aavwuJdtr?=
 =?us-ascii?Q?vg45kwc1wFL88UprrEILkBMUP2pidiLGZNHjCpSU8wNS1lI1aDEOpGJ8u06T?=
 =?us-ascii?Q?EJD0R5QUdckbQsz+8PrMMMGJofG+etikstJEhQnyWyWmcI5myDXpuki3zSFH?=
 =?us-ascii?Q?w5s3+Im3N5fZlcf/g4iLN4VQtZc9SrtL8bjJH+cb3pmMqflYYnBA7aaKG3wq?=
 =?us-ascii?Q?+X8hDcbqDbUIdBLJKg1khxn8QKabCnzHHEsAx7wj3eOWKW7kXfLTPKLpBp8l?=
 =?us-ascii?Q?D+LkPJBeWvZ6c1mwcNQZAF9PUx/kPAHA4rUpoAtaBOgj2niv3hoI4kMoyKi5?=
 =?us-ascii?Q?rPvirFdfx5B642tqfltvAnB7EL5rJkJXC5sYSxPy7WuUNI1W/nKHhUab+Y1R?=
 =?us-ascii?Q?brXbpJqSmbzKKRQlTcnzVqIsMmDSFFgwp7a0m58jEtyChY4vC/Qe/Svk/1vy?=
 =?us-ascii?Q?3/zoLi9nbV8WGxSJBf0HpisLsIdZeF35gMqzUWUvKTamk/+TxEa9XRRvyusK?=
 =?us-ascii?Q?01ysRfeLwk98W1S5M6cSzA3V01ackliaQOhYn4JETGS9DNruP7HKv+EEw5C8?=
 =?us-ascii?Q?rpqtqTrl5vVgFIxRoorsL2m2ZIP7VPJ6task3BWpNgaU92yhWNLuwXp0MFj0?=
 =?us-ascii?Q?mHHxOvq2VlBPSBleIC5W8FHvgYBwm2L1D1+BnVdnb1J3rQ+ok+h3A4CPIcUr?=
 =?us-ascii?Q?OitKwgMcNWv552NKCK5FiTsMlN/YPyOGkebMB/A2617bAwjIN0VhyNYMa+qm?=
 =?us-ascii?Q?rUPwEuqaqBPUSGLnNqFymq0U1YtllCO4hv108TBGEVemwVeSsFRtq0VvtRf7?=
 =?us-ascii?Q?OZkOHexklJwWIzooCzWSRd7YAH3ID3QhsJx7+fbnoA8pZ0yvVhw6IOvyS93m?=
 =?us-ascii?Q?tQtMNLD0aP7Slk96G7FQ0fqnoqoF/iUgpG0g2PeuXbWC9QTV1g16xxDj78EB?=
 =?us-ascii?Q?PldpIP5KXEKCzbPzDU+sQdr9OZrubWWynkuAjK+psYrGEbsIbKYi4vmCFeEg?=
 =?us-ascii?Q?TU6CivnTEnTIo9bDpjwYoF0dfdAf2aWQRoIFQ0vhx65Qq5NsgabmlyHr1gpE?=
 =?us-ascii?Q?LtjtzjoVU0Vy+s+OKJYlcMbti/yflK9BVbdBfcau4ndpPSnkA6kX8JPFl0nF?=
 =?us-ascii?Q?Cb5wEL1C4icML0H34T1XBiqSYNMhRad492Xk8sDHZ3OBUoNwtgdSBhVwiaK3?=
 =?us-ascii?Q?abfcLpw6DBkRpZ0on58Mz+VsKfW6mlnVZxNwqdhWhpSrOK0donILvFLcltkk?=
 =?us-ascii?Q?OIw99vVAg423ql0AkzZHj1bSq60W/vpk/W9rARrly+iQ7UMitZFXg08IoHpK?=
 =?us-ascii?Q?NszTfB52pAZPOGy2trWCFZqpHZiQ6oGFtkmhRkhFub0z3Plk+/YvuFYO7mxX?=
 =?us-ascii?Q?321UcSdelxDvpMFbCtPFXjVqNXH2nDG+9kTtrGPVtoD9kqsVrKOydGeUptUM?=
 =?us-ascii?Q?I3H9WUcU8a6KnJpLKcIk26vCqJfIvQ9818vqFtr3ccUVotgWixGOobxbktEZ?=
 =?us-ascii?Q?yLaNaj266qhwPgWYHf2FXxp8ZlLPo7aSfBt04RTqfUYJThsJ17RyqftpCbN8?=
 =?us-ascii?Q?9PseV9ao+H1jf9q5W4QCHpJiH6ofomuVwAZ6STzq+qTjRfB2+Rw/TayCzLwx?=
 =?us-ascii?Q?b5G+tJsuREKYWvvbiaRYS9Hrdyf/t8n3mXdrGdi0ONu5lR+rFMwAIVVdM+4p?=
 =?us-ascii?Q?vguFTVhXSnujgmq0gcOiaibujP6yGKJdoKQCTyQCl1ndLyEHpXQq?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: d388f4ce-0baf-44c9-6e60-08df54cdfbd9
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 01:52:58.1656
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1I7wekfQ/RO9as6sz/oTcTUNWiQvoB57K0rvTwxMl6Kaf/Y5fN2Fl8rpJbxvSNLrqV1QIGfS9opH39nUTdcb6Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY3P286MB2949

On Sun, Dec 06, 2026 at 05:22:16PM +0100, Niklas Cassel wrote:
> Hello Koichiro,
> 
> On Fri, Dec 04, 2026 at 11:26:03AM +0900, Koichiro Den wrote:
> > For S4, Figure 104.5 in S4 UM puts SRNS and SRIS in the same "Separate REFCLK"
> > branch. So I'd expect the S4 driver to use the same controller settings for
> > "srns" and "sris" at that step. That's where it seems to me to differ from
> > RK3588.
> > (Marek, I'm sure you know much better than I do. If I've missed a knob in the
> > controller or its PHY for selecting between SRIS and SRNS, please let me know.)

    ^(a)

> 
> If we look at the patch in $subject:
> https://lore.kernel.org/linux-pci/20261129154135.277882-1-marek.vasut+renesas@mailbox.org/
> 
> @@ -265,6 +266,9 @@ static int rcar_gen4_pcie_common_init(struct rcar_gen4_pcie *rcar)
>  	if (dw->num_lanes < 4)
>  		val |= BIFUR_MOD_SET_ON;
>  
> +	if (rcar->drvdata->sris_mode)
> +		val |= APP_SRIS_MODE;
> +
> 
> 
> This would come from device tree rather than from static struct
> rcar_gen4_pcie_drvdata.
> 
> Setting this bit obviously enables SRIS mode, not setting this bit would
> be SRNS mode.
> 
> (I assume that S4 has another bit that controls "Separate REFCLK", which
> is independent from the APP_SRIS_MODE bit.)

I was wondering about that too (how best to handle a setup where we know the
peer endpoint uses its own REFCLK and refclk-mode is explicitly set to "srns" or
"sris" in DT).

What I can tell for sure is that Section 104.2.330 of the S4 UM calls
app_sris_mode=0 "non-SRIS mode", while Figure 104.5 says to set the bit for both
SRIS and SRNS. That's just what I was getting at in (a) above.
Even if "SRIS/SRNS" in Figure 104.5 is a typo for "SRIS", I couldn't tell from
the UM whether leaving APP_SRIS_MODE clear is enough with two independent,
unspread clocks.

As per Spider schematic, OUT4 of the clock generator (RC21012A) feeds the local
PCIe PHY and OUT5 feeds the connector. In a fixed setup where the peer endpoint
uses its own REFCLK, perhaps it could be an option to somehow gate OUT5 (without
affecting OUT4) by programming ODRV_EN for OUT5, when refclk-mode is explicitly
set to "sris" or "srns" in DT. I'm not sure if it's worth it, though.

Best regards,
Koichiro Den

> 
> 
> Kind regards,
> Niklas
