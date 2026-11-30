Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.117
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796027682;
	b=3/1pCjE0IdpTRITvRXex4y3BqC7LDuCJAu8Jex9sH4R7aiFHQE7sqUjLNdxVN1lmJKva
	 1mbrFhum/7e5PnGr9FxhfzZME/u3ElD8q4VA0voN+RWES7PKUPXPRuO2ZY1dLur6RDA68
	 BXaq63IpRtYww4PJsZldb0w1IgSIzLmZ/CplSUD9yy7hAlfImPzqf1gVaRqpA4fYRTBgg
	 gL6k+0Qk8jkQQ4I/MSnXVIKr6/bSAmSBGv/oFMXlv2EwT6/5oPEKrf40ed3wQB8P5ZMz1
	 6FIN49Bxt7PJ6HAh/BtiVUs7MdTRSK5GJCeOO1plajzU8Lu7WnyQvj1zy6Mnm5/P41g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027682;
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
	bh=Uw4rd3Yvk+k9mPO4XdQSSJSweWLqLUVc7tnYYVwYyYA=;
	b=SnBGVoW1wHxdo2raDa4cSHhPYw7a9LNdGiCx5nzkiVrdn/S78MGQ+GuMqRpuuV2z0aHZ
	 RG7OIjqT9LY19HX4Si0XqBtvxZ9e1EBVsAKJnsXk07FLjKf0x8eAeGWc5Q9jRnuyfEq+V
	 OM3+ysP6q0lvk4kgveyqMU8ZoCQDKyV5FbGz6glkbSca3SDBarqH4EnK+50gqCx+72Ean
	 00QYxR3QRzvxjWAfX5yMVu9iopHT6cykXl0pY6KuE02bNO9Zi5EQGMfawoQTyKT3BVDYg
	 V5nVV/9KkqynYdoU5NvZ54h5ahprn6UNVNiPbNAs6RRkPzytU42YpWD4vPwY8QWkS0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=tIVZDyNo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.117
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11021117.outbound.protection.outlook.com [40.107.74.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53100606A333;
	Mon, 30 Nov 2026 08:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53100606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=tIVZDyNo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u/5m9JG6R7cAsIYwJ4QbbqZwzkmSBfQ807Si5rsln4DhQrYT3KnsN/1KROzfosMK1kAtMfJ/L3lTd/lfgFkXRtG8GsOjAmxF3MbhrI7kq+t+RD9nRhtayEkQCAp+PXGZMJnutU1l4dWOHw/9m1KKLKKDbf7RbUXEvxhtLsegBtD2nWPQA4PdRqr2ETJKEVLiJDgFSYuWne9vLu69zHQhEs4rQxOkYrhBBazRwLogobIOeixOxvRzuaE9R38dz34+bls/oBmb/19g747fc4rQlHyTpciR8/OvlhncKwy9EsxOTKO1QnZTBCNo+lPD3DZ46bJx8q5uOjqkiWDMCKwuXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Uw4rd3Yvk+k9mPO4XdQSSJSweWLqLUVc7tnYYVwYyYA=;
 b=PgrE5pQTFBCSoCtayU6AEZTMVmH8EgVuFLDzZdJC58rZWzgMv5+J+Wa3olvVdlUm7j9wzMdgLha01O5iDZhahR9VgttVLJ+/s5k7WNP82jC7hqQNYxCGafk2wT0gRbfHJsz88qZ1fsqdg80Ypofi3J3v9LReimbalTpVwtUpblxlyC95HchatoH+dGy8hBopskpxICfUh6riW2kobsiwHRMXeZBxm9xYNEpp0wskC09D7RC4H9mbSIMsy/dBQ3C16HCguaIKrHFMYsS5IQYV024pkprnUDJihqb7dEFp2WUnck8SdeMyh99H5PNH4ahOKZzv6kjMGDugvuGuq5kcdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Uw4rd3Yvk+k9mPO4XdQSSJSweWLqLUVc7tnYYVwYyYA=;
 b=tIVZDyNoU/VKN31QUYFZizuphl60kgVl5os/7y2TLybaylozSTkItYlKxD0sgFUTzCAKxbrIAzkv58M+dduCDnbb8b7n8s5Xcwyeu+k/232CjJlYz12JBzA69tcYEVcc+H7Yvw9wJdEbf1NOx73G7zgEKuZqmG1RdJqPYhJ8jlY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYCP286MB3008.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:308::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 08:34:36 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:34:36 +0000
Date: Mon, 30 Nov 2026 17:34:34 +0900
From: Koichiro Den <den@valinux.co.jp>
To: Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: linux-pci@vger.kernel.org, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH] PCI: rcar-gen4: Set SRIS mode in
 rcar_gen4_pcie_common_init()
