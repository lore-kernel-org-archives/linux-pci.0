Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297759;
	b=p0vUmLZygXn59v1C+ee8gWgF2z7vPV1dL6YB7IbFukt6NDyYt6S3AALF73VQdqMzieNJ
	 98iItwzy/TkhFt0cVziHo28ommwK8CUy8SokIP6a1WDY1J4dkz4FDe3Q007CI7TpdEHJ/
	 Pgpmgc1LJ/ytuZz5754wl1ia46MMVfzjpddRMBYWLEjdbMEYif+qQIA2idW9/Q82cCR+d
	 R1NfNDskJj/vtSxmNuDHekaD5rbuc0WNWWDhliWj7mRkat1h+1JlZwQlIEHZiXdC081s6
	 JyNskIzT4yOIffE3teLDjm02q9/y/p+f0JNCXfV6VTn0witu776R+zB2tCHXiWWRTRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297759;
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
	bh=SgCgr9/XU/t8aDsP8jzS/4SnlroR0eLke1DkuIvkkXE=;
	b=VSS/H9wdT72yh95Rg3cGqFxQHT4Isr+l6Bqy2KmOcfXQt76DEveF9Sff7Vz+Z8o2uSKB
	 8C6lBMDMzslHGFeUVpR0Fu4wLSJgRBY1KDUQEikVSF0b4VtoXMazNyks4ZdKd7DVXMj4z
	 pfOalqX5JcQJT9VI1oXlm5CidZjUxMgq/in3YDgVY4FoiUH2rQANQyz5ygwxSZ1Bei+Ev
	 X2VIT4IWUraphqGfDrolj6It9L4vEYS+NjFr6wqcy73hgpSBWBv0aJiN/JxZMX4o7eHpg
	 UtfvfkQVNJRdi+o9DUdHG61lqO83RCtldOlPbb25a+3gLDAfydM+ekPsgzp0/RNQzIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NvVrJ9Ge;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.12
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011012.outbound.protection.outlook.com [40.93.194.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01164606A31D;
	Tue, 15 Dec 2026 01:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01164606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NvVrJ9Ge
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VELcavG8IjpUMlipLp11bwLw/ZT+GtH9TUlyJ28UUmSCPVVDLIFTbskz2SLcflJ95IyN1fKT8gfFTb9lWbRGWTeu/Jpl4X5Kq56o8Tq7G4Fvrz51dJHqDrEd53BTPjxo5fPx0d5sTURLSV1ZfcYJnaiPNHRf96F9nCSQW/PtHYVchaXfPTv6r+TR1pFPfxSqZ1594hlQOPPUdM3ces3Ser7F/nRnVF7f8GRepTyz80BuengQyOk46M69scvOliWEhCVwDw2+hlm+d9RGX9yMTRxOHZHZ0Umrxil2w7fG0itcdGk0t0pLPtVD9/rddsF9Ci3QD1dvRr6iLclZjDZ78g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SgCgr9/XU/t8aDsP8jzS/4SnlroR0eLke1DkuIvkkXE=;
 b=CXVvWzW7IxvtvYbTwX/l0ZxPWTC4vdyOS43crKShYIBXOzYqBWyi4VtyCyxmCqPuDuw1fvDgqFck6mG7buRHeQS1w8Vf45LRAtWZwk7WkCXVXO4o1idrRGMyYsV7FaCmfHK5HxrC7Ay9J4WAOCrww4HMLZEotfaSRksWq+E5S4ogVgtez0+WxeOLiyYl3LYqIogKqp+0oBTDrpujeiydJ9MriB/tJjtEsIl4KDGVG8qkuI3kub+O46HJ8nZWvx68g+A7DYf+txxLor7/fASLH1AzRvOvaR3jlcPH8VDc4AaiwIo20hvrwvl7fhaTzLw+YkcuQTRgyXtHlV0x6lsVJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SgCgr9/XU/t8aDsP8jzS/4SnlroR0eLke1DkuIvkkXE=;
 b=NvVrJ9GeFvgO4nj2LUE0HTF2HCdK4gaSNS3A6S8HA6MpOZ/jnQo5nGvFTkWtbPGh6+M/biyYFrSbCmlhCa1i5YIY2RHZPhWZzJIxAudk4YamIGmlAkFcGxCM3iKaTFSlYvpsqbcCXGj5f2UEhqS1pcB1U5iVBcK3g768Ncd1JCc=
Received: from BL1PR12MB5302.namprd12.prod.outlook.com (2603:10b6:208:31d::13)
 by SN7PR12MB8060.namprd12.prod.outlook.com (2603:10b6:806:343::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Tue, 15 Dec
 2026 01:22:35 +0000
Received: from BL1PR12MB5302.namprd12.prod.outlook.com
 ([fe80::8c78:e3cc:4ac2:d029]) by BL1PR12MB5302.namprd12.prod.outlook.com
 ([fe80::8c78:e3cc:4ac2:d029%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 01:22:34 +0000
From: "Deng, Emily" <Emily.Deng@amd.com>
To: "Koenig, Christian" <Christian.Koenig@amd.com>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>, Bjorn Helgaas
	<bhelgaas@google.com>
CC: "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Chang, HaiJun"
	<HaiJun.Chang@amd.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] PCI/IOV: export pci_vf_drivers_autoprobe()
Thread-Topic: [PATCH] PCI/IOV: export pci_vf_drivers_autoprobe()
Thread-Index: AQHdiU3sQnuR342iBEetFA38sTvC1LdcZnWAgADsWAA=
Date: Tue, 15 Dec 2026 01:22:34 +0000
Message-ID:
 <BL1PR12MB53023648AF5B51E604FC59BE8F5F2@BL1PR12MB5302.namprd12.prod.outlook.com>
References: <20261211085901.1051266-1-Emily.Deng@amd.com>
 <ec8edeb0-1ed2-43db-9e00-13e10278c8c8@amd.com>
In-Reply-To: <ec8edeb0-1ed2-43db-9e00-13e10278c8c8@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-15T01:22:10.0000000Z;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General
 v26;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR12MB5302:EE_|SN7PR12MB8060:EE_
x-ms-office365-filtering-correlation-id: 8f67fd7c-428e-4137-8647-08df5a49e5e4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|18002099003|22082099003|38070700021|10067099003|56012099006|261102130727099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261009223027099003|6133799003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 QchSCzq0qvrXVIunvqQft0zSsqVX4+MBTpbtIxFm0nWPDVpzEW+gMNe+sw7JuGuIqsx1sLiWN3+4GR+7LSiTi4cBIjtEUn4bM3e7ROCP2/+hpZzbYAN/SbHvvFAZzZodstjNKCrjiE2zXF8j1oHP8Zr3LIgLEvgYFRpo1RIf0FOSi1MXEbu7A+Tm5KiyijsxlZyRszQAW5tfBpSwnPl+SU5pkWWKPHHGqbFhodJQC6fp7Xn4l6+QGlnplWVLsErA7Ocg53LalvpjD4wMk+F0L+oP09Z8A04N6sjm6ZxePxrOfNNVAziWL32xUd8rg9r9sn2DRuXd7qVPS2AUY04gu6Qvrk/KedqOHGOSYCYaEcEX+DLaI8fDowNvhP9dYb6YdwkiBpgvsCnEeMceCNozWydbFF5kkx0P+gZVfs+HPX58gouTPPh0ZCCkUGuy00xLP2k3itDSlPHw0M3g3Xsi2tqkZs7kv2q5g7k0LNqIwSnbUKnelH05PebC1/Fh5997Mc44+lnwXgK2dNHrG0/noQ8U66xLePu0aQsR9/1zhgjVmxR8H1GvKYgWgZpHI0NXZqOa2OwVi76HJi9qyPD9BzIYjUHZWKleMLOKK91a3FaNeNp3XVmYcGUBcIbzWN7phH4Q3m0J3pmmNItDcCYVvpkEHbBcxxEFzKIXpAYdaJqzBSlGPWjaaIl47zUa7tM5njb6lFZc7LxnBWLEwfuLvrJmMYLSCTV7FCz4Im9iKYA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5302.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261102130727099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(6133799003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?S1ZSL1N2cGNQTFZPRmVxeWRrRkRMa1BhbGt1RjZYaGUvUmhmeHF2YjZTUndO?=
 =?utf-8?B?ZlV4N28zZjlkQWFtenp0VEl5VEtNVllmeEczclp4NmFsL2lSZWljM1BZOHJE?=
 =?utf-8?B?Rnljb0J1Q1FFSG53dUQ4ZVp6YmNNTXJxQklnWnJQMkVyRm1mUk4xOUNJUGN3?=
 =?utf-8?B?eitndGRhVkxlelE5VktHdGt2R0trWHFoUERPSkJZT1hTV3Q5Q05ndmtXTnFW?=
 =?utf-8?B?ZjRvWkkrTndYUHJubmtyNWJRQm50UVEvbzJUUTlUVm5taFkzSncyTWViVTF2?=
 =?utf-8?B?QllGc044ci9YQmUvenl0YVRWL21rS2JKYmNYVzk5U2k0SjlMdjNrV3BvUWpl?=
 =?utf-8?B?K0hOYmlKUDFvQmpLaGhrQVVML29jYzhISlJid2liWmphUnY1ZlZ3MlNJVDRY?=
 =?utf-8?B?b0Z3a213eWFhTkIwbHVEZXpBeWlaQzJyTjRKRFRaZThWV2N0N2o5WHZNQk5T?=
 =?utf-8?B?N1d2WEtoZUVmVWVmdTdQMXZ5UFhVR0Z2MTJjNkx2L0hjY2twNFhUV1ROUk5l?=
 =?utf-8?B?bUk3Wk85bDZudExoOVVTSWZZQi82dnVTN3NOaWc2bHkxRmJmajZra1h2Wmwy?=
 =?utf-8?B?WTAzV0dVZjNFQ3BEcWVDVmQxQ0hUSlVHTWlSZ3RnMjIvTlhwVXNWT3NMS1Z0?=
 =?utf-8?B?bGpYUFYxNDNyYW8zQ0R5bTI0dUppeWNIN09KTHNMZUdtRFl6RDZhS0VoRjlp?=
 =?utf-8?B?QWN6ZExIczg2TVJValA1K0FlSlRucS9TMWt1ZWVncUtPaDlodWNKbGVlQ1BP?=
 =?utf-8?B?WnpRdHpKUGYzY25xYXAyOUJDM1JPZlFZTDROQkw3dUtCd2h4Mit0UVl5VGtV?=
 =?utf-8?B?TkFabERoMEdKbWlybDBkZXlDend0Zm15LzlPUXFieWY2NnE4eVRtclV3M3Js?=
 =?utf-8?B?czZUSUdqVWszdnpHMDlKK1pQUU1TQ2hqa1A5QWdrVDNIc2orQWY1RFRIVHBs?=
 =?utf-8?B?dnhlNTN1UE1USktSQUpFR1o5Y2xoUVNaRkJqZklnS3pOOERYNVV2SEgrOTB6?=
 =?utf-8?B?cU1lOXl3Y0xMZkxlMGJoditTbDNCNTBCMVV5eHBENE9tOW1oNThjWWh3L3VW?=
 =?utf-8?B?VXJZQTl0T01xTEtoSXU4a25BYlBSMkYwMFh3cDZmdVUzUW9Qb0tCdU9xR3FS?=
 =?utf-8?B?WHVkZzJ0ZjVxU3M2Y3UvWUVyNUVFQUh4SnRNTVREczZnTExiSVZJZlBqSWE5?=
 =?utf-8?B?VjRrRnJnVFdLODJUZ0JRWGIyYVJEcE5tUWpiTHpHaCtsN0NORzYzdW5hdFov?=
 =?utf-8?B?SmRNMWFLN0FFeStiSVFvWUVldWtkSFF1eW51M3hWMWZpSnVoajRaNDJ0aXBW?=
 =?utf-8?B?aWdkQWxNS3RDaFNrZnpzd1ZpT1NkWC9rTGg4QWVyL0NxMEtmU0RFK05oS0sy?=
 =?utf-8?B?NlN3RGpzWithbE4rbTJhR3ViRWpPMklZMWpnOGZBNkZkbUpjTDRuZ0VIbFJx?=
 =?utf-8?B?R242ZzdGT00yM3IxbGh4QjN3VmM2L0QrOEhIR0JFV01Id3p5VUx3MmxvMW1P?=
 =?utf-8?B?Sy9Wd1p3YmNNblFWUndZT0tUbW9EVS8xejRrT3ZYOWpFR1lOSzRQOVBOY3Nl?=
 =?utf-8?B?bjNUViszWkhHZGR6VmpKSm5TRjlxNFluWnpNZ3BmelF6dmJOWGRRMkh1RFZo?=
 =?utf-8?B?WlUybk5rT0FBKzA1ejUyUFVlQXFlNlFaWWlqZ1FEQVhNRjB2WS96SythQ0Fm?=
 =?utf-8?B?UHpCNTBMbFhjdnhzQVRVQkZJVENYblplWnBsRGdKZnNpdFVKbUJtVHZucUdY?=
 =?utf-8?B?TnZkU2MrVTlNRzVVTlRSYzUwUC9jazJyUUJIbm1Ub0NPaE5wY0xtZGlhMWgv?=
 =?utf-8?B?N1RveGUwMWNTTXJBcmNzVm5RSGc5NFBmTWFMMmo2SmVRbmZtWkRQemEzVC9x?=
 =?utf-8?B?RmVhYTE0S29EQnltbnRpV1FpWUxqdmx0Tnp6dC9TMXVZNmR5ZmxpdGIxdlYw?=
 =?utf-8?B?Qmt2WHRrZlhwNmp3cGRianJ6N0NGVTVqSDZEdUdEb21HUU8xTnZ0VG9Za0p4?=
 =?utf-8?B?OENjZnB0eTAyWVNSZitqSDlWQWtoZXB2aTBQdWx2YWF5Mzh1dHBGVVkrL0ZP?=
 =?utf-8?B?d2FHL1pwbUYyWkNYWkVnbVpQeE9Td1RIRjdVRzEvYnJMQk5wUDgwZUFPeWxq?=
 =?utf-8?B?c2t3bWROaWRYbjg0Rk41ZWhESXpaUFk3RnYwTFVBMGpoa0NrNjdFWHZzMFkr?=
 =?utf-8?B?VVlleUtEdFkycyt5bm9PbWdMRzJzMDNBNjJ4SmZmZERzQS82VFpLVHh3SnJj?=
 =?utf-8?B?WHRnYXJHWS9aUmVjMGg3NFowdm9DSTQxb21WRUxYS3RQT1ZiQThjQU5DRkl4?=
 =?utf-8?Q?CgkS/kkmI/1ypAzGyU?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f67fd7c-428e-4137-8647-08df5a49e5e4
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 01:22:34.5630
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: oUVgil/30iYs5g0kxkGMSoMLNuekqbSmCUHEqSckW8/TgeHQyI2r+Gd3EftM9/19
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8060

QU1EIEdlbmVyYWwNCg0KPi0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+RnJvbTogS29lbmln
LCBDaHJpc3RpYW4gPENocmlzdGlhbi5Lb2VuaWdAYW1kLmNvbT4NCj5TZW50OiBNb25kYXksIERl
Y2VtYmVyIDE0LCAyMDI2IDc6MTYgUE0NCj5UbzogRGVuZywgRW1pbHkgPEVtaWx5LkRlbmdAYW1k
LmNvbT47IGxpbnV4LXBjaUB2Z2VyLmtlcm5lbC5vcmc7IEJqb3JuIEhlbGdhYXMNCj48YmhlbGdh
YXNAZ29vZ2xlLmNvbT4NCj5DYzogRGV1Y2hlciwgQWxleGFuZGVyIDxBbGV4YW5kZXIuRGV1Y2hl
ckBhbWQuY29tPjsgQ2hhbmcsIEhhaUp1bg0KPjxIYWlKdW4uQ2hhbmdAYW1kLmNvbT47IGxpbnV4
LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmcNCj5TdWJqZWN0OiBSZTogW1BBVENIXSBQQ0kvSU9WOiBl
eHBvcnQgcGNpX3ZmX2RyaXZlcnNfYXV0b3Byb2JlKCkNCj4NCj5PbiAxMi8xMS8yNiAwOTo1OSwg
RW1pbHkgRGVuZyB3cm90ZToNCj4+IE1vZHVsYXIgUEYgZHJpdmVycyB0aGF0IGNhbGwgcGNpX2Vu
YWJsZV9zcmlvdigpIG5lZWQgdG8gY2xlYXIgdGhlDQo+PiBwZXItUEYgVkYgZHJpdmVyc19hdXRv
cHJvYmUgZmxhZyBmaXJzdCBzbyBuZXdseSBjcmVhdGVkIFZGcyBhcmUgbm90DQo+PiBib3VuZCBi
eSB0aGUgaG9zdCBkcml2ZXIuIFRoZSBzcmlvdl9kcml2ZXJzX2F1dG9wcm9iZSBzeXNmcyBhdHRy
aWJ1dGUNCj4+IGV4cG9zZXMgdGhlIHNhbWUgZmxhZyB0byB1c2Vyc3BhY2UsIGJ1dCBhbiBpbi1k
cml2ZXIgZW5hYmxlIHBhdGgNCj4+IGNhbm5vdCByZWx5IG9uIHRoYXQgcmFjZS4NCj4+DQo+PiBw
Y2lfdmZfZHJpdmVyc19hdXRvcHJvYmUoKSBhbHJlYWR5IGltcGxlbWVudHMgdGhlIHVwZGF0ZSBm
b3IgYnVpbHQtaW4NCj4+IGNhbGxlcnMuIEV4cG9ydCBpdCBmb3IgbG9hZGFibGUgUEYgZHJpdmVy
cy4NCj4+DQo+PiBTaWduZWQtb2ZmLWJ5OiBFbWlseSBEZW5nIDxFbWlseS5EZW5nQGFtZC5jb20+
DQo+DQo+VGhhdCBpcyBub3QgZXZlbiByZW1vdGVseSBhIHZhbGlkIGp1c3RpZmljYXRpb24gZm9y
IHRoZSBjaGFuZ2UuDQo+DQo+UGxlYXNlIHNlbmQgdGhpcyBvdXQgYXMgcGFydCBvZiB0aGUgcGF0
Y2ggc2V0IHdoaWNoIGFjdHVhbGx5IHN0YXJ0cyB0byBtYWtlIHVzZSBvZiBpdC4NCj4NCj5SZWdh
cmRzLA0KPkNocmlzdGlhbi4NCkknbGwgaW5jbHVkZSB0aGUgcGF0Y2hlcyB0aGF0IHVzZSBpdCBp
biB0aGUgc2FtZSBzZXJpZXMuIFRoYW5rcy4NCg0KRW1pbHkgRGVuZw0KQmVzdCBXaXNoZXMNCg0K
DQo+DQo+PiAtLS0NCj4+ICBkcml2ZXJzL3BjaS9pb3YuYyB8IDEgKw0KPj4gIDEgZmlsZSBjaGFu
Z2VkLCAxIGluc2VydGlvbigrKQ0KPj4NCj4+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BjaS9pb3Yu
YyBiL2RyaXZlcnMvcGNpL2lvdi5jIGluZGV4DQo+PiA5ZDQwOGZiOGFjMjUuLjE0MTMzYWZhN2Qy
MCAxMDA2NDQNCj4+IC0tLSBhL2RyaXZlcnMvcGNpL2lvdi5jDQo+PiArKysgYi9kcml2ZXJzL3Bj
aS9pb3YuYw0KPj4gQEAgLTExMzMsNiArMTEzMyw3IEBAIHZvaWQgcGNpX3ZmX2RyaXZlcnNfYXV0
b3Byb2JlKHN0cnVjdCBwY2lfZGV2ICpkZXYsIGJvb2wNCj5hdXRvX3Byb2JlKQ0KPj4gICAgICBp
ZiAoZGV2LT5pc19waHlzZm4pDQo+PiAgICAgICAgICAgICAgZGV2LT5zcmlvdi0+ZHJpdmVyc19h
dXRvcHJvYmUgPSBhdXRvX3Byb2JlOyAgfQ0KPj4gK0VYUE9SVF9TWU1CT0xfR1BMKHBjaV92Zl9k
cml2ZXJzX2F1dG9wcm9iZSk7DQo+Pg0KPj4gIC8qKg0KPj4gICAqIHBjaV9pb3ZfYnVzX3Jhbmdl
IC0gZmluZCBidXMgcmFuZ2UgdXNlZCBieSBWaXJ0dWFsIEZ1bmN0aW9uDQoNCg==
