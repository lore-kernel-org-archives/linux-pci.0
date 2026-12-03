Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.254.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796296912;
	b=U7lwTE9G45jHnbCpLnkd/LElYLSYSvCSVVkjcL1iGPz3zOPkayaUVxx3dxnQULoRv1fy
	 rmCQqIGP4FCnkFBpRnyrnS/pmkw5JxO5ggoGRgE2PV5YiUgxY9EqPW3DhsHeoWZG2aPSz
	 SLiE1f3GUJOQYVbH+ZJVVaCsecEB+43P4WqS5k3oBOuzi29DI/of5usd90sDhtcLPgoY9
	 Veu/Bx8ai09VFSm++3pnL+uE+t0P3NfswY6m7z1XvuKRwGIu67bpaXLtNp81SfPHoNG8z
	 kN9X6TPssr9KJ08+s23+LAsohHxSwpr44TEuA/M6xwrVkCbd2OiYcm2Lu6Bcc6rmXZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Reason;
	bh=Ex0+cie6lHrFaEscU6jzUOOuFrp9WDwwexjlAhCfkfI=;
	b=XzADPBiNQ16iZE/ySn66KCzPbJDSn/wXbUU3E1WgCe/S+LV1YMcLlfcB5uq9srWB90FF
	 Fjo58FY20W6pyaHkG9MToWmCB7q1JfQkNjS1CGGOqy/dL+Fs9/5ZePUF6f7UxQfOJqudT
	 LsxKDBPg0y72nF7mpcMwgM2thBAJbgwyWqUQAz4W8XrhuaVb3Q+3blgrh88rc0RQ4myeq
	 NNJvdN8nNCO8TIkTH8o2OV/vMvOhL+qVbOBkGbsDf2+INIMjt2ZJzRr2H9W9DrKgNAcCj
	 c3NxF4KzsnOvgYF/zReY9SUi6rU2NecteBr1hFWvnW3yDR70rInfhgrVzjv06KpV8DQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mbzuai.ac.ae;
	spf=pass smtp.mailfrom=mbzuai.ac.ae;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=Iwix+toH;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=U52toBUV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.254.51
