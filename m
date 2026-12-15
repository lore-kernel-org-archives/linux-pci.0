Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297731;
	b=tToh+Jtnm44rJxhbrBJ8dnD8wckdaphuJwRtJF3+zzhX/gGXixVVCoCOMFY//tiNYhbZ
	 nqehREwYIVjIklzBJBqNTgLpJdf38Bm0uF4vmQuoVe8luZz+PvczF5vRru6BVNulh4nJW
	 uqRp67bRWZOlaIlW537Tcr/m4viIdwlSVsH5UgNbzX1w6GcaCiAONfbERV7A/l3MOVQyG
	 6a10kdHDus8ViTBIcXUG4MpC2ub3MWwY4GXGZyUNcM6Lq0ZYzpnz4G/CgZqQMqfQwOT0j
	 nz0Wo5UeZ1ClDuv2k6XBAuInu9sJ57N9Xtlt5n4ldohQGGR48qWmSP1TgL/H75efB+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297731;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=Y15VzAa2SlDUVg5KWAwNXviL/US9QxQqVK4TQA85seM=;
	b=egYWccAgjKPuyj+vT0lAEO1Zi514B53+q861Z8LlXstcRGybrpq+tZMe/fyOg6w8PWS+
	 FSTiqX81ogaiaHUO0CQ4vihmVxS+5y5pR9YwdaX3PM1FujjWjHvGzrfObUVP6ajU94ZyC
	 j4PsqI6Pi2hfvtSOXIpD1kRTxVTwcqsSeG58AYIlHC3L0bBdrHp0VsiP3GKkh1qwdRLKl
	 ngnvPP1Gq8EA8k0QH5loq/fkrooCVauufRcXJXii8KpT5BtYMgqZl0oWvDulCp5VYU6aX
	 UFWSM4LabCVplViSHxGB8RmuXIGGvFSf+j7Ytj95yyHNpEvqd0HT7PxvYRUBbghvwXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5R1BUhhm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.10
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011010.outbound.protection.outlook.com [40.107.208.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC481606A32D;
	Tue, 15 Dec 2026 01:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC481606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5R1BUhhm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fx9WMoaoUd85CfZg2zxmXoHzzu5xSoKRAPiXnkMkBSh5Qky9I5rVlLVKci7ekUVFHCBfgBsRK7l2wMeZoHuvQsNh0TFhMsaIUldzwCpf+DE1D+4OK0JqWGCU0tp4P6fZ0pxhH4kc5PEZXinDqtF6wZw1PxSwnGKlYqwf6UvUsZYC4ppm6v0u3bNg1idz/Z8NlxPiMXuNTLZl+NjqHYNepjrEt/n52/+oc+cmYVNYr8JO/wghM0gGlUVaa0LAuHIHagDwP8GpDPEMZcDveoa/IP3E4DTLpugVMUUpt7lDvn+MM72Dk2ST84qUVql/qzF9uNZLJkUfQJCiCFN97MsWfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y15VzAa2SlDUVg5KWAwNXviL/US9QxQqVK4TQA85seM=;
 b=wK37yTyLCwL1/i+df/PDndAW3XltknUCwO416Mhq1jFiblT5dkcrg4glpfevpgsqYtUO7395VndKik0H7wwp8DThNGh7PMLuw+2g++tZfvvAk2JT7inlQi5OCYyiyYUdfPl6AnIArm9VdrM/CAHtf8RZUT1uqp1bAxC+lbC9eXe+uQskc9btVX3koChuARebvoZDbE/uRaIqkDWgC5kAvMiw8YFnvuEUEgKvXRxXcC0MlJsf/cljSvjpoRb0KIedbgVKYiGW/jQhPg+D+I6MBUb3nMSK3ZLXlIv0X3P9n+Negj+f59Bh3mkU7dodrWCFpYI3O3qLictv3syCFAcIDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y15VzAa2SlDUVg5KWAwNXviL/US9QxQqVK4TQA85seM=;
 b=5R1BUhhm7xL1HozsMUyNqInN6Pu1uaadJJn72iv3I7FK2IKY30cz+9hjzixaeS02UPP+FwhUJpydXWGYjacdkdeHgJ5BSv17XmuYHOM/Ii9UY7m8KqJn3mfhvsDKwVEKqx6Hyr5WX2zR1j174+ptaW186PbMZ1GjvK2Nxng+7KI=
Received: from BL1PR12MB5302.namprd12.prod.outlook.com (2603:10b6:208:31d::13)
 by SN7PR12MB8060.namprd12.prod.outlook.com (2603:10b6:806:343::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Tue, 15 Dec
 2026 01:22:07 +0000
Received: from BL1PR12MB5302.namprd12.prod.outlook.com
 ([fe80::8c78:e3cc:4ac2:d029]) by BL1PR12MB5302.namprd12.prod.outlook.com
 ([fe80::8c78:e3cc:4ac2:d029%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 01:22:06 +0000
From: "Deng, Emily" <Emily.Deng@amd.com>
To: Christoph Hellwig <hch@infradead.org>
CC: "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>, Bjorn Helgaas
	<bhelgaas@google.com>, "Deucher, Alexander" <Alexander.Deucher@amd.com>,
	"Koenig, Christian" <Christian.Koenig@amd.com>, "Chang, HaiJun"
	<HaiJun.Chang@amd.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] PCI/IOV: export pci_vf_drivers_autoprobe()
Thread-Topic: [PATCH] PCI/IOV: export pci_vf_drivers_autoprobe()
Thread-Index: AQHdiU3sQnuR342iBEetFA38sTvC1LdcPpOAgAETwmA=
Date: Tue, 15 Dec 2026 01:22:06 +0000
Message-ID:
 <BL1PR12MB530283640800945EE6C11B098F5F2@BL1PR12MB5302.namprd12.prod.outlook.com>
References: <20261211085901.1051266-1-Emily.Deng@amd.com>
 <ax-ui-13HftRmL2_@infradead.org>
In-Reply-To: <ax-ui-13HftRmL2_@infradead.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-15T01:20:28.0000000Z;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General
 v26;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR12MB5302:EE_|SN7PR12MB8060:EE_
x-ms-office365-filtering-correlation-id: 02aeb8a0-fb03-4fbd-b37a-08df5a49d54f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|18002099003|22082099003|38070700021|10067099003|56012099006|261102130727099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261009223027099003|6133799003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 me6BTK+dkxN6/cITUe7HW/8sGXnoq7qS0t1V5BmK9exZQ7Ed4xOFgoYcUhhkRtuVvK/t3FeUjud4Kt2fZ4+SED9HHujKVb5EljRZbhayMwoBJquD9tYQ9q+xsqqzdaJBcmhPFH2ffpKX4ZO7H72pHLKHsVAjz3jljgNxmTbcx12gTb+B9YTrn7FBqOUM/1x+aHfMCqzhgnpmrtbsaMOh194ZunYA5QzgbabPjS/V78a//f6eM9iLG/8X5i1IubLyhtbp76L5iob/bpGndPlko7D4lPn9KYYuHbpBYreFJIRE+c0+vFfSa4Huj3T1t39ijd7Ph3geSJ+bspFIZaBQDKtQ7uYjrQU+0lxDgb60kOM8/e3jJyKmoMqdG/2iJXlabMZYb171Gmed+nl+08j0J4kVt2/Y8oF1jQRC5g/SQaNhCrjOnKfxGgJfU4mxxNzOJ3LZjU65HuxraTc4hKndiTeL75gyAba8CbruKP1B/lI8w8vaOOc+fhGCuWc1bT1bbgWi2llLaxMTyI4okWeG3qkdxVsaSTLM791aeeUiGgAHfUdhzM3wacCRp5o9nhkl5by9/IGWwnp4tngDjez2euy6Czd9hjpBHx8fSdCsNod3R9Y9gnXt7nNWE+tFVEZ6OyDa+glKrQQeQjuMmmw8G/vtAbPVfbcMMdVuGwx19COtvwDK4nbpON199tYFz3Q/UYaSnCt8Qzc5aexvQf2fsjb8i62wkVQOlkMG4Dpq6VA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5302.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261102130727099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(6133799003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?99xpzTAD8VpTlzEINII8VnzHL8KNZlk8qx33L8CUFc/TUNimBfino8vYWmKQ?=
 =?us-ascii?Q?dps4VvMmgaFIJIA0021OrqvVQ8/KJ5CgwXgnUVCvMLMlI9TY1DbHgJiOPBzq?=
 =?us-ascii?Q?fKoC2kJpykFbl9aR98GMj7l0EVA+uZaY4WdVMwe1KVEhFPBKzcOLBVlQ43jc?=
 =?us-ascii?Q?Yti5eyR7yD0DICY4ZV8KmLzOkTW7MELH30VNMWiENEYUQ7rbl9iXVQtTn1wL?=
 =?us-ascii?Q?VyX+fQJhyJw1AIFcobW1adt9/EuJX/BBBkndF+1MY8i5Heyz3a587ZbNBGoJ?=
 =?us-ascii?Q?Yw17b0rV+XuYN5LDIF/xEi8fUrWme6dEHRKS33sqTboiwdGVTRN+GN6dlppj?=
 =?us-ascii?Q?POe9sMjXwYPn7j3lz8WDZbv7Vd/STk2E3nUVdnr9DrlbrrvQOc+oqz4C9W8s?=
 =?us-ascii?Q?uqpTdiekF3FX6SsofZ6RB2NG8T9ZuzcetemT7Q5nOcN5iRgXnQtrkjPWyWZl?=
 =?us-ascii?Q?QWEIT3kpJH7wq5PS4JwmuTzpmiyVAS6FIGlzv0denvOjA8revWBAdnRO8Q8Q?=
 =?us-ascii?Q?G33m4wwVghCpVns5CrWE8kD1cg4eccvA9Os67O6d6dRSbCzbBsjXeejE1VZt?=
 =?us-ascii?Q?ZKAxZKD3TXsj6i8u83ABDAYXbWM1EakBcKc6IQ8YDB0d5kPTb6qRLpZIKzXB?=
 =?us-ascii?Q?KHh/ZM4gXa02ZyVEkZeocUQ3BtqDNjXtME+wXgHv/CW+duBha7j4WBsx0RkY?=
 =?us-ascii?Q?2gO8i+reOWxybwDXetMuJ5kmwQ3E85MBPauMURFdW+vQtGLb6fP21HokyeH9?=
 =?us-ascii?Q?uwC8Sg4bNjBk69Wsg787lfpfGNZIdQS7Zw3V1kTrB4eDxBsg/b/JwjwCzfvq?=
 =?us-ascii?Q?XOcE9PpFcxVbqdV1RPaxwUgg+VzwaBVMEYsaZ3888r4532FqOcOJ9GK42/Il?=
 =?us-ascii?Q?XOCdF5CeC7chG6TNNaZvhKqeZEOggNccBelBkWvbsgWEYYZw0s1xR6tP2prk?=
 =?us-ascii?Q?Kfcr/4cU4Nx/cCmv3c0mzzC04V5bcpxap9XdqUXxrubBvgofygkTMgzB/yGw?=
 =?us-ascii?Q?8/Zkhj1GXG9PRbzfYDYXpR66NsFzneXvOd/cH1h3uplfLktRxPKCI/M6PY/3?=
 =?us-ascii?Q?zUE9SZbDpBSoUuL6P81+qJ8vKfGqg7hr9THSOll08ahU2P5+mJ5ep9UJQme3?=
 =?us-ascii?Q?H9eh9UNGp/Ilg2Ie7SKIK6sJSoriMrreIOeSqtVjVuypupIdoQ5u1+BltLd7?=
 =?us-ascii?Q?daw9vxMkdcV5zqSEnyEPKiqr0JyEA7QjVGXC8S6JYakZcSFTbRbAaYayi0Vf?=
 =?us-ascii?Q?kGY29gndXMYfJKWyBmTjGf0De6P1G0YZYek68pTndCVSs19fq9koLbA/rokJ?=
 =?us-ascii?Q?NFiWOwIULcEucGn5trSGqp+Q4opicpoldGFD6HcQvnPzo0wuZTvp0EKcicsX?=
 =?us-ascii?Q?SnzHcN5/ugvNLi0sDtMF2FX3RENSSRjB6BTJewLI+pZXh+E9JrbBWyV9iRKq?=
 =?us-ascii?Q?yOjal6ntp5hA52EHn6O5qaTrwg/sOcMGkGxJiMAKF3b78pG4VCEs00b81k22?=
 =?us-ascii?Q?x4qelUCp6Q24CXLCj83P4OHTTMCm43z6v7Y/W0olievnr1bRDaMflfLpMioh?=
 =?us-ascii?Q?F5UF17nljzYOkzTScwfVz8yeF/Djxp2BGjtf5l9NhCJiR36BegenlRlGB7bV?=
 =?us-ascii?Q?rv51VFPsnaZWdscOnl/yzEAnJDUIa7HEBSaJC2c3diTyb/GiX/NgW7RBEKQR?=
 =?us-ascii?Q?0qD4y6Aib0PDsfNKy0zawFwoX3oOSfoNqNSbVb4bkeWH+5HM?=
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
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5302.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 02aeb8a0-fb03-4fbd-b37a-08df5a49d54f
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 01:22:06.6962
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xcOWcsFaSZk1PsXb+vuq/jWqG68WkGj+SjVAQq9e37kBIq5WUz13QDmtYq9ETlwt
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8060

AMD General

>-----Original Message-----
>From: Christoph Hellwig <hch@infradead.org>
>Sent: Monday, December 14, 2026 4:54 PM
>To: Deng, Emily <Emily.Deng@amd.com>
>Cc: linux-pci@vger.kernel.org; Bjorn Helgaas <bhelgaas@google.com>; Deuche=
r,
>Alexander <Alexander.Deucher@amd.com>; Koenig, Christian
><Christian.Koenig@amd.com>; Chang, HaiJun <HaiJun.Chang@amd.com>; linux-
>kernel@vger.kernel.org
>Subject: Re: [PATCH] PCI/IOV: export pci_vf_drivers_autoprobe()
>
>On Fri, Dec 11, 2026 at 04:59:01PM +0800, Emily Deng wrote:
>> Modular PF drivers that call pci_enable_sriov() need to clear the
>> per-PF VF drivers_autoprobe flag first so newly created VFs are not
>> bound by the host driver. The sriov_drivers_autoprobe sysfs attribute
>> exposes the same flag to userspace, but an in-driver enable path
>> cannot rely on that race.
>>
>> pci_vf_drivers_autoprobe() already implements the update for built-in
>> callers. Export it for loadable PF drivers.
>
>Which isn't reviewable or acceptable unless included with the driver chang=
es to
>actually use it.
I'll include the patches that use it in the same series. Thanks.

Emily Deng
Best Wishes



