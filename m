Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.90
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798392071;
	b=UOsj3iO58fcNfzvQ7gisZrICYHFdO0Fg0jEHjPQfwDf4p1KjV5lync2m/2MNZcYTz9Bl
	 y0t2v4jNTyqgWV4afKQamDYzt9+AWsrQqKvwnqcK7N8lr+84Cc503tPlVKs3N46od3EWC
	 PCKwp5PU7Vkduekp8/Rerasjwm6xU/DbNC1j/LqYeGj7mhvdh+FmPaMPU/dwMGm5Ce9Yi
	 Oqwval6O8obLw7QleQt9M8cwVQDxDaU2xOKdG+3wd5PFLNmyL2kjTaBGBqCtMZx/kegq4
	 sYIvdvv6pIW+TwifuL1/jjE9gcQL5Ut2fjXCvb8vHk+IkH3zghx59Edl/j0H4M1GZpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798392071;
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
	bh=GaFPyVWGdZXEyuGrxayq3TyNVpKMwgNbnyM2z77kBz4=;
	b=QLxxmypesY6t4GH2suc6I+oiiS5D7BlhX8uFMbHNYC83l+7PjtkcUkCgpjB4yQLvb/n0
	 AjkUkPrHtWmyhlDM6seaSXyxQhM1JtGbuXI1CMhf7rLlrRe+VCD1RkMwC4QMAEFu9NYSF
	 dqKgEOg9wKj5x+GSmlQQnI7EUBANgWhBAAVBu44V0Gr+mX9ETc29r48iOlvQ6fI1HUMtL
	 pqyfBKoMUwjE1yxFCY/pw3KCzB9/MYCV1J0PchIaCOOE6qVg2N8s0zlFvHYf2R7Aal+gy
	 NzPj4dbnaZRXo+ux3sJ358nftNjCJ1mo/IB6EU4Twfp1kkRG6eQahRBXliWMGHIAkRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=pgM1f6SF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.90
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11020090.outbound.protection.outlook.com [52.101.229.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BCB606A31A;
	Sun, 27 Dec 2026 17:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54BCB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=pgM1f6SF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gQhoV93nb8Hxwj3T0np8RtFCHkn3UC+A6lrB9dGadiXUqt5VrM6r1vr3ATC4qDm0v58M/sbfjfpoBq+bkdXGrFAhNTAKGh/Zmz0sM9bW0LIK9eWLvVbPF7lkoXxyPEQKyIK5IdChopwa9ixJv5P+iWezWvAmLbLk5HttsCIupSu1fxF8AcjVJ3vlbnbbny3TnpAHBCQsBLvzMH7EVCsZFYQErvCRiDrRrDcBeU62v7PSxn/FwoAaapk9vWZlJ+m7w8d320fRE6h5godtK6zoFfzbx6wiAnAl5eeICyFFdrRLXW1GAzHZM+FUCGcurKCoQNWGvMd6O/vxxuueVSLbBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GaFPyVWGdZXEyuGrxayq3TyNVpKMwgNbnyM2z77kBz4=;
 b=T4NtFeN1/gX6/E4bGaZuNqn0UBo2hemAklLlqo2JIlN7yqurQd+AJChF074s6fdsYgi7KgJsNhqpVz7OJh9if7K8e1FEZQLW9FvLi6B2zzi+sLdLRFZcdR4sOZ1obhb6ZWy9+hzjR1GTw0P7hNjjClXFPBog3X6vx9ocEPWdpPzAKOmzL3PoAyyydlCt0p/HeHGEn/bcedL1V51sv4TUfTfiOMIvH0Vc6K7+llIpJ+t5AlkL9IE5Y+7H550vFKjvKR+OGVWOHEKSWlwevyV8/CM+Rdy+D10JcgabibOccCosr9YmjAZgcyAY5VAOUEoXL7Ql8OBx5JNc8nz4QXXOQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GaFPyVWGdZXEyuGrxayq3TyNVpKMwgNbnyM2z77kBz4=;
 b=pgM1f6SFxr+l4c2TPae2+iGGYOlIyv3zNymM/7Utgan9JpF5312Os7H0EKmFTNDCPlvhPmSZiLNIaVRFlZltd2AjRnZulq1hXqoDtIEN0bmReG7A9oUUTYCNSUv/K6GOCbsehW8G+DAxt7f7e0Pn1Rpfp3uOkk1w27RuvxTEfyo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYTP286MB3501.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:39f::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 17:21:06 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%3]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 17:21:06 +0000
