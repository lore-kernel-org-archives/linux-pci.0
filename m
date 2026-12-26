Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.148.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798311778;
	b=RXF9o3/KtaNXlpQePkAWvSgx79vPG9hthurRLCwbD9V4PM+3sihfLzsCniv3rjUgxFRv
	 EfT0VoLqCkwZJLPeoaq1ynotaUP+GDTeXaNgtNxbxD2BB0Lr1n4J5DXJi5OBqIthm1S3/
	 ePVB7GHiyJ0ISJpkQn60czwGLXxOtHu/7jB8G5V0kfNrYi1K47wV8bL0nKWCVRKwESHkK
	 pa4JJX+4iK6ljze7u3tSNvT9TVF0oSKsVU606WLQ8I50+p1rVCBmnNwwDwz+41CFnnNRY
	 8W0VR2zdEir4+Y865icg9FuPPKwofnO2FLfmtg48c4uH8cAp1Ome3i5FIuKJjchz/TA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311778;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:msip_labels:x-ms-reactions:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-teradyne:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OW7/1vhnjEFDEaxRpEcalbrppymalggf22ys2NVzWt8=;
	b=QqnsOXt9VkbFtwg1wmNJqckUrVsynrwDIUQTINyuG9k1fjJ3LE8f21iSYBxSm3P3IcNk
	 XX0orOn+MHCK9EpA/jhjUVRawV0oGgYQNVKQHdtqLBpRNZJKu60CLVh3Nj9xvwXas/K3t
	 mhkmyg8MrwL5kxOP7Xl2UCTDo45MvBNmMy8sGA5mIOAM9tp5+0HgjjDFmwuwXwx+hDI2R
	 BT650UxrPdCs8ar7WN0FPZuWTMo1MkEwhng6HdPv56r7qi9jqCLZHSw3aRgdqshsJIbM/
	 a292AAXcI3kuaKZK6VeUZRWcxTMPRxzD1PwOzlB0h3GZ2XiNisCffjfWAEBK5t/rnNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=teradyne.com;
	spf=pass smtp.mailfrom=teradyne.com;
	dkim=pass header.d=teradyne.com header.i=@teradyne.com header.a=rsa-sha256 header.s=POD-Dec2021 header.b=dvVz83NP;
	dkim=pass header.d=teradyne.com header.i=@teradyne.com header.a=rsa-sha256 header.s=selector1 header.b=ZHo1uAYg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.148.11