Message-ID: <aw0wuZd7GEyuH6R1@z790sl>
References: <20261129154135.277882-1-marek.vasut+renesas@mailbox.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261129154135.277882-1-marek.vasut+renesas@mailbox.org>
X-ClientProxiedBy: TYCP286CA0156.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:383::20) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|TYCP286MB3008:EE_
X-MS-Office365-Filtering-Correlation-Id: 10d0b754-66d1-441a-f983-08df4ebcc3ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|10070799003|7416014|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261021121427099003|261021123027099003|261022115727099003|261022105027099003|261022075727099003|261009223027099003|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	ZEo1MpY8ZqW4xZsk5kc04ljgtl9Z3UkOS76BReRyucwRhRhpIxcX60sSroHf9KdWtlPGndXLupigmIWzVbmMg4eNeMj4XiWv8qrfkDNNxW3J+igXvELwvosFKfRVIV3o20SIBXa5wU6GZIqHN9RoxXdaU8ELwYJZvDOiSD3RvEZgi1nDCfhr19j21XfSSeaaGMmTfUV7dgzuUqW8TbaC0/gOl5aYmJpCITSVASOGez8e6FfuCPNkr3pMCnJpY3tWx6485TAjrtvzEp7aVBbHu5+S/Zmh9SKq6D01XCGSpDQmcN15glG45SolJfXdSngeRQV8vhBKkM3ZT78zbwOqmrwt/AxVKeTWgI+PQs/5Oo1WwaurBAJWjkhkoZMf6wxBekFkRuOWwwSEZVnA5ZIRFG+GLjkffsDe/180h0phScevPzFe8nHz31wo0H3tbHMYYGLsb4PSyZo9CO2GU5+7OW33gZE2+f4Md7kOM8e8lQW64P8DsRT/GwPug7hxLS4DmC+00HhEVa4nsbG+0oovjZLwgOYJQMNqBUoHz/JBXZaKOUiYzigql/yvWTNVno8KaMnlMAtVl3lz0DHWvquiHVadASIWx84z5D/1jcBlCxI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(10070799003)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022115727099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d3Npc0dVQjJKRENZK0t2NGlEend3U2E2cjNnckpkREJnZmtHbitLZWVkNkxJ?=
 =?utf-8?B?bFJlalpuUk4rKy90NVUvNGROWElLSG52RVI5TXBuWWozYmV5T0FKdStDbmJu?=
 =?utf-8?B?Vm56L1F4NlFBbk9STWI4NUlLQkJjc0h1TkFHajlnQXNUZ1FHM09ZaHY5MEc4?=
 =?utf-8?B?clVEZEM2OXVnWWdTNTdzbnBJbkRFQUZmdkF4d0pvN3JXTkN0a3AxbXMyaVkv?=
 =?utf-8?B?dS9zekZhVVlBSTR3VkhTSHV5Sk1HOTdhRVlBU2ZoQmRTRmZrNzNXYXdPcWdH?=
 =?utf-8?B?YzNRUHVIbEcxQzBWaU9FRGcrVWZHcTJsMHVsUGEzVDdOOS9jWnd3elFKVXlS?=
 =?utf-8?B?ZURzSGNNcHB0S0tuTCtCR1dLOXhZbHFKZjN6dm5BbVZKL2thaW5Sa2dac1Bk?=
 =?utf-8?B?dkVWNE0za2E5RWthdGoyR1ozY3YraGZtem0xVEpLSlA3OWs1WjZsTTZsVGtn?=
 =?utf-8?B?TWRwZy9OVVpkQWRHMEkrT1UrZjNLem03TXZGY2RqUkNSV0d5V1JVYk5xN3pa?=
 =?utf-8?B?a2Ewc2w5a0lMeDA1RmtwNTQ5Wm9KdlU3QUpVbSsyYjhSK3JlM1hDZWVrUEl3?=
 =?utf-8?B?SUFjaGxXdVFsY2VEcHlGeXFCVW5BUzE3Z2dwRTVXeFlPYTE2UXluVXlHUjNP?=
 =?utf-8?B?TncvNzgxaDNsOVFXa1g2ODJ6cllET2l6bnpFTitleDY1SE5xRWJPd1JyZk5y?=
 =?utf-8?B?K0hoRGQ2cExGS1l2R3VJN0VDcEJjSEdzbzR3R09uZG1NYXlLQzZQMnlib1ZH?=
 =?utf-8?B?NWtrWmU4dXk2aFpJaXFqd0RPTXlzMW9nNzZraVE0ZDdUeVNockJZcmg1RUJq?=
 =?utf-8?B?VkZiYWJUQktJMEFTYmI0RktHbEJWazRlV3gwS1JwL0RnSmRUR1drcWxtWDd5?=
 =?utf-8?B?dmdleGV2QmlSczNLWkpEZ3JKYi84YWlXRnpPWWRaQ1ZyZExoakMwL0FOY21u?=
 =?utf-8?B?SHRIL0FUNk1CaHZxN1BGMnp3WVpYUXJWQlU2SVI5ektwN2t3N09xdG5yR2JI?=
 =?utf-8?B?TUsyMyt5WDgwbDluOWxDV3orQmZDS1oyTUIvWVBvYkU4NFh4YmEyZVQ2Z21T?=
 =?utf-8?B?QkFwc0Z2S1dVQ01aWFEvT1V2M3lmY2N5ZisvK2Q4cjVNZHhqaWk2NXZoVy92?=
 =?utf-8?B?Q3cvdjArQnBnSVQ1SmxwWDZYL2JSMmR0bVBvczMrbWVEZTRtQnpsbkYyL0VO?=
 =?utf-8?B?VUs2SnU1ampSN2lVNVd3YkVXelQ5cVJTTDYvUnp3MGR5Y2RWTUFGcktaaTNE?=
 =?utf-8?B?Z0tDL0xOUlZ4cXhHRnRaT0xwbmZ5YUJMUWV6NUFxSTViRy9BTHhoODBRamo2?=
 =?utf-8?B?dTJFUE51VVFsSGJJVHBZRzhnZjVRalk1SGEwYzVqd2FwN05YL2N6emFwUG1p?=
 =?utf-8?B?ZlZsRjN2enY0WWZxeGc5RGFJM1Z2Z29CSXBDSytuWHhTTzFtL3lGNUMrMDhv?=
 =?utf-8?B?Wlg3ekZHRnJaeDF4VmU0aHRtZ0g3aUlIdkRlYi81R2UrVEJIb1U1VlFINnJ2?=
 =?utf-8?B?QXFPR2ZzYVBWNk1JQVJOWEVxbWs0cStnem5EcUliNjltR0hRVHFNUDc0K2lS?=
 =?utf-8?B?RTF1TmF0YWFYclQ4NVZsUk5KOTBwd01uODIwS2RWMjBkWlZKUDlEellacTVp?=
 =?utf-8?B?K2RHSlhVSGlJalczRmhpWFdPYlluT29MVWNsazJDczBwUWdYNjZUWjV4YkZT?=
 =?utf-8?B?cEkrTFpsb3RTcGJ0SWc3V3llNENRZ2NPTEcrMlkvbUQ5R1B6RUlDMFo0SWEz?=
 =?utf-8?B?clNlaXBUMnFTMGhHbGlLa1Z2UjRUL2NVb0ExRy9qNU8wdWlWUU9EdUhMQWlG?=
 =?utf-8?B?WGdnVndrMHJqbTJXL00ySThkT1FjMkozemtjcnErN292SG9Gd3lXVWE3V2Jm?=
 =?utf-8?B?N2x5NWhXd1BjUzBjMTY2Um9vUWp3R2RrbllVWlg0SzFsbkpZVytoVjhQUzMz?=
 =?utf-8?B?K1lpS0N3dFd1bUFlZkk5US9UYXhPS1JFZUxYYUNObGlzcndsWDhYYlh6NE5R?=
 =?utf-8?B?YlBEU0hObGpCSlpCckROcXZ0c3Z3cVBtRVlXVUhKVXRua0JwNlA5ZHM3cDM3?=
 =?utf-8?B?SmdFRTN0VXdjUEwvMGZLblNBTDlhNGJZUGlENDZNclRYNzB1a2QrMktTTi92?=
 =?utf-8?B?MDRVQ3lvT1EwVFozSGJIMTRyWkJHU0IxSEYxeXhaYlFPM3NwSHR3RzU4RHp2?=
 =?utf-8?B?WXR0a1dvd2oyaGVaTFhpOTdqUkNIemRiRFc2VjBkLzRsVWdDMWxrVkFFSkhK?=
 =?utf-8?B?WTArcnVoRVU1NXJNdk5NODdwMlUxTDBKeG85ZDZoRnluTTJudWs5ekxHOVZo?=
 =?utf-8?B?czhGaUc0YnFuWVJFTEZMSm1ON1FEVC9IZU1yTGZnYVNua1hCYjJBQkdDeVpD?=
 =?utf-8?Q?w1EC4LgnNOhzdXiilokE9VFy92Sn1g1JxaZtc?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 10d0b754-66d1-441a-f983-08df4ebcc3ed
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:34:35.9753
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +wOFnIypxvrh9Em5slYIaXiD1wq0hEZ+65KRjCfen7sBuestcsYU2zklgnzkl8RRWj5Ip9r08nogxOCzg8ObHQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB3008