Date: Mon, 28 Dec 2026 02:21:05 +0900
From: Koichiro Den <den@valinux.co.jp>
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, linux-pci@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Alex Elder <elder@riscstar.com>, Arnd Bergmann <arnd@arndb.de>, 
	Bjorn Helgaas <bhelgaas@google.com>, Frank Li <Frank.Li@nxp.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Jingoo Han <jingoohan1@gmail.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Magnus Damm <magnus.damm@gmail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Randolph Lin <randolph@andestech.com>, 
	Rob Herring <robh@kernel.org>, Sherry Sun <sherry.sun@nxp.com>, 
	Siddharth Vadapalli <s-vadapalli@ti.com>, Vidya Sagar <vidyas@nvidia.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Wilfred Mallawa <wilfred.mallawa@wdc.com>, 
	Xincheng Zhang <zhangxincheng@ultrarisc.com>, Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH 1/2] PCI: dwc: rcar-gen4: Replace pe_rst GPIO PERST with
 GPIO reset aux driver
Message-ID: <azE6phVB3htIgDnV@z790sl>
References: <20261028172133.20903-1-marek.vasut+renesas@mailbox.org>
 <18b4e960-caa1-48b0-a5aa-f3585274787d@mailbox.org>
 <auNPg8kAs2_O2_9R@ashevche-desk.local>
 <d71a988a-988e-4769-8966-0ca54eb00528@mailbox.org>
 <aywDS90g-zKpmVJW@z790sl>
 <ay0djXYytu6WOlRw@debian>
 <ce7aee95-474a-4c9c-ac25-b2dd2ee7c561@mailbox.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ce7aee95-474a-4c9c-ac25-b2dd2ee7c561@mailbox.org>