Received: from mx0b-0015db01.pphosted.com (mx0a-0015db01.pphosted.com [67.231.148.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A502B606A31A;
	Sat, 26 Dec 2026 19:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A502B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=teradyne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=teradyne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=teradyne.com header.i=@teradyne.com header.a=rsa-sha256 header.s=POD-Dec2021 header.b=dvVz83NP;
	dkim=pass (1024-bit key, unprotected) header.d=teradyne.com header.i=@teradyne.com header.a=rsa-sha256 header.s=selector1 header.b=ZHo1uAYg
Received: from pps.filterd (m0043673.ppops.net [127.0.0.1])
	by mx0a-0015db01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQIuUKS3734016;
	Sat, 26 Dec 2026 14:02:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=teradyne.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=POD-Dec2021; bh=OW7/1vhnjEFDEaxRpEca
	lbrppymalggf22ys2NVzWt8=; b=dvVz83NPDzGf1ztXkqY6Qd1YFgHz462aAPxH
	49F4Ag6pCMXf0SCwbMC2EylnKtcY6zk9ZxiN1HsWhBxs76sDNBG47hvdmudV4I8J
	1gIJibL47SyXObvlrg0p4KPTsFqsnrfrN6ouZWb6VcalBlL0VSeIL8r3Zha4x8ey
	HFYMapvAoD4gkAScNoPpEd8f/XF2rEVfL05yb3OL5SrlgP7xzEO/KA1vt6piTqWz
	U1Cu6UINRdsWeLq3aBT1nQ/9wYznmCU4VvxDTwZozo+Xu5a0no6TciPTRbPjdIVb
	ZXSeYqBn4AmvTWBqmGZl0zS1CozC9/GX55EXyZN2XKqGt2/Zug==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11023096.outbound.protection.outlook.com [40.93.196.96])
	by mx0a-0015db01.pphosted.com (PPS) with ESMTPS id 4jt780rasf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Sat, 26 Dec 2026 14:02:29 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kWYkuHwwaZa9wuL1J/m2NuNApg/J2IRWBbxKn5uEyO0BRapMauO3gw4X2XSTgOUjq2pTHGB4PeuKEslLak8/qAzdBqQ3l6B4qseC6y96OmM6nulO2EfM79o+X+ePU2WDuOL8jjQLO/pIrgUL+09672albI0rJgecFrEwcgRHFmSzw7Ry/APR9ffI9rUqGgB3uhlYBIexDFRr1DCxv3+j2Rqmlfd/IwyXzVhEzCQ9B2EmIAnLlLgTaD2NrVeV+RKDu+QCzEVUp44eHiMxbYJtjdu6E0MoU1V6zLjXEWUcDL/V6IIf7cVzUFvQXJDlW81LZazH9LvzYxeq74WQZegwsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OW7/1vhnjEFDEaxRpEcalbrppymalggf22ys2NVzWt8=;
 b=QP7k/1iLawESX/6u9u1CiTV5YSjPQuKukIdov6JdLjDcFVXMFKdfdI3hNszyQfle+72dUGHdcS85d6GfFwS3PMbrvXEBztnrtbGok5FO69HQo3XCDjrHkU9r+Tse7E712RZNT7IUgVVaGt1wTElcnNZtKSimyK8Jy5blGGzm/8BhEdoWgwl9H2rjxEJR2ob3Y+2iL6ANPfQfSXzWuAU8/iekEVyJ7J/OHnP6uu0IFsmWH4QZx3DkdIJpictb3tJnvK902ypW9ebcbq9UE28A3PHqaVsebMbywgVQ3Eeltostr1FQgupLklKR2gW9Xw+CG7ztjzxeTehlnKXhon3KdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=teradyne.com; dmarc=pass action=none header.from=teradyne.com;
 dkim=pass header.d=teradyne.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=teradyne.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OW7/1vhnjEFDEaxRpEcalbrppymalggf22ys2NVzWt8=;
 b=ZHo1uAYgk0EfHR34HA0fInkf8pj7y2eBAwoUzhOhpY877rTm153+WjKQm8Iqg//2neSUGpdgvUkYkwDRVKd2gh0lN/jvILoDLcC4GY8BRGS4o907muuNLYi7zJl/SjbYsGwprM5rGoREtMRirhGQXr7kz8Rd70bWFzxoihyl1+k=
Received: from FT1PR17MB921656.namprd17.prod.outlook.com
 (2603:10b6:170:24::10) by DS3PR17MB245099.namprd17.prod.outlook.com
 (2603:10b6:8:546::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sat, 26 Dec
 2026 19:02:26 +0000
Received: from FT1PR17MB921656.namprd17.prod.outlook.com
 ([fe80::ce95:cd57:74fd:fb91]) by FT1PR17MB921656.namprd17.prod.outlook.com
 ([fe80::ce95:cd57:74fd:fb91%4]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 19:02:26 +0000
From: Taha Azzaoui <taha.azzaoui@teradyne.com>
To: =?iso-8859-2?Q?Ilpo_J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Maciej
 Grochowski <Maciej.Grochowski@sony.com>,
        Geramy Loveless
	<gloveless@jqluv.com>, Eric Auger <eauger@redhat.com>,
        Alexey Fomenko
	<alexey.fomenko@intel.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        "helgaas@kernel.org" <helgaas@kernel.org>,
        "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>,
        Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>,
        Rob Herring <robh@kernel.org>,
        =?iso-8859-2?Q?Krzysztof_Wilczy=F1ski?=
	<kw@linux.com>,
        Mesih Kilinc <Mesih.Kilinc@sony.com>,
        "superm1@kernel.org"
	<superm1@kernel.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v5 00/14] PCI: Resource placement algorithm fixes
Thread-Topic: [PATCH v5 00/14] PCI: Resource placement algorithm fixes
Thread-Index: AQHdlQA8dTjp473FvUSGpEmhxaNw3A==
Date: Sat, 26 Dec 2026 19:02:25 +0000
Message-ID:
 <FT1PR17MB9216566309956E37EBC799AB47E024A@FT1PR17MB921656.namprd17.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-reactions: allow
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=teradyne.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: FT1PR17MB921656:EE_|DS3PR17MB245099:EE_
x-ms-office365-filtering-correlation-id: 9b281b1f-cd2b-40d1-30a2-08df6382c7e2
x-ms-exchange-teradyne: Internal
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|261223233116899003|18002099003|921020|38070700021|10067099003|261028144727099003|261102123227099003|261022115727099003|261021135927099003|261021123027099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|6133799003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 nnR+ip56ZJyJM53GwGu+oy6RZZiLjYO2dN1y85sA3st8gm1KFA5R34/Fz7P0DI1+lDcTI9/WhsAa9Fy78HoxJAnW2AUzTveiSSXwsDf/JAnsMNc4/IrELNQe99xORNt+UgaqqUDELNMiPL6G/2ss2PvK+oqz4I7M+N5lZW+GCea47jgxruxhTbZsv07ZpADruO5kAgAvUwu9rwddecYodujSwA+o+8yoMniBnxSUVY2crfIvwIk/bDMyl1XZORBYSzlPxo7lzLyFp9hWgX9La0tSbAdxYScNtEAAI8LopJrGFODgNOKHH2V0shDxHdBotDyEF0uIRzdP+fwHlPzzP3Mm2J+VHF0S4k1cZqPqsJYXeF4fHLiB76XyRpUodJzlXFiv6tVCiLelkTdQBZGY7VnFVCWrqU6cTiW7NN/pvVYDtYP9C/AfIKDS4Q6IjGFT4ohgQQ8VTGbPcg1/Ftolg1Pgak7Mj5aYEol+OOaGcpqGNRrVFXR9UlEJXQVcMHSpSMzRfTNq1AiEz0TEv2r5ak+n99vzAYwyE01rRNlh+OuEL90q1H3QBce2iN0z4HF832m9Ng4bDOFJksoZU+I8/E5AvoWIEqzQAFsNEo86KumBYpETYzSdS0LWkVOLy1q0lzZ6FgKClckscjLwz7W3FLrmnTFLoHKrmDaS7Nut7Llxqrk60a24B8lPzl9A77jgwt7Td84M8Zywci5+qSZKyFOzUb7w1IDAUYFWco7TGxN2DwUBe50x7cl3XVN4b/5S
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FT1PR17MB921656.namprd17.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(261223233116899003)(18002099003)(921020)(38070700021)(10067099003)(261028144727099003)(261102123227099003)(261022115727099003)(261021135927099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-2?Q?ZuPk/hKFS8Op2u2llEMNL4Ju3fLJxwI17P5tGtekwbq6dZEgccFv/Q+Gwn?=
 =?iso-8859-2?Q?Y3BxfVbfjKWnAwQdNqMqJGo7AOB7wjQQRS+BM1RsgkfByxelZWS9OOz/GS?=
 =?iso-8859-2?Q?UmXQ/H62nQ8DXWGYGmqC3e5KVT6MPgF24nDBOoIegLRXBa53p5T2aeQcG+?=
 =?iso-8859-2?Q?nUVWRfBkK8pn7+vbcoHBbJHXdvYlAyEW7Ift/s7QXji72p8UsIUjPyE/sb?=
 =?iso-8859-2?Q?WP0L0goNGsOprPMX9bfILK/ZVwgYZlt8LBY5jPRrsjZwku7r1BE+riGKew?=
 =?iso-8859-2?Q?THp6A5IUsQbyv7UFFsd7rZhwXyPFX7NZHruDmUK/wC74utR0ueAFY4UPlO?=
 =?iso-8859-2?Q?jM19qc5Gbqk3irA+hAase+itjcYYjUXr1OP0fTdDRCK3iayQ2m+8CA6IJf?=
 =?iso-8859-2?Q?pbTHPZLIV5VLljU0gey/ZLKgr5bfSV8MVqfBExFQG4jHR36IzHinpLoiuA?=
 =?iso-8859-2?Q?qmDlxcoSP5o2alGM4ePOKqjNRe9XklOBA87NJC9wG1T0Y2R+O1IOmZwiW8?=
 =?iso-8859-2?Q?NseA9jxXf49ZxLu9TraUPIeGAIWk7+PeZDYpYc8NlGZQr0WWZ0mFuNZbPo?=
 =?iso-8859-2?Q?N7kg7KknGvK8HUOl71LYCoKGQWwkFbMPv3RKADzP11oD2SKWzrczVPlC6Q?=
 =?iso-8859-2?Q?JmAWvcWlqDd7eUOHmxkV2dxOcmxdmDO7qAGiqxETHGuVyzQJ3lKOKWYt6r?=
 =?iso-8859-2?Q?WjYuiyUvnPTZxRuvlahJMM5whBtxecpBVn/RmjNDuYwUY304JAJd+Xbdee?=
 =?iso-8859-2?Q?NBfCk1Ung8lP4TNSUd+NwEIYuaNPUHfNjG0/SjpJn6i+qml6HpMynFl9e8?=
 =?iso-8859-2?Q?dKwIWAABSXlV6agJ0nDaEzlWRzubiaDqFCBZctO2XF8x1xrHCLSp3scHpV?=
 =?iso-8859-2?Q?orpyLolLGiXukoJhv/dqjAlNanXwlYVhFvIJ80jxF86aEAtgGI2A1VrG5T?=
 =?iso-8859-2?Q?MCXYsUi8eESEtaOu/7OlZtR1uHk9NfLecAW6Cb0IVKOt2zTz9/Bc6voqq6?=
 =?iso-8859-2?Q?rrb+JR0bsTu9qLgmN68yhgFC1o5e9oKqBnp8tGgQ4HWWCxBvQbHrohQEnm?=
 =?iso-8859-2?Q?AJdaFyu/y7QCCZnHtSLdLIoWchhl//sj0wqXRv3LugUefoIzYNIDgqgXJv?=
 =?iso-8859-2?Q?mi5SJSWwXGV++TwoGn/QKCid+8OdQDP9biOa+bn0zJ1NVjeAiaLGsIlCjV?=
 =?iso-8859-2?Q?KV841T1O9tBeVuzc3qfcWMh6S1VYl86FDCkEIL+8jr85ym0pcuYNPBk57u?=
 =?iso-8859-2?Q?0fkyjCP4NkgRnkCZ8Fe49+ImFBE+MUk6Z6T6tAvREkmqr43Gyf4JMV9AeE?=
 =?iso-8859-2?Q?xKLAo3WSMH1QMY1N9LFbTPPbOh+OeuL5jQkkmib5ELgFDgfL9+IbVNPXcb?=
 =?iso-8859-2?Q?+xpWqxoTxOTOcWVkuDQ4EUIry/XkIUYmNalt3HBMt3UW7/i5tU3apUthaK?=
 =?iso-8859-2?Q?ugzWvgyCeaaRF0TsMNpOkYBysMBnpV4XCK7HAG0VWIXY6IBwT7oHoe5D/O?=
 =?iso-8859-2?Q?eEY1Tbo7HzcanQHib4z2hliS3qirx/Zd3E1XW4sO2qKSZliu4SaSry25MP?=
 =?iso-8859-2?Q?Mjvxsy1t3qhlL+pXVyRC/j5Y38fv4E5zsZ8wNieX5sK+bgdrnugx+1CyY/?=
 =?iso-8859-2?Q?BkTLNMafAk5FAxMr8o2JFHGyFe4F8S0DSzbQgfdr4MynpRKR2sHok12Svy?=
 =?iso-8859-2?Q?vXsoG+0zwX5hB3F+lR/o6BQRPx/SGie2E0nd7fqPaO7UUzf+XFPy9+X6Ho?=
 =?iso-8859-2?Q?1oFD6dUQjodS0d4hKUae4HWZNz56rLlKzcns7PIkg7/RH5xCWJMXurJBQc?=
 =?iso-8859-2?Q?WmUf/BIp4I6s+PSwkK/3XP/y7J2xvZo=3D?=
Content-Type: text/plain; charset="iso-8859-2"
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
X-Exchange-RoutingPolicyChecked:
	DbFJCnEmLX/u1C4sWjJm0stybsJVxiiw57B0LX/t/fzHPG7ame25XnAfMZC0D5MANv1S+cAkDFAj/N2LSN/ixLVXj/eSCz2y2QsFOMZ6t7VcuOnDOXZ6LBUbs4WxQDUo+LjPh2YaWBRaNJeb6sPhyvbVC2wdx7PzUNYT+fOIF+stki8r1DwMmylyaPa1JX7HaImwP8OUYQUvZHNjdZUr+8YWEdEyqEc4UU/3tGR6yqFj9oYY49q8owI9B9cpbu12DkFhy/Ko7XeMUOKkWVuSizzp65tim4evg962jMQ2yOV3AQ0HWHcK38YQHf2WAkp3ajlPnxf9Ig5ZSjHEylsncQ==
X-OriginatorOrg: teradyne.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: FT1PR17MB921656.namprd17.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b281b1f-cd2b-40d1-30a2-08df6382c7e2
X-MS-Exchange-CrossTenant-originalarrivaltime: 26 Dec 2026 19:02:26.0016
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eae846e4-996d-4b47-83b9-5f5937d358fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Eb4rC190pKgWlV4NZkrP8ScPQCiLe7r8eHEnRoFssn2oyyx58a2XOJNlJ1CU5byi66j7MDChmVqSu1oWO/S8mPttSR16RS7q3yrPRu3R4Rc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR17MB245099
X-Proofpoint-ORIG-GUID: 4EKBbWyY4-mqgP36vI6ozXQBIhKK7_qx
X-Authority-Analysis: v=2.4 cv=MvzHeGae c=1 sm=1 tr=0 ts=6b300f45 cx=c_pps
 a=cck1Y2tAR+80KxojUOV8qg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=-CRmgG0JhlAA:10
 a=pUM-KoujPXoA:10 a=CT0hs5Y8v-wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=xQN0c9N9Qgc3RgDcLtCR:22 a=YwJ5MqCOh1-0zK9BlA91:22 a=kjaooErAAAAA:8
 a=1NYi7KUBsiQtC7X7fQAA:9 a=jiObf9B0YAUA:10 a=O8hF6Hzn-FEA:10
 a=ENXFkRVN3f7mW2liVnkZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA3NSBTYWx0ZWRfX0DW0YgSwC3n2
 fPvk7onOm83rmPRtLOlRDVORqGh3tfFISgx/ZyjCoeSPcjhc8IWTsEpc3T93HPw3FW5cVdIiqmO
 Axk98y1aXe6WXbpepmOoHaKFfvCgGaw=
X-Proofpoint-GUID: 4EKBbWyY4-mqgP36vI6ozXQBIhKK7_qx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA3NSBTYWx0ZWRfXxf12LvHXBZFL
 JSs2sAVOYZFLenPq2O1tsbAPCQmnP4e0dtxnYuRNfmCj2ClKoXr3hDiI7zOJQh4ZdJBQiRaZX/J
 Wx+1i4wA20t1N/g8yP0l7jGsNytRqlM6q5BXPx1OkopDYu7zkH6SRoI/XSwDCTMd410Ihv1a/Tr
 jgQPDPhZWXW2WFKNgmTHoz3Xl5o4QAy2s6wEQ7SbIflDvtzshJQI+Wn7DNtYDC9PRZPpF1oiru5
 VNES1J4/SdFzFdM1gsL0T7aDP1hgQTkDMjANxIuwHMdV3clgcNN6qEJTjgb6pqPprcx4y7dOIm/
 s8wfWAfn9MWJv3muxOBr6oUDpWh2/i8Dbl0S2a3F10j+HsVijRGDKz8kmQenb3HKp652lxuWtU+
 9Sdc/Wd0Z4aOVlftPT8fsazQc0GwlyHCxZEDX43oi+iiY8lQzD24YyuKYKkx7GMT2M0d3njR+gm
 lXbA6nAE0LuYjbnDZJQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_policy_notspam policy=outbound_policy
 score=0 impostorscore=0 malwarescore=0 bulkscore=0 adultscore=0 clxscore=1011
 phishscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260075

Hi Ilpo,

This fixes a regression on an LX2160A board (arm64, DT). There's a root
port, two levels of switches below it, and FPGA endpoints with two 16M
BARs and a few small ones. On v7.4 the window of the upper switch
(09:00.0) is sized too small (122M) and some of the windows below it
don't fit:

  pci 0000:04:18.0: bridge window [mem size 0x02000000]: failed to assign
  pci 0000:0a:10.0: bridge window [mem size 0x00800000]: failed to assign
  pci 0000:0a:14.0: bridge window [mem size 0x00c00000]: failed to assign
  pci 0000:12:18.0: bridge window [mem size 0x00800000]: failed to assign
  pci 0000:12:1c.0: bridge window [mem size 0x00c00000]: failed to assign

v6.17 is fine. With the full series on top of v7.4 everything is
assigned again, 09:00.0 gets 164M, and the endpoint BARs match v6.17.

Tested-by: Taha Azzaoui <taha.azzaoui@teradyne.com>

Thanks,
Taha
________________________________


Please note that this message may contain confidential information. If you =
have received this message by mistake, please inform the sender of the mist=
ake, then delete the message from your system without making, distributing =
or retaining any copies of it. Although we believe that the message and any=
 attachments are free from viruses and other errors that might affect the c=
omputer or IT system where it is received and read, the recipient opens the=
 message at his or her own risk. We assume no responsibility for any loss o=
r damage arising from the receipt or use of this message. When we process p=
ersonal data relating to physical persons, such processing will meet the re=
quirements of applicable data protection legislation and will be in accorda=
nce with our Privacy Policy.<https://www.teradyne.com/privacy-statement>
