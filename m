Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223617;
	b=JvmF0kEPvWjPUUZl8so79RfNAJ4AN0H2VvlKRaAonY13OqtnOcI1mybEsqC/d1vHqvUH
	 VmOO74eUYr8BYeUT/ekl8VMGClH/fCkb3MbNpO8E8NLsHBldc0DNsy3juP1qXX3mQXwhu
	 sA01KWw+GyqusW/Yj6S0VOlkLlsYlD+W6k7AgmXK6Xct/7LFCy1POBDKlBGaHFsrscG5O
	 U1Ky5bvNfYKaWCVWhJJP8U+Q1x3fmqc/JTT/1GzmVxYl8d69JXnKQY1+cFoHhpSH+pvGu
	 uIU3t/Y3z2WpsUV/HobFWjyW+uT/fUgIXuZL9kOP76XzPsKAq4DUp03oZOiBqO0tRFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223617;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-exchange-messagesentrepresentingtype:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=kf5TvmKgtySDQlM5AO4bfxUcLETCuZYiBJR7iNUW7DM=;
	b=NBNbug9fJGc2+bwRZKg4Poc/iiXKM9dmM5pzEkfx6dJKUX6iKhCfcb1lJtiPlHHUaQC8
	 PfETuReUEtMPiV3Dg41jaNJrcI3QY9TVjdlau6lzMh5Vq5qD7935Pcyo+y6+EF89QPtvB
	 vs2Gc3YyJiFRc5nmitvLiWeOqbuyw3dmeOluF0MezFwikwq5RZ1ufrCHBHbHdXV+xl9tL
	 VMoxl5phLWHPGQFdFjtSCNDNjIEJ9XxdTnaKnzEdhC0fsMn9m4GZ+qk922daH1QZ6YSb0
	 4Fhnkel9IpPe5LT2TCZ35wZEOuJUHZlQaKh2zKQE1wJQqvP23YyiDKSPZRMW67mCzig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=live.com;
	spf=pass smtp.mailfrom=live.com;
	dkim=pass header.d=live.com header.i=@live.com header.a=rsa-sha256 header.s=selector1 header.b=UrVshOa9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.28
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazolkn19011028.outbound.protection.outlook.com [52.103.33.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A695E606A331;
	Wed,  2 Dec 2026 15:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A695E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=live.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=live.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=live.com header.i=@live.com header.a=rsa-sha256 header.s=selector1 header.b=UrVshOa9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aaRAt6WNXfvN2MJfOfU/ihx2fRNywsryuqMNjXNkUWb1NPoDqbKanjqKC4JXViJtoNcBb8Y39ZLGrHyzenArC96JrTjZk6gkRIivJR1Pw9BYmS+hFvnL8wc1opLDWbrJORdkYTB2ntk5tEsMa7cmyzZ1vzrAqoEox/v8x/BQDp+FGFDv1fD8nPLDJqabH5QBQMp3KB8ILRdR/4FllsxIZ7iNM+7ErUsP/m00ag7noMFbCHVpgyA8mWoR6nW9VECsc+WvVOwIrWAM/feiOSwLerf3TmkNgw089YNE4J9jw3J+zJDbCVbjxgLpAatY9TGuTg42YrXvIBzVoh6Nl+4R2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kf5TvmKgtySDQlM5AO4bfxUcLETCuZYiBJR7iNUW7DM=;
 b=dfhbU6HZbWrW4WSF9+WCSKH/SIyhEkV7YK4hezMYxKMKe0iwWHQgT6riEoFqN4MQt4QktOxYb3UyEZjkMegW8Inj0dLRumgQSZyAwzPnaZrq8HEsgk0h/VDKT6HXKIVWZpP73gr64d64sSyOk0Lse6ii2JMmCzSZGk/mf1URxbSkERJ51PQRZXRE5DRfQFWSHyUPHordykSyISQXTMmR6XULLaKzUDPRi3Kg40FbOmyBV6Gv6VgYjrZ5PYUbn75oiZn3Dn7OovsFCXZsVoBr4OBxQbFV/08uOgyZkkPVgYm1J67JeLqimNHXaMUeiKGuNDTbodBWEj5jVIYOk8QxSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=live.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kf5TvmKgtySDQlM5AO4bfxUcLETCuZYiBJR7iNUW7DM=;
 b=UrVshOa9TFDEuTYaiEFA6yYGEdCXplFsPhkVsBhkU4agbPjBLTto+LmpYEIuGWkZzmA1E7yMrGaRbMUHldhSYUFZvPZ4rE0JGTqxpyMD16wB0UeBJADzcXOAB4vmZm/o6wLm0l5hshqE0iXl4oZjJ86sZD7+znR+iHeV6PSYYfsveHb4d9tEIpQY2M+FKKnLLbZPBmFBBOLmTakOKS7CdUqiO9V+VnHIljlgrVlHkg8lC8filXmZtIkGHCKhjFBOnqk0ToqkVshchmwDlKYgJlxqFOwsHa+cD3bIlMp9RzQtqkPsc7az4uSYk6mfSVBzFQ/a6tJRbMYCL0c4gp1ehA==
Received: from DB9P251MB0572.EURP251.PROD.OUTLOOK.COM (2603:10a6:10:332::12)
 by DU0P251MB0890.EURP251.PROD.OUTLOOK.COM (2603:10a6:10:3ca::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:00:14 +0000
Received: from DB9P251MB0572.EURP251.PROD.OUTLOOK.COM
 ([fe80::8b5a:c476:10be:4283]) by DB9P251MB0572.EURP251.PROD.OUTLOOK.COM
 ([fe80::8b5a:c476:10be:4283%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:00:14 +0000
From: Noemi Calonego <noemicalonego@live.com>
To: Navon John Lukose <navonjohnlukose@gmail.com>
CC: Nika Krasnova <nika@nikableh.moe>, Bjorn Helgaas <helgaas@kernel.org>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>, Mark Pearson
	<mpearson-lenovo@squebb.ca>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: R: [PATCH] x86/PCI: Disable D3cold on Intel BE200 Wi-Fi on Lenovo
 IdeaPad Pro 5 14IAH10
Thread-Topic: [PATCH] x86/PCI: Disable D3cold on Intel BE200 Wi-Fi on Lenovo
 IdeaPad Pro 5 14IAH10
Thread-Index: AQHdgY7hT3fe3kBVSE6QBXn9jgRtebdJQ8eAgAA/U8eAAFRHAIAAARt7
Date: Wed, 2 Dec 2026 15:00:14 +0000
Message-ID:
 <DB9P251MB0572F7DD585DF4DF3D842F53C14C2@DB9P251MB0572.EURP251.PROD.OUTLOOK.COM>
References: <20260722021321.68902-1-nika@nikableh.moe>
 <20261025145044.22228-1-navonjohnlukose@gmail.com>
 <DB9P251MB0572E2870CA997B8016F0E8DC14D2@DB9P251MB0572.EURP251.PROD.OUTLOOK.COM>
 <20261202060745.1395600-1-navonjohnlukose@gmail.com>
  <DB9P251MB0572902832C0C070892362D3C14C2@DB9P251MB0572.EURP251.PROD.OUTLOOK.COM>
 <20261202145602.33664-1-navonjohnlukose@gmail.com>
In-Reply-To: <20261202145602.33664-1-navonjohnlukose@gmail.com>
Accept-Language: it-IT, en-US
Content-Language: it-IT
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DB9P251MB0572:EE_|DU0P251MB0890:EE_
x-ms-office365-filtering-correlation-id: cabf8772-3b73-4237-0ade-08df5084f849
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|15030799006|25031999004|24021099003|8062599012|55001999006|8060799015|31061999003|12121999013|25010399006|51005399006|19110799012|56899033|3412199025|440099028|102099032|40105399003;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?09EEK731777dFr/ZoD6o1uSsjc5i/v1xMXCz21tZp9Hep+CAp+bkpBgW7t?=
 =?iso-8859-1?Q?LPg7NzUmEFBJ0eyxMaAhM0022Gk/2sslgcGVF9ucD1yBwg/ToUt7R5T3Li?=
 =?iso-8859-1?Q?wmHfTgYU8pTGk5/1rFrnSqgGBkwu1Y47id6Fva6J0n1RFsImD118pJHwat?=
 =?iso-8859-1?Q?dn5JcsXIy5Mi25Vv0BB/e3KQHbBvgeRmLPk5RgOX77DP+2erfbH2Zd0lO2?=
 =?iso-8859-1?Q?BJUMRgocv7sQqf2ka/q9svKGNVz96iBY6bN9NR+4YnDLpyIe19dUxKO47c?=
 =?iso-8859-1?Q?EjVJ3mJcJT9NIVNukIWbcPC1Fxd5PKD536GAWIRENPS2MJxlG4B7tVA3x/?=
 =?iso-8859-1?Q?iLAMFWILWeLiyRwxA1TK4i9ucDQgCnkyHQ04AIjfgcR13vk5fYbTLu5s7m?=
 =?iso-8859-1?Q?GGobWt0n37YnGdMsP1ah8e/t861i7K/FObzvDIWHQE3NBabLGGepdV3GJw?=
 =?iso-8859-1?Q?TrQOths43lbrLFnWjV1hjpSGw/CQtXokmgXC49GfwORxnCMdh4baEBK54V?=
 =?iso-8859-1?Q?qfwpfyopPavUhPeGpYjnOG3f8Zcr0Ka+/+kHzE6yH8118x5oOg/sQeXmsW?=
 =?iso-8859-1?Q?Ige/gF/eIFfo9vEgI0dI36GMXm8y1gVqArZ5TAUzr11n82V+uW19BrlDLX?=
 =?iso-8859-1?Q?suiqrKx0q76q05P23tbwXMYMRvqlczLGFxf+csXkyamGIXsN+7tAjrEgWS?=
 =?iso-8859-1?Q?zqM8alSx55kc2I5o9jE3Ka9dgJ78CJFlVsgV3vZlPnTmbn2kGVRtXGIRVp?=
 =?iso-8859-1?Q?Sj1/VS1rpz1rnfpdymwe7EKnf+4JDH+Q2q/IwLQDMejt99qiYj2lWd0x0S?=
 =?iso-8859-1?Q?rvO6uFGhn7BSUhwUcFNyiqRPCw3vFnIA8zKzHjLj9MA/1bRpvTeFoQ/BlH?=
 =?iso-8859-1?Q?mIpVAI3dRBST2YllcdsTmvIn9BKjBEYH15a9evjxHVNcacNfNqSF6qxj4A?=
 =?iso-8859-1?Q?N8R1ShAvSFl/shHEchjejWWu64yxyak8GGJxz+sD3VQjiyFYuop8hnvivN?=
 =?iso-8859-1?Q?wumPgcwB8K9YfD5zE1+gqQDl3g2gF9l5THrLaY7WLddlcDzOspiMkr9k4k?=
 =?iso-8859-1?Q?GSyWsOCDgH3KdtGYH8yt6Md9M7LQvo4iZYMsadLFWTBl?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?7QX6li/LUfWuKsmRIFaaBSsKwFfgQuTkS6iZH+PZXT+v9kB1wcLipfWknL?=
 =?iso-8859-1?Q?U0GQN0Zz2W1gJDINT6f45w6/ffph1XhagEXoQ5v0lpvNXAKcxQ/TXC/xGT?=
 =?iso-8859-1?Q?aR31m3dzYeoMqqrdKfNPkcsrBn/jSGxjR0mU23c1AuOUhv0zLzM7BXp0mJ?=
 =?iso-8859-1?Q?O7zAua3LzDbzfAB9WVvujL5TRlgxHdeLtP/zLxfz0jySA2VDD6LH8y2AxI?=
 =?iso-8859-1?Q?8JsoxMXMaU/R7cGpPAg1FnT8fLt1HKKyxraJtALn3G4jxw/IjEGHiR68mZ?=
 =?iso-8859-1?Q?cWbBZ5497gQd/jhWJDSctoC4/oq3esT7Gx7shc1o9MtwwebqBT6pW/klWd?=
 =?iso-8859-1?Q?GRG/1KrJ3Xi6/lfPXdXYpU6R+1frEwGjPRUKiOd+1X4z5XSLQBJor7aTu9?=
 =?iso-8859-1?Q?YIM39aVj9tB+iuHQt8PAWU5r1d8fcJnoJG8G1YF+dvv/kfkS3mUSBAEeFK?=
 =?iso-8859-1?Q?A/sJCUdOoZ5W+IBmuz8iYmh+jKW+VzaGUQZJp6T3J2aYTGghYr6sTGUTvY?=
 =?iso-8859-1?Q?SCodMGR1EBv6dZ74PVEPqc/k4LxGhWIfEyBUx2xSdV9HW83HBGlARLqV8x?=
 =?iso-8859-1?Q?YpL+IZzWoQKaTwgzMDWBDvrT2GiDVbJzgw7Y1IxHL8kHWGb0YAFLKyvgp6?=
 =?iso-8859-1?Q?L7yrQ5BYtIc93GghnPg8Pk07oO3Szf5c5YEERVME3aZe4AYyQ0rr0SwSVb?=
 =?iso-8859-1?Q?S7u++ue+TiPsdzAVXHmdX+aJohY9hRK0EcwVmG/QodKNCv5LBYLrRYAW19?=
 =?iso-8859-1?Q?vAHeaRGKZkItQGlQMAZ5iqXj2aKApTahyyxeqVjFR2ZG3ExPB+X1Gv6Qco?=
 =?iso-8859-1?Q?3Nly4YiXBbzxhDmw6nSBCzNTgfXzJ8mttiVJwhZ1H1BaUOx/HyVG0y3wGY?=
 =?iso-8859-1?Q?W6j4uv/oU7yX9PPFzrnQxf2qofYt4f2U5PQGCYlzdeXM+CJ5Y8tQVF7mMq?=
 =?iso-8859-1?Q?bVOP2mD7aFbFQiBxywkXc3htB+nV7ysuZJZrVTawosss2Cp6mUrWmFiZTU?=
 =?iso-8859-1?Q?R/82ZV+9drj826yfF/4iXzpHjRdqzrQCqwC9UQZv9G9IVJogckesTUlrD4?=
 =?iso-8859-1?Q?6JyrVSCXJ/14uWsK9qTpgmNxsZcAqu0mY9VA1FVZp4/XkRmzf5nci94KBD?=
 =?iso-8859-1?Q?Dr351kaCZdT3iSjyb1M3vDv0OCSF/M9Vg4jUmLXVYFj0HmXbDZstu6ggWA?=
 =?iso-8859-1?Q?e43I17kfL78atUpNX7OdvlsqQpMRyjSaTP/+gZMM+LiiyT+Xl6fo97/sAH?=
 =?iso-8859-1?Q?nSpk3f81vWjdPrx/Ycn8r2OSvKWK9azVz6XDGYukZwx9WolfLzyn4fEKLQ?=
 =?iso-8859-1?Q?9euIaA1b1cg8PVc/4iepVHCm/7F3uqeZdMzTB48F8lnNwuQ4WTbV9CpBu4?=
 =?iso-8859-1?Q?UZzc/0cT9tGNejmpqvo0MaEmBjegpZmCpOm+gEtzT/TvkeQx8kbsc=3D?=
Content-Type: text/plain; charset="iso-8859-1"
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
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-fe3f5.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB9P251MB0572.EURP251.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: cabf8772-3b73-4237-0ade-08df5084f849
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 15:00:14.0747
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P251MB0890

Hi Navon,=0A=
Thank you for your detailed reply and for pointing me in the right directio=
n.=0A=
I investigated my ACPI tables and found a very similar structure on my Idea=
Pad Pro 5 14IAH10. In particular, the BE200 is handled under RP10, WLRT is =
defined in the DSDT, and SGOV is already available.=0A=
I prepared an experimental SSDT override based on your suggestion, adding t=
he WLRT reset handling to the RP10 power-on and power-off methods. The over=
ride compiled successfully and was loaded through an alternative initramfs.=
=0A=
So far, I have tested three suspend/resume cycles, including one lasting ar=
ound 16 minutes, and the Wi-Fi adapter remained connected after every resum=
e. D3cold is still allowed (d3cold_allowed=3D1).=0A=
I am planning to test this configuration for a few more days before drawing=
 any conclusions.=0A=
Would you be willing to review my SSDT diff to check whether the implementa=
tion is correct and whether you see any potential issues?=0A=
Thanks again for your help!=0A=
Best regards,=0A=
Noemi=0A=
=0A=
=0A=
________________________________________=0A=
Da: Navon John Lukose <navonjohnlukose@gmail.com>=0A=
Inviato: mercoled=EC 2 dicembre 2026 15:56=0A=
A: Noemi Calonego <noemicalonego@live.com>=0A=
Cc: Nika Krasnova <nika@nikableh.moe>; Bjorn Helgaas <helgaas@kernel.org>; =
Emmanuel Grumbach <emmanuel.grumbach@intel.com>; Mark Pearson <mpearson-len=
ovo@squebb.ca>; linux-pci@vger.kernel.org <linux-pci@vger.kernel.org>; linu=
x-kernel@vger.kernel.org <linux-kernel@vger.kernel.org>=0A=
Oggetto: Re: [PATCH] x86/PCI: Disable D3cold on Intel BE200 Wi-Fi on Lenovo=
 IdeaPad Pro 5 14IAH10=0A=
=A0=0A=
On Wed, 2 Dec 2026 10:01:12 +0000, Noemi Calonego wrote:=0A=
> Navon, you mentioned a possible issue with the WLRT reset line on the=0A=
> Yoga Pro 7 14IAH10. Do you think the same issue could be present on my=0A=
> IdeaPad Pro 5 14IAH10?=0A=
=0A=
Probably. It is the same Arrow Lake-H platform with the same BE200,=0A=
the symptoms match, and d3cold_allowed=3D0 fixes it the same way, which=0A=
is what you would see if WLRT stays high while the slot is unpowered.=0A=
Your tables would show whether _OFF has the same gap. With=0A=
=0A=
=A0 sudo apt install acpica-tools=0A=
=A0 sudo acpidump -b=0A=
=0A=
you get one .dat file per table in the current directory. If you send=0A=
me dsdt.dat and the ssdt*.dat files, zipped, off-list, I can check the=0A=
BE200 root port's RTD3 _ON/_OFF and whether WLRT is handled there,=0A=
when I have time. The other tables are not needed; one of them (MSDM)=0A=
holds the Windows product key.=0A=
=0A=
> I would ideally like to understand whether there is a way to fix the=0A=
> underlying ACPI/firmware issue rather than simply preventing the=0A=
> adapter from entering D3cold=0A=
=0A=
If WLRT is the cause, the proper fix belongs in Lenovo's BIOS. Until=0A=
then, an SSDT override like the diff in my previous mail fixes it at=0A=
the ACPI level, and if your tables have the same shape I can adapt it=0A=
to them. As said there, it is risky, so the udev rule is the safer=0A=
choice.=0A=
=0A=
Navon=