X-ClientProxiedBy: TYCP286CA0066.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:31a::10) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|TYTP286MB3501:EE_
X-MS-Office365-Filtering-Correlation-Id: b7b6e7a8-d1f4-4ac8-ef45-08df643dcaaa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|376014|7416014|261223233116899003|366016|23010399003|1800799024|4143699003|56012099006|261009223027099003|18002099003|22082099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	iygRz5c1CwNjb5lHi3atDj/E8iHMLnw5enr+POAMQQC6lE2NMO5EwMtYTAB4+G/vuLd8GUm6t8jkEwpEp+n1aaQm59nWWWDVDkqQAqxNagpWpzhRQW3DLEnM3l9L9JhWenoYLVgCXuMV5grjmxLXbIcoFSh/pdmYXlvBo8AUd0sGH302owN66BHvd5ZIWRukLe8pXjL+JCqznigOKORC/aU48Gqo5mwQdPg5KCFELmFJeTfA/yTZlWYVViYcWGQJj9Qs6sVVphAM0nvLC4tBxtUSIOq7kcU36Lr9av6+Eu1AK0TqVJx+S72LIn2JhbEJPp77k1AbPjEVS/6oobvUbjaw76lY9iXxpq+JXPccrZRiii85lT7QGYaLl5t5whYQg0K/StCUDZr7PdJPWJINBh2kfiOvtMWKklXb5Hb+ytlXtBEXlg18feuqVEsacb7JDaJHkjhRHZsGmZA4fZmlUwbWjrD2qw/MzVVStaeGNTVsLXQvqymo6P4FwT58qqYUXjYaJwL0Um8EB00QMIlyAsbie845+x0c/NaK/rL0XTZQauZgRcN7eiyh5/t39xWgdFEaQEp1Z8Ixd5pxGrbt5lkWix0iJiyW8DgW5/+xsTeSRj+/WAl6f33oJ+DRWhX9WWeCF5suNt8JsegTxKGkIp3S51uGNneaKN2f23ce1dw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(7416014)(261223233116899003)(366016)(23010399003)(1800799024)(4143699003)(56012099006)(261009223027099003)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+pMDXBdYCaX5+01ZtyX9KQ0pO71OZ5LgM0QCQqq+xN8RKX9hPwjZb1p4Wa1e?=
 =?us-ascii?Q?6zn+R1A2r27GzVBPwUCY6qgAdEKKlLr6vbd89pnLQgyAXlrjvzc3DEnRxyLF?=
 =?us-ascii?Q?LYKXJRbwgDoHb/tqwDRyeybhsHGtEEmWLVb4J21RxXfS10LlKCTy0xzWC0Yi?=
 =?us-ascii?Q?LsKbG+JcfIE2W2q/NhYo/FuklxEJGX/3nFxg779ut/+8XpO2wF1jJFd2BKUH?=
 =?us-ascii?Q?+SIEkm9dxRfvtUvx4kZacWSAHdiqnzZ2qeIxpHD17mMsMgTRz31RbyuOiAV8?=
 =?us-ascii?Q?jh/e+CzevIGOiMHeHAWhchnDoCyJ3/zuxLNAjD8Ur+R8p3kA1TvpHMF6HvjE?=
 =?us-ascii?Q?etz/vOhJjwABxevIroH1dYV7pCK7WWVSjeKmyNkuL6nrfJ5n7H51PsmhRsxd?=
 =?us-ascii?Q?jTt0caQILDabxd/plSBdMlbkWgLKUi1kgfR9dA/9XJI/viqfptt1x62VwE8z?=
 =?us-ascii?Q?6U0i7AR5vH1Or+IrxJg/ugDxxNnMWurryFj7QyyFcOTWECgpY7oF0bkjCsAj?=
 =?us-ascii?Q?JgACmb2+R3ts2CqtiIQ2v9CS/0wSyDJwB+CsxvXJc7dFInEHlL9m7nxhHiPN?=
 =?us-ascii?Q?ZBxNWkfMqsGAzLlvBPJZXbw+AceM2B4YPZZPpTEQPjW0NJgBLpvHqzrJgv24?=
 =?us-ascii?Q?Iyf8GeKOC79m9kzSGqUmki903nDZPT3KewbVoGpUwA3BmkqxJqKjOe+7qB1a?=
 =?us-ascii?Q?s4yWMUTJV1F0wCbWvdBson30+QY+9wCaY/C/pyt43cnSzCty5KQWxtTUcL2T?=
 =?us-ascii?Q?hnTAicRx9VIrcU88zU5LWgHkn45oCjXYJR2T3saaY/IPy8TE1x0snfY7Jsa5?=
 =?us-ascii?Q?oFWmkc4/A8S06qGoJihsWdjsfTggL/uUJ7kYzrUDTItn4JCeaVGdmDbBCDh2?=
 =?us-ascii?Q?fJW92gKOjISL88vYu9ZMBDuo/GH4Ld+2ezkRV6hckoYlnvneGHOl79+QokWv?=
 =?us-ascii?Q?MdvPlrZz1vWU4osJ7UhXz6xfAUJWX/oJsAjHONwwvFqqJ/hZvlDrH0KIUKcW?=
 =?us-ascii?Q?rkaEtvpCoDebKJpo88tIj0vMca32qFKK18PuqYB3Q3GF/PLDCBAZbJZiUWRr?=
 =?us-ascii?Q?PEUvtK5uoCAOUpq+Jp4BZ6raTAebU5ZP7rNKBR4v+LUyBMlTqyGi82ZmOJ/Z?=
 =?us-ascii?Q?KXuQ7L00qpIh24b7jwv6ia5D3Ts5x0CJmzVAXwsZGaLqGZcK9ZQXCS+Teeg8?=
 =?us-ascii?Q?FLP3aFyhFXBfcUex6L+Adfy+Dytjk6Hbt5Fy9gCNnAZc0RiNX87FM3X/1iwl?=
 =?us-ascii?Q?hm+LGXjdrkx6Oa0+XVDfOo9U9I8QJ9q8XcoqHZR827CkSp0uV8Za+h4vSrQl?=
 =?us-ascii?Q?vIYXOjN33+nRSMDqh1s98Ale71AacyGk2A7aNeg7Rl2bs5XBSdtJPguAbIUr?=
 =?us-ascii?Q?N9t6QQgHLOU7TkCqqs8pROGgFjZOuaeKuMLLGMz0WfWXV2dmlRRjP1P8k5KB?=
 =?us-ascii?Q?4fxuscdCPbosDgUsZSq4vsDpmpQdCMzaJIOfcY76JWug0knSpTR/knfm93xy?=
 =?us-ascii?Q?h0N8sbSLFiHkcYIT4PRU7Zzx5op5nBsI1t7K4wC7I5v4LLBxik4ryqmAkUjx?=
 =?us-ascii?Q?GV0yi3tYQmXH9vPlrqnRbuozyKfuSknGcur6Pq1EYArzDbWaMzGUcpOFYCyL?=
 =?us-ascii?Q?iqFYFSBbCB5xgfBpyy+3xA8Ni4NkzG+exJmkf01JpmwvlgubGQa0Z40SWFoP?=
 =?us-ascii?Q?6tXhEjrx0odP8ey7gUt/tdF4Ta1nuSgv2cxDIveDNenMBf9DOjPHMYA93uoX?=
 =?us-ascii?Q?YHSZ4m6A5Zk9ULSBlPw9qXY5elgYTTpyw06L6LApzLuOc6wSzrEQ?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: b7b6e7a8-d1f4-4ac8-ef45-08df643dcaaa
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 17:21:06.7734
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +3PIZTPqztPM0J7u+a/pktUCBpdTf/cBH7mNgREFqDaEaM+w/AtHvtkJkXx1CGi/VoQ/SLpwbP+U86xUQnYlNA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYTP286MB3501