Received: from mx18-00a35602.pphosted.com (mx18-00a35602.pphosted.com [66.159.254.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E41606A322;
	Thu,  3 Dec 2026 11:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6E41606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=Iwix+toH;
	dkim=pass (1024-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=U52toBUV
Received: from pps.filterd (m0510868.ppops.net [127.0.0.1])
	by mx18-00a35602.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B34NXmT3958010;
	Thu, 3 Dec 2026 15:20:53 +0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	sel1; bh=Ex0+cie6lHrFaEscU6jzUOOuFrp9WDwwexjlAhCfkfI=; b=Iwix+to
	HLzTkO2k54SU8jaMk8Xn78wQ0lznoF7XPBpnyIHCw9Yn6d8W3N0BCHahgKVIKc+M
	t0oDIrwD8jwOjCwZRs8IbTBoen5uuYVeHPq7y7hn04UJGCvbo4WMl+6kPBeBu8mG
	2Egkh8xd6+8q7qVDlaxWmCFR0ST5moGuBf6ffioFw7LdF4olQ27/CLL/1+AGgH7g
	1V86P2IqbO/8nqNZuUy2/v0Nhtnfw1QjHl+LWKOjHy0FrzVaXwIISwPdHj4CVN8b
	hhpWmiaUXmnsTJ+aLVFK3DaYS8bxjcG8737/comnA2bkW+CoyzeDSl2EgRembOBl
	Ja46mb38Pgodq/g==
Received: from dxzp273cu001.outbound.protection.outlook.com (mail-uaenorthazon11021080.outbound.protection.outlook.com [40.107.54.80])
	by mx18-00a35602.pphosted.com (PPS) with ESMTPS id 4ja83510b8-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 15:20:53 +0400 (ZP4)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p5Qgd8SxEEjk8nRQAEYZlDB+BH0gNGnDeNVF+3LhayYgue/1HLe53EpH4HcU0bfHPgs0rI2HhBLR1bKTEEcd5Ym1AzD8MtBSIEsKSzgfOg0T7HKXUE+NBdrFNezIHyuVwMjI0yel9XcN4b4Qm62S2CBNucZWeeNQfYlxl1NOwaYnzDoV4PLRbJ/IX9DtZpV6j0BNgIYewCLjd+yVJvf9Absx+al0ry+xgKkx3Z2sNoIU5iYS3D6AWbDdoB/n3l2BTIdYvM8ayJsHCbUyTgHt292rjVRO+ZGjpz8wiBpobDOFBZV6BVKcsPL0+HJ4JiC/3+RwHu1jh3YupgWjA6sDXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ex0+cie6lHrFaEscU6jzUOOuFrp9WDwwexjlAhCfkfI=;
 b=i8mdFERvdfl5v/vn4T9YFYkmGbUoo+jhtil+HOv2tIK2QLPHvskHaxCXYWNxMxCrkA7EbKIncdxiroyU3DkDccON79W9N8c3WkPtK1xG+VGrstpKw7QIdXgK/XzsMy2pJrcHUVy7DNLAnPmCg57sdyBXlPpd2MKoaB69dnAb8D3uXTTo3VAU9MOFVuaWuWxf/6HTvhbxr6jHzYzWsm4yNlCJ1j0Oser663WuOHz9ALjypRph/CSDkSN/z8c4BxylzacuZVw/aSEEeFK5JzUDnkzKgej9esXia8Tho3TMvc9vLBD3L0GkUtlBNTX9QRL32mCKH+cN8ecY7LDr930+Gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mbzuai.ac.ae; dmarc=pass action=none header.from=mbzuai.ac.ae;
 dkim=pass header.d=mbzuai.ac.ae; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ex0+cie6lHrFaEscU6jzUOOuFrp9WDwwexjlAhCfkfI=;
 b=U52toBUVgB6vocmPxoJwb/ETUgrEaGmRM0L8ckr4dlwI5uMLdq34Y00AY6mR0KP3fxlEj5Bko2eSOZi5pimTv7/qncrmLBiv7JFhlvO4mxYwZZytfMqNN3RFzTZ5gJ8i87urQcZJPfBC4JIYI3FqUeHdu2P1wA9SxnAvQqsTBHo=
Received: from DX1P273MB1081.AREP273.PROD.OUTLOOK.COM (2603:1086:300:55::12)
 by DX5P273MB2696.AREP273.PROD.OUTLOOK.COM (2603:1086:300:d2::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 11:20:49 +0000
Received: from DX1P273MB1081.AREP273.PROD.OUTLOOK.COM
 ([fe80::7ba0:b068:fce3:c8c3]) by DX1P273MB1081.AREP273.PROD.OUTLOOK.COM
 ([fe80::7ba0:b068:fce3:c8c3%6]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 11:20:49 +0000
From: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
CC: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>,
        Andrew Lunn
	<andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni
	<pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre
 Torgue <alexandre.torgue@foss.st.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        =?iso-8859-2?Q?Krzysztof_Wilczy=F1ski?= <kwilczynski@kernel.org>,
        Philipp
 Stanner <phasta@kernel.org>,
        "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>,
        "linux-stm32@st-md-mailman.stormreply.com"
	<linux-stm32@st-md-mailman.stormreply.com>,
        "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>,
        "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>
Subject: Re: [PATCH net] net: stmmac: intel: Do not call pcim_enable_device()
 on resume
Thread-Topic: [PATCH net] net: stmmac: intel: Do not call pcim_enable_device()
 on resume
Thread-Index: AQHdgch56fpEkSU1tU+b6ryiqS0EAbdKGI8AgAEUhoA=
Date: Thu, 3 Dec 2026 11:20:49 +0000
Message-ID: <4031B36D-2B34-407A-80F6-DB4463A58C6C@mbzuai.ac.ae>
References: <20261201-s2p-d103-v1-1-4304d05f8af8@mbzuai.ac.ae>
 <84a0c06b-134d-44be-865e-dc7c8d072b4a@bootlin.com>
In-Reply-To: <84a0c06b-134d-44be-865e-dc7c8d072b4a@bootlin.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mbzuai.ac.ae;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DX1P273MB1081:EE_|DX5P273MB2696:EE_
x-ms-office365-filtering-correlation-id: e937d7f6-e496-465b-8109-08df512f7c17
x-ld-processed: c93272d3-1b07-4b3d-a3b6-19b34a973915,ExtFwd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|10070799003|7416014|376014|786006|1800799024|366016|23010399003|11063799006|5023799004|4143699003|6133799003|261009223027099003|22082099003|18002099003|4133799003|10067099003|56012099006|261022113327099003|261022115727099003|261022105027099003|261021130227099003|261026140227099003|261022075727099003|261028144727099003|261021135927099003|261102123227099003|261021133027099003|261026130827099003|261021123027099003|261021121427099003|261026135527099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info:
 5uWOMfWicefe0NQIGDyPiBeavaEXksduIuND9wJCAZFA/iD29emqhrmvPNWmjFzG0f1Jf175xX5l/bP0vEom5B8hTKhznhetCk9wZ2/xd8QN0xvZ90Ej2mZF3ARbb+f+hjVnFZEB/iR2griotny1MdB4Kc4ZPGQ+Hzv+RFnUFJ1a3ZmaIasZ58ZtKEXqEsjZ3jyGgkPiUAcSFwPQAffopl+rpwy2jq9h1GAijWNHQhHzHFKlWrwmyejB6Vi2bqj/6mFSqoXT1tVB/8xM3Y0RkbjQ9ohxkd+TPpJ3MtlOrt5+8+4flCFcMHOa7hmG4xJk3qRDxY0VlzVADHOJniQGO0cawvOBMxA1FHPddszFwqIWUJ9P1C6bb+bYpVKXIJpUlU7uHZ0sT81Y9n/fAOdFWLsEbtPZV9HwP0LTXhIJb2QfQkf/RiqUTbv/3sXDXsNSluIQJtNl7rIILINbDL95n9Ex+btYX2nOCiyoZ35s8+ajY/IYk7eu8xj3AE6DyfqBd0S2F+0kzSe0IJ4BjsEBE+Y8Ujn8ucPFi3MiuC/xZy980Bdu/RrW0aFDssHlg+/vrdAdSx1AM4fnw13+H0YQrI/ape+7pYpfrU+NaZ7kTfn+jjmCL4GWqqkVav1K0VpZ8r1thMOsNAL93EwuG4knaXhwZUyrrVADKkS6+5WCwBI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DX1P273MB1081.AREP273.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(7416014)(376014)(786006)(1800799024)(366016)(23010399003)(11063799006)(5023799004)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(4133799003)(10067099003)(56012099006)(261022113327099003)(261022115727099003)(261022105027099003)(261021130227099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021135927099003)(261102123227099003)(261021133027099003)(261026130827099003)(261021123027099003)(261021121427099003)(261026135527099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-2?Q?6lEIAUuJxMLcH5L8NFi3qirGujiBdSJfmbyTOn0bDCZCEdZtrZp3WnSxaF?=
 =?iso-8859-2?Q?Rs46fQwSIHY5GkpBeuw/K9lWa+vXwsN1HVLbPsXoP/mkQrFASj8POSMnKi?=
 =?iso-8859-2?Q?8BN9r/liJy5i5lG3AubGPZcrXBfjaufEvJeJpM+mZPMvEkg3Iui8vylKGc?=
 =?iso-8859-2?Q?Nz/akM/ATXgGoQnM85/YfrUjhbtri5R0XHjSRUhxG9tO+Xu0X4aL3GW+PD?=
 =?iso-8859-2?Q?VBE2DOlUulhKsk/FZiH24O1NRK9HhMTS+hQBuAOgWAqG78XJ7lYDu+MT2H?=
 =?iso-8859-2?Q?v5a1hLdzpguyVSW1hStmzjDN7tk4C2RIPxGuTy+OtGPez5FMClZTnnOS5S?=
 =?iso-8859-2?Q?20eoTSwcNelmpe2JgDo76oXy645+AOZX52FCtF6kXJ1E8fNGz6oBOwBjMt?=
 =?iso-8859-2?Q?2lHve1Nb46LPw6X2vX+NY6vlGaz+EYLYgfdmvx9PS2gr3FKr93vHA5BTdM?=
 =?iso-8859-2?Q?1XP1wlb/qMatny7u25dwnqAD2nPmZg+XmsBPaxUZNGNijfHTNfQmT59TkL?=
 =?iso-8859-2?Q?OTgtHN637IAz/elTqkPmQUKU3mYLW7p31sxD9tewR8RIo6K37Xlwi6qk5L?=
 =?iso-8859-2?Q?fFTBObdwhH3WMD8Vo/Ul1aukycx+ftGN6S/JHrYpjZAGKOgyKBpefUk+NC?=
 =?iso-8859-2?Q?L7wcXiIb1tT7jZU95OmjY210sqAtcJmGuxy2qUDrp/CXGx7LWq0bMcLJGJ?=
 =?iso-8859-2?Q?/Nyyu0kqazn+e3lYEm1KRcY7yXkROMyK441a80lWtNvp8U+E0qs4sVV0PC?=
 =?iso-8859-2?Q?gaLm968pwQZkHrA8Si5hMFN5OBhB1UdM/vrg404svEdECeUHwoCuk+KHF4?=
 =?iso-8859-2?Q?l5IAFCHrKNPIkwjLbsli51+07+PECR0LdlfMaQM/1eTx9DLIZaVckNi7zl?=
 =?iso-8859-2?Q?JAN1gmLbvjjT3NSyh+h7opUGpItO+BXboQnxs41aF0uBaW0WfzER16B5TT?=
 =?iso-8859-2?Q?sy2695fmK9EhYMsFF+njnkgBOSVnWlnBVtfmf/OSo0U+9uHZX+keYdYz+1?=
 =?iso-8859-2?Q?OgH0sF82nb1/PaInKAzcCdI9yEQDg0oGluves/exHigppadsFJ8P0XIpGv?=
 =?iso-8859-2?Q?43GP4JceS0MzMjkolzg4c5hwgR8xH5yBZgFpKEzP0o3uCMnvLl7xV98I/p?=
 =?iso-8859-2?Q?a/aMnQ4Xi+sLmqubEfbT1WmuVnuP7Jh/U57LOkAEJ3aUNKVnJMGAWSwvXE?=
 =?iso-8859-2?Q?+HXn2cUXwXDzkQnLX/nOOFzJd2lsoWtcGVrPyEDlma2HtL51wEXD9xs9N3?=
 =?iso-8859-2?Q?+GQr0xjq16UTjC1POUcevjkXtsCo5BAw9Puh5W8pUyRsuoR59HL9OjRth1?=
 =?iso-8859-2?Q?7eeumnublLJGMfhvJlkICpAhOHGK5IpKsLH64w/OmPJdPShfXtJDegownP?=
 =?iso-8859-2?Q?nS0s3yBxC6OZ3TOvIs9/4xaC3ziGWlRYbuoGU3eZ/ULxPoUkbqKcYCmYuZ?=
 =?iso-8859-2?Q?HZr6a1Tf1IL9Sft2+AOmKkHvrg9R2iqset+3PKIKrMsX6bKFyqKDWAY6nE?=
 =?iso-8859-2?Q?cLo5wftvRoECuCP4P/ne0sQsibe/dAOYjPwaUtc8kaI/Ze15vPRxKoa5FL?=
 =?iso-8859-2?Q?JJ37tL+y1MVMkI9wGorDMRiXFZHQy2m354DO3A93V4Ikj7eo53K6YV9Vrf?=
 =?iso-8859-2?Q?+uDE4y3QJaLCSQn4ExPJEO9N6B3jhauM0tUlBro2Wh1/8wf6VtIGazNLFa?=
 =?iso-8859-2?Q?iIRENe0P7UGZQbtyKn1/NZTpEjHaj2C54FrCYDYq9KWYBS6pCqoxKRBVmA?=
 =?iso-8859-2?Q?WzhsaficMYq+g9XNSL+78geX++zO7yRB5Zi1hc8J7C+FxdHxGB/wX5cNru?=
 =?iso-8859-2?Q?ajdLrr7nCqz/FnbH/KzAsuPR+P6qHOekXQ/6NuJQx4Gt4uY/OoVhElxgto?=
 =?iso-8859-2?Q?ns?=
x-ms-exchange-antispam-messagedata-1: AdS8NVEXccUPvHE7ZvEUrEpfz8960O7LiFE=
Content-Type: text/plain; charset="iso-8859-2"
Content-ID: <3FF4F72ED719B642B7934388BD66B39C@AREP273.PROD.OUTLOOK.COM>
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
	NVUEBhXJEOWmyx3hD9vsPbWrbd2ABBJh1e3U5erSy1HqJJOJdHzKW6VUjEUYryW/YCzvwlXpAs2+uxpHoGxIpR2SjQFG3pQSVqvWxLIUXEDqtC7gmyMBJsYvPj6c/ngbRgBWB4DHgy/6TFgAnYYZ4NZk2iSg6gPa2ERCM75nB4f0E8wAX9XozUJM1nJhLdpml9X5joSiL2mg0OwF6j5z9MbL3g8a+0pGowJk61YJBlLaJh2vqQlhbjJuf5HP3hBx742o2THlPtkldwOi93H6BGTvglNOQ8rHXIa2DUhPFlP0bVDXQz/oTyAwrrWVtTSmVhOdMQBWxJIUlRDzJyzQvA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	hFs5tek3zbbi4K9+LUSRWKzWGEAezSFnIITj2ULPVgm6qO38cFEdT30FovtShVrkIFymec9HNEz4E8E9znRPW9Y7HY+vg4neNgxEubvMnvroArvAIavmX3IUY7pB3lQ0efXub81Dvd6PJR3XOEMa63x6mcJ3vRxryZCfZZOIydEU2kDhHCpJhE92M4QR6L6IrL1x9uBxEgHdWKAk8jtGdOUddWnWkElFxYst/9BBBk2rOguxHxTDWs4P8cuEv03ox/iPZ6iuuFcVFXjEOP3L2CNS7F3CPTaY3/m0Kon2G4VAQS22DwdA6yF9ML20P/NbUhzYHXCAQjpuURRoWjABA2szjXdSaoKknFL8D1RTcCBkIWaueQnC2Q6PHvR/brxGF2N6yAeFc+zPdv8HeLdSLH1dvI1LA25nu8cpsEdhwmAi97S3IKTVo7MXPkSbRnv3wb6YTGpKRFlhpK/CPeJn370k5ee13/XYnO9DBvIOwICuedxI9QxcsnyXCsH7ejSYv7Yiw6HaiPVkZ6b/WOsZ3hT+pjK8/Mmle1AMRxaNKKFCSysXwsp6jmQQfjFRYQH6WpABqvY/pyXW8gCnVG1yWhibWPJAB6vOpAnClB7QXRQLNQhC26EdUMlq1S9Ds9zq
X-OriginatorOrg: mbzuai.ac.ae
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DX1P273MB1081.AREP273.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: e937d7f6-e496-465b-8109-08df512f7c17
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 11:20:49.6843
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c93272d3-1b07-4b3d-a3b6-19b34a973915
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: AtkKindiVYWO9XRGUaZebfYZpfdkUjwwDfrm2VjM/jmgiC8oikvA+vMKFy+PVSn4IO4iedyjoC4tioSYLOOB7SY//xmH8rlRAeaq4SwkmeQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DX5P273MB2696
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NCBTYWx0ZWRfX5ci5TEylVUOn
 HAxz98RrZ1tUIJVyXJ2tae6xbtBaITUWD6DAXlr+shPq2nA3dCOeVUZelylYeyAncMAlf9o2x/Q
 A6O/gd7xXbsEt1rnrJqNBPL4jkDySyVSbLls3kacpS2oWXCfLh9mlsOJBCJZYyq04itKbDZgATs
 TYAEMaVP2zwyBpwiLczpqQW4d5uq540AzBnkSj5aCjtwT+oETb2zn6nCy2GFCgUvgRr6qGSdQ47
 2c52loyMgTWuL0NH5bLufKBd4p/oKxXe+J5QwpwzO1vTuF9ghrpm8AUXwSQmF5v/jRUeB2ywziO
 57NoNCIhWPDmxYKj32nyIStqKVueYtouPij9VDdtQq4L1Lj2McNQWg5Q74lN3MEjsWtMqId8qnW
 HYOjavIZcSTH5HYdYb7hKJMqgnF2+HwSxmuBgepy1NfsXbGdd49wO/dcCZdFY9K1zluTX1XCmqe
 YGGGaA3+jdIzhGr8Kng==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NCBTYWx0ZWRfXytW7ldPILV2l
 S0CFQosZFiUSaAai6KYBoyA2mX3XXotzPKvWn/L9ZMsyB/zoRi81yEwhzA3lMEdPiOfNG05MhnV
 7dlDJwr0+7UwRnvr5/ntRRIoqWe9chQ=
X-Proofpoint-ORIG-GUID: f294KfZ05HaZRapEEsHHdQ4CjTLMFORV
X-Authority-Analysis: v=2.4 cv=S79MU4sP c=1 sm=1 tr=0 ts=6b115095 cx=c_pps
 a=JjpyO5k+g7nn3I3yB/c0Og==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=-CRmgG0JhlAA:10
 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=aQvQCa7QHqIA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=QdMwLR48cosC4d8wL4pC:22 a=G-a_EjH2cWVWi2pVNK97:22
 a=VwQbUJbxAAAA:8 a=P-IC7800AAAA:8 a=orf_DQfNk1r4spfZWOAA:9 a=jiObf9B0YAUA:10
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-GUID: f294KfZ05HaZRapEEsHHdQ4CjTLMFORV
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11984
 signatures=596817
X-Proofpoint-Spam-Reason: orgsafe

Hi Maxime,

> can you audit as well the stmmac_pci_plat_resume() call ? [0]
> It does the same thing but with pci_enable_device instead of
> pcim_enable_device(), and maybe the right way is to get the generic
> stmmac helper correct and use it in the intel glue ? Just an idea.

I looked at it. stmmac_pci_plat_suspend() calls pci_disable_device()
and the resume calls pci_enable_device(), so the enable count stays
balanced for its three users and nothing piles up, unlike the intel
resume. So I do not think it needs a fix.

It does undo a pcim_enable_device() by hand for stmmac_pci and
dwmac-motorcomm, which is the pattern Philipp wants to avoid. A
cleanup would keep the device enabled across suspend in the generic
helpers and then let dwmac-intel use stmmac_pci_plat_resume() (its
suspend has to stay, because it puts the device in D3hot itself). That
changes behaviour on the Loongson, Motorcomm and stmmac_pci hardware,
so I would send it to net-next as a separate series once this fix is
in net-next. Does that sound right to you?

Thanks,
Arina

> On 2 Dec 2026, at 22:50, Maxime Chevallier <maxime.chevallier@bootlin.com=
> wrote:
>=20
> This Message Is From an Untrusted Sender
> You have not previously corresponded with this sender.
> Hi,
>=20
> On 12/1/26 20:14, Arina Kharlamova via B4 Relay wrote:
> > From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> >=20
> > intel_eth_pci_resume() calls pcim_enable_device() although the device
> > is enabled in probe and intel_eth_pci_suspend() does not disable it.
> > Since commit 77f79ac8de0f ("PCI: Remove struct pci_devres.enabled
> > status bit") each call raises the enable count. Since commit
> > f748a07a0b64 ("PCI: Remove legacy pcim_release()") each call also adds
> > a pcim_disable_device() devres action. Both pile up with every
> > suspend and resume until the device is unbound. The call does not
> > touch the hardware, because the enable count is already above zero
> > there.
> >=20
> > The device stays enabled across suspend, so drop the call.
> >=20
> > Fixes: 77f79ac8de0f ("PCI: Remove struct pci_devres.enabled status bit"=
)
> > Fixes: f748a07a0b64 ("PCI: Remove legacy pcim_release()")
> > Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> > ---
> > I found this while checking the other drivers that call
> > pcim_enable_device() again on resume, after the discussion of the t7xx
> > fix:
> > https://urldefense.com/v3/__https://lore.kernel.org/all/20261201-s2p-d6=
4-v1-1-c9147b2eedb0@mbzuai.ac.ae/__;!!J2_iJ0WgAoU!cMaND20Ch0Gl56KPn1arUwuvG=
vqJWPSIJRC3yD8e5b_uCfx5fVqBulMB70qKgxpBbSpC2-OXTqKFYvAeKqPooqPtpg3tVdA2I5Iu=
Zw$
> >=20
> > With the help of an AI coding assistant (Claude); I reviewed the
> > analysis and the fix. Not triggered at runtime. Compile-tested only,
> > not tested on hardware.
>=20
> I _think_ this is correct with my limited PCI knowledge, however can
> you audit as well the stmmac_pci_plat_resume() call ? [0]
>=20
> It does the same thing but with pci_enable_device instead of
> pcim_enable_device(), and maybe the right way is to get the generic
> stmmac helper correct and use it in the intel glue ? Just an idea.
>=20
> [0]: https://urldefense.com/v3/__https://elixir.bootlin.com/linux/v7.4-rc=
2/source/drivers/net/ethernet/stmicro/stmmac/stmmac_libpci.c*L28__;Iw!!J2_i=
J0WgAoU!cMaND20Ch0Gl56KPn1arUwuvGvqJWPSIJRC3yD8e5b_uCfx5fVqBulMB70qKgxpBbSp=
C2-OXTqKFYvAeKqPooqPtpg3tVdAnrWZqkg$
>=20
> Maxime
>=20
> > ---
> > drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c | 6 ------
> > 1 file changed, 6 deletions(-)
> >=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c b/driver=
s/net/ethernet/stmicro/stmmac/dwmac-intel.c
> > index fcd8008545c2..d624f61a35d9 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
> > @@ -1269,15 +1269,9 @@ static int intel_eth_pci_suspend(struct device *=
dev, void *bsp_priv)
> > static int intel_eth_pci_resume(struct device *dev, void *bsp_priv)
> > {
> > struct pci_dev *pdev =3D to_pci_dev(dev);
> > - int ret;
> >=20
> > pci_restore_state(pdev);
> > pci_set_power_state(pdev, PCI_D0);
> > -
> > - ret =3D pcim_enable_device(pdev);
> > - if (ret)
> > - return ret;
> > -
> > pci_set_master(pdev);
> >=20
> > return 0;
> >=20
> > ---
> > base-commit: c712df600d056cc35ef7621e43c8e12513bae886
> > change-id: 20261201-s2p-d103-40aa9498b98d
> >=20
> > Best regards,
> > --=20
> > Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>=20
>=20
>=20

