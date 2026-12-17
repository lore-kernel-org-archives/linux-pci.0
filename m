Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797519157;
	b=CWaiLO+Jr4AL7dGU5Kjn5Rv3dUyM9nffY8uzdrnv9Xf02vjT6hhL2mYQriyVF44QuOrE
	 4cZG832PyGg96xF9e5c/wNQ9geszoZi5POgPhFAId8GVHnfPTcC86o2vcvMLtcQuzpH7T
	 t+XJi3Lvx41KXRR1CpYGgedDA6acqHXsDtKMC7zmdhGPcBSXffQhQSbw/Cq7V3MLBToTY
	 oE/oJenAOLeeZRSb2xEKMubL8QlTLshb/iMO9JJDm7aKZWv9IixUsAu96xMlX+yTdg9MJ
	 3FLNpVt+AnkUCQSpX9WFAtfo/k5vm2tGMt2uirWRsNr6bmfhcjPlUnmSM/1CAWVuVeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519157;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=4U1rZzNvRTAxOu/nR1AWA0B6rTfiZH72xDWUYSZRX0c=;
	b=r21tsNwPXAu8MVoEA5ZpZoS74FbDjc4qhhcyt4jnGfiwBJAvMnH2APmhJZK/BtXeUzR5
	 NHmQmz20Lf/9/9FcHWN5y3uuv9lP9MFZIgMixqh8kZoJB4bgO5w/LQ8oe+rZ/MdpIBTwX
	 i6mKQsJeFtE6qNN0IsW0BJyjgXmj/BVV2v5czimSY4cJXUt4n155WhDp4jU/juaPF01c5
	 4Js/jl+oi2k1AJC+giBN/RlhgfEidtVgKabpHn5NXGniXybpHJOnqi0m4qVzPT8LGl7tZ
	 Tb3MuD5ME/d5nV4EQoHbkv4zItdJ/+03LHVqA2OWBG6TAfXBcHvuusUMIpXpzlSDuew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=BQPra48g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.64
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010064.outbound.protection.outlook.com [52.101.69.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9421F606A329;
	Thu, 17 Dec 2026 14:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9421F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=BQPra48g
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bO9r2rkcsbUyKKjkC+SKKKFix3hxPZ62KZGiCHefc3XKe2WXWYDHpLh3k4xXQDLSH6KfszLfHzcqqAwp0XyLeQU7YYBBW2Y+ZjbCahmUgLwa/7Lp98lt/tnFifJxOSMyJkNM3DyYDln0dKzWA9VIrNyHC0l8EfKJxQyV2O83DJ5wfST8NQIxOXEZjkp8SqVpapzy6uvXQFsatM7YKH6HfNNSsw8TLvfgHktwjadtObZEGx5sHE6PBBklHfjjUM64ygv1CWK6ChKnmnqqf0GtrIWg5F6hiN/pRyK9y129b5/x1kNG5+yVcv3HcR4+gp5y8UjswP7TWAuv2ItrLUdsAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4U1rZzNvRTAxOu/nR1AWA0B6rTfiZH72xDWUYSZRX0c=;
 b=jsGa5Jj+z54hcvRVujD+XQTHwp95Q/Q9Ti5jN3NF3pN2uT8zdvkDRsBlMyI3k8JbvORH9aB02gapEApoUl7qnpX7MTxQgSHVJFwjY/bj2jRk+gEHIjmUr3kBF0IEX5EUtxF0o3tZqJwM1ON8bg2fiCXKZqJg/hlkmRLtKt9S6oM4ZJuJzpDRfKeQbsoAqmfXBpmuovp1Lh+d5i/LPoaZQUrZqhrmIJF+Apt0cDK0u8OQNXNfwKhRffyqcJQVxNQa36eH9DTvHqOc7tdU6+6y1JRaKt3JxoVSyhLCO8IUYJQDw8oi6TN13ZDyp9p5aq7bfJSMwevfHf4Ovg4XfXbfVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4U1rZzNvRTAxOu/nR1AWA0B6rTfiZH72xDWUYSZRX0c=;
 b=BQPra48gb7RNO4NZ0FcPhP96enkeaM30tw9bRHyg9+/okTg9+8ntgg4RDOCzeby0wGH+BT4xUjiQdVQCPe+ajt42rWM9gwUHb60VhTgKqPKyqf3csSB1J8BBZJKYdzYOeH9dJg1X0C+Uy91+JolekFD/Hd3AGDdAdzgFvLgnszfNXxs1hx9os80NAQEP5QFg1SDq0OwpXl3WfVV5z+8jSC/XnDO4o2zXBIRnnnsHTWQ4skgqj/OskCkr5LYy147iE4p7mDbf5g2/+xk/YZofUhMHnQA3yFeSYs3mF2qeZP+99413Zk2Hb+d2BpCBcqF32Q2PJEG6jBSrjthMG8WwoQ==
Received: from GV2PR04MB11740.eurprd04.prod.outlook.com
 (2603:10a6:150:2cd::13) by GV2PR04MB12102.eurprd04.prod.outlook.com with HTTP
 via P2P; Thu, 17 Dec 2026 14:52:31 +0000
Received: from GV2PR04MB11740.eurprd04.prod.outlook.com
 ([fe80::ca5f:7e1c:a67a:a490]) by GV2PR04MB11740.eurprd04.prod.outlook.com
 ([fe80::ca5f:7e1c:a67a:a490%6]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 14:52:31 +0000
From: Claudiu Manoil <claudiu.manoil@nxp.com>
To: "netdev-bot+sinfo@kernel.org" <netdev-bot+sinfo@kernel.org>
CC: "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "bhelgaas@google.com"
	<bhelgaas@google.com>, Vladimir Oltean <vladimir.oltean@nxp.com>, Wei Fang
	<wei.fang@nxp.com>, Clark Wang <xiaoning.wang@nxp.com>, "imx@lists.linux.dev"
	<imx@lists.linux.dev>, dl-S32 <S32@nxp.com>
Subject: RE: [PATCH net-next v2 0/2] Fix ENETC v4 VF reset for erratum
 ERR053454
Thread-Topic: [PATCH net-next v2 0/2] Fix ENETC v4 VF reset for erratum
 ERR053454
Thread-Index: AQHdjioyNP8K3TPRIkK0zd3aoaiHObdhOaSAgAAToFA=
Date: Thu, 17 Dec 2026 14:52:31 +0000
Message-ID:
 <GV2PR04MB11740B4395BBDE83F18511653965D2@GV2PR04MB11740.eurprd04.prod.outlook.com>
References: <20261217132558.2526772-1-claudiu.manoil@nxp.com>
 <179751431798.3303.13841250211591063902@kernel.org>
In-Reply-To: <179751431798.3303.13841250211591063902@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: GV2PR04MB11740:EE_|GV2PR04MB12102:EE_
x-ms-publictraffictype: Email
client-request-id: afe672d9-7f99-48b7-9c05-a88f7b0f5e94
request-id: 2bd41af8-6ecd-45ce-a58e-08df5c4d609f
x-ms-office365-filtering-correlation-id: 2bd41af8-6ecd-45ce-a58e-08df5c4d609f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|19092799006|23010399003|366016|56012099006|4143699003|11063799006|261009223027099003|6133799003|38070700021|22082099003|18002099003|261022075727099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 C/w2QlDy3LSIp6e4oWv0ZjWjzMWBLK3g5Fm63ufLUjw67km38ytk/TrY3wcdjZlABXgErHL+g1BqOC3mWo6Rs9gJgINZvLceTtcN7tXy9aGg7ZXrjOW1Lx4KshK6Pr71LtJTT3HUI6WjQaEjJslc3LGfpyBIraPo5Bga3QHnHbfAAPUccIYXPxaGyfFfLT0eP2Iaoi3amaC7NVrQN3C8kBLsVhyWLJwfKsOC4kIoGzONuXMcKzhycExbqDsnYNLWdWzZ2g0XDGxbClI9TsmzV3LBFzseCsLvPXR+VUtRLKW/i+eYLFrsoCTx+wy7iTJx3dcpmf72/Sljoeez6rMIqOG06KEIJmPos4/evcUirG/JbOOfaaaMi5Bb6raSIWdKfCu0KQHReXg9flUELijFtyD3ctm9lLG/xH6Mb6xxttG1lJwH/vEarR9UZ4trOJfRUItmJIf74DdcIfIiXlhDBVOX0qn2WZ8yQSMQRuI4MKrcNwgrNh0zm9ok1CqDEx7Rx51aCCBQxR1OcUqYInm5IAoRrI4xyWswUUH1IyoU48C5w0RvJma2L2RimaZWiBUqgsMIeAQssqQTkyUjb0sU5Nk5ij4qZPU8f/FUHNP1HP8IoJX2mIuQ36cccmI3yRH++X9e92o4YS8YprLQje074ALTV+x8O94SbPF7vWtoijACgl6oNOo3qD4ZDNiLG93B8L1xRE6o/o5abMaqeP5CbWYjlaZ9iL8/RtoWSJuu0l8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(19092799006)(23010399003)(366016)(56012099006)(4143699003)(11063799006)(261009223027099003)(6133799003)(38070700021)(22082099003)(18002099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?nhGMztBov+AGR6809jlDlGN8MwzXHooCix+vT3HhtgP5/XP7BGdlE9gtJGpc?=
 =?us-ascii?Q?M24wOwrPFbs54IbMCiJUgYlMNld3NC0PObCmwlJgeBh+6urrMxxr5O7+UK6n?=
 =?us-ascii?Q?1HzahNg4xY9JpyIMDNzErqZnnmv7NB3BSv0n/yYnyNMAZn1mW9uMYuXv9+nR?=
 =?us-ascii?Q?fE0D/VWsd7QV4a+LHwzT3LScwuzwhe1zuo0msxh67Wbe5xyDlt5FObyOnFxj?=
 =?us-ascii?Q?G1IcXq+5EhyySrS9Bt+wiFuhFo0BJ/ZgLEqmyGZrNOEThrJQ1r1c4bMZBauE?=
 =?us-ascii?Q?HMqgRI82g/7ROon80k3fA6Nupl/qxVG+93PIUB+HtOu26e/Al+P0ePH9bIbT?=
 =?us-ascii?Q?Kib99FC6MlJT44obdRW43Bt51gN6tDBPKxc9Xg7xJRiblzZ6p2PPM5TMgbSI?=
 =?us-ascii?Q?2fltxcEjchx7l58AnyA62ogYUyWbNwYMWTHXePrZU3GdJZ/txrImR51YUM1/?=
 =?us-ascii?Q?Vzlb43JoHY/fpVI5DUmag0nJh+9TogfIT6bCoFrJBTGu4Wa2WYOJjdLHKkRY?=
 =?us-ascii?Q?LozrTcYUUMzUJLevBpVSnJq56NRXS7qQ7ZD/YyX6MbN526ZwkCwOekMROfz4?=
 =?us-ascii?Q?6lekcedEr8BlJG4128h78EQLDaMeDZEKuRi+FGSQnBCwVlBlmpYYtZjaCFzx?=
 =?us-ascii?Q?NRGnE4MsKKnpzBjGSHBSEm2/9pQe7X1QJLYbk/+WOp5r5Nf8tB+4Y7tQaMe+?=
 =?us-ascii?Q?Wm77RnP8LJKhZU5TWmOT9Use116cFKH/Q3uO9JFljktWyb4UFPqDFYM2e9ks?=
 =?us-ascii?Q?5ow1lFTEaQ/YjZziXqQi5jgg6lc4mdby7SF3kQc+HtJNLUcn/u9wI6PIckNu?=
 =?us-ascii?Q?nmQKRSbmCVJg0t5TtwpEvrQoGWcnlwhPKfMq6F7aiczIWNWKrmhqZEOUO8N4?=
 =?us-ascii?Q?TvloO1Z7c0+pKSqFBLb1DqSQQ3kJhi3VnRydQvERgxEV3GNLv78yvHPvbEOL?=
 =?us-ascii?Q?psvOzq4Nl+TNMbx0TNha4MGETtn10Y5c/xrcYZS1iJsCT971ETf4MjBXhpvQ?=
 =?us-ascii?Q?K88mpzD/419b5t3z7vdTh2xZsSEQgzF1YQpnUQS3BLUrer9tjopvjm4gKVWf?=
 =?us-ascii?Q?/JEX4KoZgN04bgBNsNUr7lqMRm1IvaWskQSA7wZF/MRnXQxOUidISCWBeq3x?=
 =?us-ascii?Q?66oWXqxRb+1e/FijyPcJF2yqhF+Ql0kK3w8pLWyHtV1iRe0hY5AGCwjWLvpr?=
 =?us-ascii?Q?r7U1DCsH2hYBvV8FH059aq1nyoeCyE0Pg6UkAQXUyCrpqZzMGWkb+EPt0BL/?=
 =?us-ascii?Q?yJ7iwO6qO0M4cn1oe7G+Ov83N1UZtMCl0A7X6ooU7ylOm1IZT3wMbzBkYnWn?=
 =?us-ascii?Q?2dYwts4HEGtyyb2OXwnwN7WF6mQQLDRA/Cl4OkiidUSAZmVc2Zjzrnlnkb7x?=
 =?us-ascii?Q?HMetn2g2p7Ha1BGr37T+h73vs2dAMwUoom6a9d31yE+hSV64tbDwsDEHd3Qk?=
 =?us-ascii?Q?4BN3esCO99Cmn/9FZttdg9zX8uTcj6zXnLtqYvaHtEV72Mjh8jTIyl6L4Rww?=
 =?us-ascii?Q?IukGhEiQSVfnrFUEvGhy1mkJRuFPceGfsLR7ip48f6HicR9ZYBm2qKjteLFr?=
 =?us-ascii?Q?HyrLL91UuglUMmxvCYMgkhbR7fWBDDdfelL+R4navVjntmUTqManISaObLrq?=
 =?us-ascii?Q?2JVkQTLuUznTilf4XRcaOKjawBXf3RcxrbTSzX/ga2AL3CCptFxJWAbjHliU?=
 =?us-ascii?Q?zKS+mzR9VeNjd4Zwl2tZqC1MWWVrve7fZWvJI+W5m4aXwA9A3Pm6o2uuXox1?=
 =?us-ascii?Q?UgoBiy3AjA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB11740.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2bd41af8-6ecd-45ce-a58e-08df5c4d609f
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 14:52:31.2817
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: pP2f49SEwe3IcvXqWhd72x+wP74gdUNYaHWgzVqbNO+7R5N1p90JNGzkGgiJBAjyn2s4sV2MDrx7+oXBf22vWg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB12102

From: netdev-bot+sinfo@kernel.org <netdev-bot+sinfo@kernel.org>
Sent: Thursday, December 17, 2026 3:32 PM
> To: Claudiu Manoil <claudiu.manoil@nxp.com>
[...]
> Subject: Re: [PATCH net-next v2 0/2] Fix ENETC v4 VF reset for erratum
> ERR053454
>=20
> [Some people who received this message don't often get email from netdev-
> bot+sinfo@kernel.org. Learn why this is important at
> https://aka.ms/LearnAboutSenderIdentification ]
>=20
> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>=20
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Wrong, as explained in the cover letter, this is a h/w erratum workaround
for a real issue that affects a chip for which the support was introduced
recently, in the current net-next development cycle. No stack trace,
just that the VF interfaces don't have working traffic without this w/a
 (i.e. 'not functional').