Hi Marek, thanks for informing me via cc.

On Sun, Nov 29, 2026 at 04:40:52PM +0100, Marek Vasut wrote:
> Except for R-Car S4 variant of this controller, all other variants of
> this PCIe controller set PCIEMSR0 APP_SRIS_MODE bit as part of their
> .link_up callback. Simplify this, introduce .sris_mode flag in driver
  ^^^^^^^^
nit: is this a typo for .ltssm_control?

> data and set it for all but R-Car S4 controller, and then set PCIEMSR0
> APP_SRIS_MODE bit based on this flag in rcar_gen4_pcie_common_init()
> already. Removes one read-modify-write round. No functional change.

For R-Car Gen5 PCIe4, is this really no functional change? If not, would it be
better to split the Gen5 change into a separate patch?

> 
> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> ---
> Cc: "Krzysztof Wilczyński" <kwilczynski@kernel.org>
> Cc: Bjorn Helgaas <bhelgaas@google.com>
> Cc: Geert Uytterhoeven <geert+renesas@glider.be>
> Cc: Koichiro Den <den@valinux.co.jp>
> Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>
> Cc: Magnus Damm <magnus.damm@gmail.com>
> Cc: Manivannan Sadhasivam <mani@kernel.org>
> Cc: Rob Herring <robh@kernel.org>
> Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
> Cc: linux-pci@vger.kernel.org
> Cc: linux-renesas-soc@vger.kernel.org
> ---

