Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205676;
	b=Cmy3zZaQqRo3RR7N4xXb5a2jB2qTcnA/t3ZtUhDVROrKEpwqjphyJpt/RxI5kmdxSoB7
	 SIV21RT64FEi/OuwTszWlZxMmeda/ntQUq+49uUBf46Xv6wcR+DB6XIoHQolkTS+hUf2o
	 bE1SfnfkWB9EfGSdt6scc0dUVSYAzwI7s8KYNMAAm3xX7SRD9arG7R1n/nhiVK8jtGzL0
	 W7BojztfM9jncvC4p6/2a/X7R0hqMd7zLTiQt0HZyEp+X8fp181Ql6SSmyQTJ4Ce2Y8Jn
	 9DsUGvO+Ow0qJF+PzCTReWjNePIBglbyIzh/rEQ+BwGZH+qdy2C5qKR8olNPg7yDFQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205676;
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
	bh=0bCgcyblaVY96SjHwM5wU+xh7NX3A8TLc1GhgtVesOA=;
	b=0HBLuSMtJprnTd9GbmDoqd+u+87JpN1l/ggLZCZOnwYW53iLn/OW5FZAxLdWASvuhAmI
	 sL1EFAcEveLEdUeWP9xxgNbXf3/6Hk7ICPesL83HRaB2vhizI+dILaHMz2wbgU1J4LkdT
	 GgggfA4MydUhaaJDvYa2mwBp+kiX0911TWkzXIF4FHUtdiunrOSqVgH9FbfVUm+dd0xhi
	 JBCk6H6316NLXwUQGOx+IQ3BxQtvi6MMw1q+RegljBivlb7GMA3jqfpxppdckWLJDqTIQ
	 vzkr/bZEOLPsiuytUQuF6CfSzaQ5Jx52txicOerV9m385pqRgFM+hRS8YfwwVwnymfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=live.com;
	spf=pass smtp.mailfrom=live.com;
	dkim=pass header.d=live.com header.i=@live.com header.a=rsa-sha256 header.s=selector1 header.b=KJ6BuE+5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.43
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazolkn19012043.outbound.protection.outlook.com [52.103.32.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDEE606A323;
	Wed,  2 Dec 2026 10:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCDEE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=live.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=live.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=live.com header.i=@live.com header.a=rsa-sha256 header.s=selector1 header.b=KJ6BuE+5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XpuVmMrs0vLiGhFNjTvdckT3/MdhYkWnNBO5YVFbOkCLFm4ne3bTD0uCXR3QO3+Qo5p294Chu+P+8qx9PXPvdwfh2ogeDU3DLWaNlQzvOfJDt0vVu4tTk4rHVK0bWu97Yt/JjIXpl16ARmjqvirfK8TsfAqgRCws0ArQy2kGT8Z1TirYANPUrc+Y8l9AcxjDVXdLONEWHfUKiEp+Y6AxC78tMiVbTXTq5Zt8eQVcBFX29Dm1R2pdfgm/afhHbXd+OYlJWCbOwjg/VeU399+j2Bh3GH1sRlm8O4Wcc6+updrg/JikaYqpbVwdkBKcK5FPAW4fqbLvcIDAAbil2H5U1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0bCgcyblaVY96SjHwM5wU+xh7NX3A8TLc1GhgtVesOA=;
 b=o7IR2B7x9Q9oRm1KpbwNxIpo1jtoFilv0HNz7CHiYlTzs7XSRyrTvC/dCUxJZwXu8cIc0blAm2ub82lWdQdqJnLijNh52vWLs6aSj+dj4tWID8Qs9UB/aLJbKyMxOuNsYepJWXVVzwcAwPE10TqLRTsuL6MqhPiFVXXgW1m3/3Em1wD/PyGCQbz2BFFAKVKBTT6rwL69gXaOGA2/WEv1yF4xrzjWCcXNIemw+obzlR5H9E+ez+eLY5fC/CWftmAneX6rxYHmjHJB734jnRklLbEcpn5by9KazDNKlabhdqwEP80+DEy/SQiwFWmnP4LsAsZ5/ncZr4NQvpQv+lWi1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=live.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0bCgcyblaVY96SjHwM5wU+xh7NX3A8TLc1GhgtVesOA=;
 b=KJ6BuE+5AOc9dZiUanYA/04mhm6/hazNa36KIJQJCMPLFNsrJcmgvpk6yqzNced1CIGnKZEA6XJUQRLRijCA8RssY9NrP0P1edoIt+TX6HazeqArvY5sJMDfWQY6V3iV8bn6e3BHsJ08K9sHMT8Ff6Boc+LxkenE4FRZF8DHVkgQxbArgDRStJNbM6m/HNzzp4grHH5q4yZbHJP6n5zZ8/qkZ/ct50rqlPioZLElooRhaTX2A48pS1FlwB/lG88B1SeLIbDX1Us80QNm3KKOMIojHxpX27xkVeNrIfxBSzImcniTUBIbaZKpCBrXaeCtE8WXIQVWcIzllqK3zWsSbQ==
Received: from DB9P251MB0572.EURP251.PROD.OUTLOOK.COM (2603:10a6:10:332::12)
 by DB9P251MB0498.EURP251.PROD.OUTLOOK.COM (2603:10a6:10:33c::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 10:01:13 +0000
Received: from DB9P251MB0572.EURP251.PROD.OUTLOOK.COM
 ([fe80::8b5a:c476:10be:4283]) by DB9P251MB0572.EURP251.PROD.OUTLOOK.COM
 ([fe80::8b5a:c476:10be:4283%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 10:01:12 +0000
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
Thread-Index: AQHdgY7hT3fe3kBVSE6QBXn9jgRtebdJQ8eAgAA/U8c=
Date: Wed, 2 Dec 2026 10:01:12 +0000
Message-ID:
 <DB9P251MB0572902832C0C070892362D3C14C2@DB9P251MB0572.EURP251.PROD.OUTLOOK.COM>
References: <20260722021321.68902-1-nika@nikableh.moe>
 <20261025145044.22228-1-navonjohnlukose@gmail.com>
 <DB9P251MB0572E2870CA997B8016F0E8DC14D2@DB9P251MB0572.EURP251.PROD.OUTLOOK.COM>
 <20261202060745.1395600-1-navonjohnlukose@gmail.com>
In-Reply-To: <20261202060745.1395600-1-navonjohnlukose@gmail.com>
Accept-Language: it-IT, en-US
Content-Language: it-IT
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DB9P251MB0572:EE_|DB9P251MB0498:EE_
x-ms-office365-filtering-correlation-id: 63b7d1a6-1738-4e03-5cd9-08df505b327a
x-microsoft-antispam:
 BCL:0;ARA:14566002|25031999004|15030799006|15080799012|12121999013|24021099003|19110799012|31061999003|8062599012|8060799015|55001999006|25010399006|51005399006|56899033|3412199025|4302099013|102099032|440099028|1602099012|40105399003|10035399007;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?jMd0PoaEFgYWtmANI9kldCYOaD02lrUxe0600tWt1HvRXPAuaSkdBjQlv4?=
 =?iso-8859-1?Q?pWYwPZVBxSYQm657pm6qFbTaRC55dUzi76wcjUfoP5MMsnY6uOCIB/eV0p?=
 =?iso-8859-1?Q?Q1kxTeaFSkJvTdfL8tTDfjTnkd0ejjMwlvIrxkddJKunHwkLDSRstlwO+M?=
 =?iso-8859-1?Q?Tnsd0qG0lgrZEfV0xsKNlKFnUr10/FSPd/JBQmNR5RrBQk5JHjx62keesL?=
 =?iso-8859-1?Q?fCN/50lU2sMWwXUuaBE5zpk5J6YzBPvNCdrG/ovwMyehmap5OlUH8WnY/I?=
 =?iso-8859-1?Q?UZ96aF3Rdy6D+IcHdPTkZpTxcfasavZTRkRjaQt5+DtkpSKer2pzSNI/5m?=
 =?iso-8859-1?Q?JmErcXVPiI9/8crM/J8jpYFZIDU8D17DEL193vW4t5K97PylOdaNKeRqU1?=
 =?iso-8859-1?Q?ECoaroDGcL/Lu13oYmmnycEhAm3Q0htT8j0NUCUKxpzvbISIvPknqNksqz?=
 =?iso-8859-1?Q?RrnpFneIMbZfbTZBFBWGM5po8TQAdv4UKC6VP+Du1hDHuYEQTrZwPec4MO?=
 =?iso-8859-1?Q?sjbWfFGj/Xl5sEeRbG7Cb/+vywOqccZOBRtjCqwQzk5XbnYub2Snboj/+y?=
 =?iso-8859-1?Q?g2QP1nJd8bz+t2nHk4XRKr4M++T1dcPueSoHRG/yFOkOby5cJtwV/7+3AH?=
 =?iso-8859-1?Q?nOQXMoEagT10bu2xNxMWn1ZXXT32/znEPH9baiDBLRFECR/ZvQ49rXpoDH?=
 =?iso-8859-1?Q?m0elxmN8Frq6aAW76KHH8MhGrr6wM3ym0XWsl+ugohxRuF/wJjFpLWK7yA?=
 =?iso-8859-1?Q?Ms7NglYtqWJRwalAOc1ZY4hGscjgTWWYoCTMBjc8UarU++YEfsA1nSAO/M?=
 =?iso-8859-1?Q?lIAOADF75GCwSxrHx8Rv2D0KPg/xcJkk0neIrOgW0aVozvyKH/LmLwhOpR?=
 =?iso-8859-1?Q?h+h1yGUBFf0dJ7TX9QPsAFwQBN8NiEspR/nb12Dvzd5BT1xPw1LlZNp6w3?=
 =?iso-8859-1?Q?9nxXkDa7A0oaNNUEFqAQny/xUZDQ40qm9CYjpFNpHwN+YXEkwLTwGPWZwF?=
 =?iso-8859-1?Q?DKsc4X/Tu0k2ul7rQHvDtcWDV+iR/nYB90FkhY3uz7vslfOdRScYampdNY?=
 =?iso-8859-1?Q?zcOSmDFLoRQz1inc4nBYes3352DR33+8Q1Ajvu4pEiY+XOKrQKe+3kq6oB?=
 =?iso-8859-1?Q?71GFuJ097bEBGF3HNx+Xm9QRbSo5c=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?8J8KMClUkUCTFR3aY1g4IvPHEQMu5140LAh9Gw5T7FYEqyIq4B1m/AHVqh?=
 =?iso-8859-1?Q?zLe05wGgPUy90LW35ei08xFXieS4gn4Zmhabgr39ACyrleCPGAAsHTKaX9?=
 =?iso-8859-1?Q?5pU1w7IBAQ3twauOYawlHFR8DxRqicZuqu3CIEKWVAX9OR3o+6+2qUcYwN?=
 =?iso-8859-1?Q?qvzfMugTRaIdivuDRtlfKcOq7kO3YG/k2jrwMJRKidH4OkmJCO9N+IdZ1G?=
 =?iso-8859-1?Q?UUsVg/8kMNZUGNr7bkuyBqoq0rt7gtxohJi2fYkZCwvq1f0aPJNwOdhOns?=
 =?iso-8859-1?Q?6sQ+FyE9EAQi/PTkMQjOZN9JvXkMwDd3bcBsDcsuWrehImAWKfTx7JdiF/?=
 =?iso-8859-1?Q?2WmL63QDcUZRPHpZdxBnXvWlhTKoMQtVPsc4s6iZUSRAdkKkg2TNdjVmfD?=
 =?iso-8859-1?Q?dmxXfyXn5cQg3Rx6LPpJEw+5ywEQze96CpZoP9LSxt6/S44udyeczDj+0H?=
 =?iso-8859-1?Q?UuNrKGhvNGZtaT462eOt88ob1FsV09Zs30pflgrkcqxfd1RULfrRCWyVna?=
 =?iso-8859-1?Q?lzG3Jvxm0pGLdIfBIravu+IdzkCizB6Y8EAK2xgiR88sb5dTDboRqQjTMj?=
 =?iso-8859-1?Q?UlKR+nw9YQugXv2NPBRgOKeqbu72rRNNzYdjc77RKIfuEw0N5RQ32xguAu?=
 =?iso-8859-1?Q?rWgxCATtl+ZotbO9lID+jnhPa9YOh0vWDoFY3pIfjd7ZuTO4WH05TbD6XJ?=
 =?iso-8859-1?Q?dg3GS/G6ZNAH1xSYCXHdD5Bz7K0TD2EzcVwedCFoAQLKYdNCLIKGu0nh3v?=
 =?iso-8859-1?Q?Jc9slfj1aLTd0PMuS/7egDl6ngJ6IpPQNgsFzlJA8Poc+hqck3SglCHe4u?=
 =?iso-8859-1?Q?G0rHsnDGyNOklioJHllNS91ZODYHuW1rAOCT52MPlVCmd0OJ19Wkw1vEpj?=
 =?iso-8859-1?Q?oCM+qfPH0gtp74cUpZkIJDa7rWWqPrYihZX53+PgeJ7RRq1Wtlp20qOopu?=
 =?iso-8859-1?Q?0W2/MQaC8G2rKq3/jJH7XvedcX4QKU6ZjQyfGrK4I2Fm3BxtRyVjFZs17w?=
 =?iso-8859-1?Q?ElgAyqeYwXs3IvxNO8rD6FimlIxDRN5/3lyKoRrPMPfbwh1Ug/2g2qIjn2?=
 =?iso-8859-1?Q?YXlHXqgbT3IzZZpvGYwk77Qp+PMGiqM3NpOAhgl9zszbbCR/DcEDeJ8egR?=
 =?iso-8859-1?Q?j3g0tbNr9ZSlmggjz/WWHhroH4bTCyRKRwLMekQudeOXD8/lIeOXXdUwdY?=
 =?iso-8859-1?Q?94ygSmqRZFrEnI7fOOLvgwjWJenNTP9pPbhb6CRTLcsr8CaJuAxEXXMSYi?=
 =?iso-8859-1?Q?6OQQ78ZXUCrnfdNFTeiiybwhZepaT9+0qg9ppSm/iErFrt3sX8BSTSzGl3?=
 =?iso-8859-1?Q?F/LIinpZ44AamQt4WF3OYVbNn4xbAYWjUjjYQEYQZ42EQQedAgd/SnQ0NH?=
 =?iso-8859-1?Q?mBBa+vXrMbGmol3lzy+/sc5gYKI5N6CXgeCvLZ5mWHTVPCByY+MdI=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 63b7d1a6-1738-4e03-5cd9-08df505b327a
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 10:01:12.8993
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9P251MB0498

Hi everyone,=0A=
Thank you for the explanations and for taking the time to look into this is=
sue.=0A=
I would like to share a bit more about my case and the tests I have carried=
 out so far.=0A=
I have a Lenovo IdeaPad Pro 5 14IAH10 (83JK) equipped with an Intel BE200 W=
i-Fi adapter (8086:272b), running Ubuntu 26.04.1 LTS.=0A=
Since installing Ubuntu, I have been experiencing a problem with the Wi-Fi =
adapter after suspending and resuming the laptop. The Wi-Fi works normally =
after a fresh boot, but whenever I suspend the system and wake it up again,=
 the adapter fails to recover. The available networks disappear and I canno=
t reconnect to Wi-Fi. A reboot is currently the only way to restore normal =
functionality. Interestingly, I do not experience this problem on Windows 1=
1 installed on the same laptop: Wi-Fi works normally after suspend/resume.=
=0A=
I initially investigated whether this could be related to the Intel driver =
or firmware. Following Intel's suggestions, I updated the BIOS from QLCN35W=
W to QLCN36WW, tested a newer mainline kernel (7.3.5), and updated the BE20=
0 firmware to iwlwifi-gl-c0-fm-c0-c107, including the corresponding PNVM fi=
rmware. Unfortunately, none of these changes resolved the issue. I am curre=
ntly running Ubuntu kernel 7.0.0-43-generic, and the available suspend mode=
 on my system is only s2idle.=0A=
During the investigation, I also tested setting d3cold_allowed to 0 for the=
 Wi-Fi PCI device. This made a difference: after suspending and resuming th=
e laptop, the Wi-Fi adapter recovered successfully.=0A=
This is why your discussion caught my attention. It seems that my laptop mi=
ght be affected by the same D3cold-related issue.=0A=
I understand that Nika's PCI quirk would apply this workaround automaticall=
y to matching devices. However, I would ideally like to understand whether =
there is a way to fix the underlying ACPI/firmware issue rather than simply=
 preventing the adapter from entering D3cold, especially considering the po=
tential impact on power consumption.=0A=
Navon, you mentioned a possible issue with the WLRT reset line on the Yoga =
Pro 7 14IAH10. Do you think the same issue could be present on my IdeaPad P=
ro 5 14IAH10?=0A=
I would be happy to collect ACPI tables, provide additional logs, or test a=
 patch specifically for my laptop if that could help investigate the issue.=
=0A=
Thank you again for your help and for sharing your work.=0A=
Best regards,=0A=
Noemi=0A=
=0A=
=0A=
________________________________________=0A=
Da: Navon John Lukose <navonjohnlukose@gmail.com>=0A=
Inviato: mercoled=EC 2 dicembre 2026 07:07=0A=
A: Noemi Calonego <noemicalonego@live.com>=0A=
Cc: Nika Krasnova <nika@nikableh.moe>; Bjorn Helgaas <helgaas@kernel.org>; =
Emmanuel Grumbach <emmanuel.grumbach@intel.com>; Mark Pearson <mpearson-len=
ovo@squebb.ca>; linux-pci@vger.kernel.org <linux-pci@vger.kernel.org>; linu=
x-kernel@vger.kernel.org <linux-kernel@vger.kernel.org>=0A=
Oggetto: Re: [PATCH] x86/PCI: Disable D3cold on Intel BE200 Wi-Fi on Lenovo=
 IdeaPad Pro 5 14IAH10=0A=
=A0=0A=
On Tue, 01 Dec 2026 12:24:15 +0000, Noemi Calonego wrote:=0A=
> I am experiencing the same issue on a Lenovo IdeaPad Pro 5 14IAH10=0A=
> (83JK), equipped with an Intel BE200 (8086:272b), running Ubuntu=0A=
> 26.04.1 LTS.=0A=
[...]=0A=
>=A0=A0 * BIOS updated to QLCN36WW.=0A=
>=A0=A0 * Ubuntu kernel 7.0.0-43-generic.=0A=
>=A0=A0 * Mainline kernel 7.3.5 also tested.=0A=
>=A0=A0 * Intel BE200 firmware updated to iwlwifi-gl-c0-fm-c0-c107, includi=
ng=0A=
>=A0=A0=A0=A0 the corresponding PNVM firmware.=0A=
>=A0=A0 * Suspend mode: s2idle.=0A=
>=0A=
> Unfortunately, the Wi-Fi adapter still fails to recover after=0A=
> suspend/resume with these updates.=0A=
=0A=
Thanks. That makes a second unit failing, on QLCN36WW, which is newer=0A=
than the QLCN35WW in Nika's notes.=0A=
=0A=
> I can confirm that setting d3cold_allowed to 0 for the Wi-Fi PCI device=
=0A=
> allows the adapter to recover successfully after resume.=0A=
> However, I would prefer not to keep D3cold disabled permanently because=
=0A=
> of the potential impact on power consumption and battery life.=0A=
=0A=
On the Yoga Pro 7 14IAH10, D3cold saves nothing measurable in s2idle.=0A=
Across 90 s cycles alternating d3cold_allowed, hardware sleep was about=0A=
88 s of each 90 s suspend either way. Keeping it off is fine.=0A=
=0A=
> I would be happy to test the proposed PCI quirk on my machine. Could you=
=0A=
> point me to the appropriate patch or kernel branch and provide=0A=
> instructions for testing it?=0A=
=0A=
Nika's patch is here:=0A=
=0A=
=A0 https://lore.kernel.org/all/20260722021321.68902-1-nika@nikableh.moe/=
=0A=
=0A=
It calls pci_d3cold_disable() on the BE200 when the DMI strings match,=0A=
which has the exact same effect as your sysfs write. So what a test adds=0A=
is the match on your unit; this should print "IdeaPad Pro 5 14IAH10":=0A=
=0A=
=A0 cat /sys/class/dmi/id/product_version=0A=
=0A=
To run the patch itself (again, it does exactly what your sysfs write=0A=
does), apply it to a mainline tree, build and boot that kernel without=0A=
your workaround, and suspend a few times:=0A=
=0A=
=A0 wget -qO- https://lore.kernel.org/all/20260722021321.68902-1-nika@nikab=
leh.moe/raw | git am=0A=
=0A=
Until something lands, a udev rule makes your workaround persistent:=0A=
=0A=
=A0 # /etc/udev/rules.d/80-be200-d3cold.rules=0A=
=A0 ACTION=3D=3D"add", SUBSYSTEM=3D=3D"pci", ATTR{vendor}=3D=3D"0x8086", AT=
TR{device}=3D=3D"0x272b", ATTR{d3cold_allowed}=3D"0"=0A=
=0A=
Your mail seemingly did not reach linux-pci or LKML because vger drops=0A=
messages with an HTML part, so only the people on Cc saw it. If you send=0A=
test results, plain text should get them onto the list.=0A=
=0A=
If you really want D3cold anyway, the cause is in the firmware. The root=0A=
port's RTD3 _OFF (the RTD3 code the firmware inherits from Intel's=0A=
reference) removes the slot rail but leaves the card's WLAN reset line=0A=
(WLRT) high, so the card is back-powered through it and does not come up=0A=
when power returns. The real fix belongs in the BIOS; from the kernel=0A=
side all we can do is keep the card out of D3cold, as Nika's patch does.=0A=
Holding WLRT low while the slot is unpowered fixes it on the Yoga. This=0A=
is the SSDT change I run, against the Yoga Pro 7 14IAH10's SSDT23 on=0A=
QGCN36WW, provided as-is:=0A=
=0A=
=A0 --- a/ssdt23.dsl=0A=
=A0 +++ b/ssdt23.dsl=0A=
=A0 @@ -25,4 +25,5 @@=0A=
=A0=A0=A0=A0=A0=A0 External (_SB_.CSD3, MethodObj)=A0=A0=A0 // 1 Arguments=
=0A=
=A0=A0=A0=A0=A0=A0 External (_SB_.GGOV, MethodObj)=A0=A0=A0 // 1 Arguments=
=0A=
=A0 +=A0=A0=A0 External (WLRT, FieldUnitObj)=0A=
=A0=A0=A0=A0=A0=A0 External (_SB_.ISME, MethodObj)=A0=A0=A0 // 1 Arguments=
=0A=
=A0=A0=A0=A0=A0=A0 External (_SB_.OSCO, UnknownObj)=0A=
=A0 @@ -2673,4 +2674,5 @@=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 ADBG (Concatenate ("=
Rtd3Pcie Generic _ON PDOD time : ", ToHexString (PDOD)))=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 ADBG (Concatenate ("=
Rtd3Pcie Generic _ON Current time : ", ToHexString (Timer)))=0A=
=A0 +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 \_SB.SGOV (\WLRT, One)=
=A0 // release BE200 product reset before power-on=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 \PIN.ON (PWRG)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 Sleep (PEP0)=0A=
=A0 @@ -2706,4 +2708,5 @@=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 If ((GPPR () =3D=3D =
One))=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 {=0A=
=A0 +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 \_SB.SGOV (\=
WLRT, Zero)=A0 // hold BE200 product reset low while unpowered=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 \PIN.OFF=
 (PWRG)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 }=0A=
=0A=
Again, dragons be here. I'd highly advise you to be careful with it. A=0A=
bad table override can leave devices missing, so keep a boot entry=0A=
without it. On your BIOS the line numbers will differ and the table may=0A=
not be SSDT23. Both hunks go in \_SB.PC00.RP10 (the BE200's root port,=0A=
00:06.0); the same code repeats for other root ports, so check the=0A=
scope. The override must raise the OEM revision, and here a second SSDT=0A=
shares the "INSYDE"/"ARL" OEM and table ID, so it needs an unchanged=0A=
copy with the same raised revision, in the same order as the firmware=0A=
tables. Loading is described in=0A=
Documentation/admin-guide/acpi/initrd_table_override.rst.=0A=
=0A=
If anyone at Intel or otherwise fixes this based on the diff above, I=0A=
would appreciate a mention. My changes in it are CC0; use them as you=0A=
like.=0A=
=0A=
Navon=