On Fri, Dec 25, 2026 at 10:13:34PM +0100, Marek Vasut wrote:
> On 12/24/26 2:27 PM, Manivannan Sadhasivam wrote:
> > On Thu, Dec 24, 2026 at 02:40:58AM +0900, Koichiro Den wrote:
> > > On Thu, Oct 29, 2026 at 05:19:35PM +0100, Marek Vasut wrote:
> > > > On 10/29/26 2:52 PM, Andy Shevchenko wrote:
> > > > > On Wed, Oct 28, 2026 at 06:27:36PM +0100, Marek Vasut wrote:
> > > > > > On 10/28/26 6:21 PM, Marek Vasut wrote:
> > > > > 
> > > > > [...]
> > > > > 
> > > > > > Bartosz, alternatively, I wonder if there is any way to request the
> > > > > > reset-gpios as reset controller reset here already. That might be even
> > > > > > cleaner, but I don't think there is anything like
> > > > > > devm_reset_control_bulk_get_optional_exclusive_and_also_request_the_gpio_reset()
> > > > > > or devm_reset_control_get_optional_exclusive_gpio_reset() . Maybe something
> > > > > > like that could be added to the reset subsystem instead ?
> > > > > 
> > > > > It's already there, if I'm not mistaken, one describes reset-gpios in DT,
> > > > > and reset-gpio driver takes care of this.
> > > > That part works fine, but please see the DT snippets in the patch, I have
> > > > both resets/reset-names and reset-gpios DT properties in the same DT node.
> > > > That is why I need this crutch.
> > > 
> > > Hi Marek,
> > > 
> > > I just wonder if it would also make sense at this point to move 'reset-gpios' to
> > > the Root Port node in R-Car Gen4 DTs, following 1af156149d9a. With PERST# as the
> > > only reset described in the Root Port node, I think the "crutch" would no longer
> > > be necessary.
> > > We would need to fall back to the host bridge GPIO for old DTs (somewhat similar
> > > to 250eea5c06f5?), but we could still drop dw_pcie::pe_rst in favor of something
> > > like rcar_gen4_pcie::legacy_perst_gpio.
> > > Please correct me if I'm missing something.
> > > 
> > 
> > +1 for switching to Root Port binding.
> Don't we have to support older DTs ? I think we cannot get rid of that
> crutch.

That's where rcar->legacy_perst_gpio (or whatever we name it) would come in.
I would just move the existing GPIO lookup (ie. devm_gpiod_get_optional(dev,
"reset", GPIOD_OUT_HIGH)) from the DWC core to pcie-rcar-gen4.c as a fallback
for old DTs. In short,

  Root Port (Gen4/Gen5)      -> rcar->perst             -> reset API
  Host Bridge (old Gen4 DTs) -> rcar->legacy_perst_gpio -> GPIO API

We'd still be able to drop dw_pcie::pe_rst and avoid the crutch of using the
first unused reset index. (Sorry if I misinterpret what you meant by "crutch".)
Moving 'reset-gpios' to the Root Port in the old DTs also seems to be in line
with recent discussions on linux-pci. The downside might be that we'd need to
keep a wrapper like the one you drop in your patch #2.

Best regards,
Koichiro Den

> 
> (sorry for my slow reply, I am still flooded by emails)