I'm not sure if everyone involved except me already knows, but is this patch
meant to go on top of the three patches below? (no functional dependency but.)
- https://lore.kernel.org/r/20261028172133.20903-1-marek.vasut+renesas@mailbox.org/
- https://lore.kernel.org/r/20261028172133.20903-2-marek.vasut+renesas@mailbox.org/
- https://lore.kernel.org/r/20261028172208.20948-1-marek.vasut+renesas@mailbox.org/

Best regards,
Koichiro Den

>  drivers/pci/controller/dwc/pcie-rcar-gen4.c | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
> index 2e640110e3910..6fd745099103c 100644
> --- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
> +++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
> @@ -100,6 +100,7 @@ struct rcar_gen4_pcie_drvdata {
>  	int (*speed_control)(struct rcar_gen4_pcie *rcar);
>  	enum dw_pcie_device_mode mode;
>  	bool mrrs_256b_limit;
> +	bool sris_mode;
>  };
>  
>  struct rcar_gen4_pcie {
> @@ -265,6 +266,9 @@ static int rcar_gen4_pcie_common_init(struct rcar_gen4_pcie *rcar)
>  	if (dw->num_lanes < 4)
>  		val |= BIFUR_MOD_SET_ON;
>  
> +	if (rcar->drvdata->sris_mode)
> +		val |= APP_SRIS_MODE;
> +
>  	writel(val, rcar->base + PCIEMSR0);
>  
>  	ret = reset_control_deassert(dw->core_rsts[DW_PCIE_PWR_RST].rstc);
> @@ -1070,10 +1074,6 @@ static int rcar_gen4_pcie_ltssm_control(struct rcar_gen4_pcie *rcar, bool enable
>  	val |= PORT_FORCE_LINK_DDFS;
>  	dw_pcie_writel_dbi(dw, PORT_FORCE_LINK, val);
>  
> -	val = readl(rcar->base + PCIEMSR0);
> -	val |= APP_SRIS_MODE;
> -	writel(val, rcar->base + PCIEMSR0);
> -
>  	/*
>  	 * The R-Car Gen4 datasheet doesn't describe the PHY registers' name.
>  	 * But, the initialization procedure describes these offsets. So,
> @@ -1157,6 +1157,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie = {
>  	.speed_control = rcar_gen4_pcie_speed_control,
>  	.mode = DW_PCIE_RC_TYPE,
>  	.mrrs_256b_limit = true,
> +	.sris_mode = true,
>  };
>  
>  static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie_ep = {
> @@ -1166,6 +1167,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie_ep = {
>  	.speed_control = rcar_gen4_pcie_speed_control,
>  	.mode = DW_PCIE_EP_TYPE,
>  	.mrrs_256b_limit = true,
> +	.sris_mode = true,
>  };
>  
>  static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen5_pcie = {
> @@ -1174,6 +1176,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen5_pcie = {
>  	.ltssm_control = rcar_gen5_pcie_ltssm_control,
>  	.speed_control = rcar_gen5_pcie_speed_control,
>  	.mode = DW_PCIE_RC_TYPE,
> +	.sris_mode = true,
>  };
>  
>  static const struct of_device_id rcar_gen4_pcie_of_match[] = {
> -- 
> 2.53.0
> 
