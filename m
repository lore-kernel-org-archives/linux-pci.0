Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797481478;
	b=lC1UQC66kXSZG2MvQQ8LgD1GTx8V0BvyOUurlLPzf2qieZjj3+LXF5OOJCsNFC+uNgx6
	 2Lu7xKyNMxH+kLs1+sKB1hDOJ1Ir/Omtgx/7GcDeT2fGDv5jOV6DgGeuxvVZBh/VSDGY1
	 ADN6OHZXN9ZkF/JnKkfJjjFxFmBZemtJkaffxFIOqNDtGPw7nlDmW9FzuP9/LefoTejWV
	 zkDqHZD8dD3j4VwHci6X9EgNeTyT4uZIIIkRdcjeHnUG4PgsexlNNQqfCp/KRus24ro9c
	 wFx4lmEk+2gYBHNhENsq8mDK1qvicTLFMW3PmDIsobhT8ijg9tVBE2gHSE1cfVKkJaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481478;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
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
	bh=ShaenMckfrnJdojPWIpTgFRGTsL3psGx00GZ8W0fGyY=;
	b=YQRtH4bi8xWqrZmxVXKoCqXL5b2/XNF0q9LrWIXEvU5ZvTCtYZjyTPveBc5Z/Yr9g4Ak
	 rf2V+QvCKlb2hzvfcrH6pSwQWRBFmwGigr//lwNTejA/qyIBd51NR/wi8ZzA71XCe2fy8
	 wUbe7G6KsHtJfo0/velm7/4/yVF63PI/pR1j2qssHKdWyngPDhN7ItnAIl8nNsLFqng5q
	 KrgjBm1XhDXcwLGYK6Qqg6WoLgkd2qQ5LL+X/DXvJpAJCm181TNaQt2XnBEtlTrJg00i4
	 8aFotQOzDMVu0phb9kbGqQk/3M/xmeFjWE5CaNI3KLoTn/6XqFB6Jj3siwX1lbGBP3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=live.com;
	spf=pass smtp.mailfrom=live.com;
	dkim=pass header.d=live.com header.i=@live.com header.a=rsa-sha256 header.s=selector1 header.b="f4f/s12M";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.45
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19013045.outbound.protection.outlook.com [52.103.14.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F686606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 04:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F686606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=live.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=live.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=live.com header.i=@live.com header.a=rsa-sha256 header.s=selector1 header.b=f4f/s12M
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XwnuWa7pfA+mJuEQA+8Zi5M3LehDJTQe6kykCMzFWcWCaLp9z7C/ZmVOFbTL5pIll+FhfhP9QhAIKv50Bq+dWeT3zcd1TIKOxb/DhXvbBk1geZpXl488t8oEr7StWge9UMBfeTgxMIMfxmAR8RUthwK8wjThXy3XhclrkRsaBBJPeaB0PEMtlDRZVmz08aU/rXLiYzPqpr5S4937efggCKfQPSVPuRW/CGrFQSYPFQJ9dtG+9+aunOkV+5Y7F8OP3pZexmdgKHINOGFwdX0lujpZwUAKiwH7VtmJPkJZYRJNneDzerXrGI43/tD28GcG/QGfSsmapYuYKWVN19vJGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ShaenMckfrnJdojPWIpTgFRGTsL3psGx00GZ8W0fGyY=;
 b=FBLbxUWxLpoMqAj8E8zevQRHFuB18GZy+Bne/+chikuu1VhvW8QRD4QJ0ydwQYceKOkm5chop1pphQ+anxKEbkVOnxSfYDca+4HFDoAw/ULtFNczEX3INyZ1Duu4rbDllvPCcQS3NUlc7p8v/lDt5y4icvJGum9otjIeWnwiSEq2ub6gAJ2gcIf3TOyskSmnprd/8XXDQMQOi0OOn26WQLFT8kc/f3jxfSnE9c5QzHFWnWBS+3L9Ik1ck1O+wPb61d0mjHVDY2ntPVb2fdefNQEKcDMDJVIuYprFEGdtxtBJ+Rdyr3cxLx5wUTNYF2HW1z75kUmLT/LMQQ0DYZuZsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=live.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ShaenMckfrnJdojPWIpTgFRGTsL3psGx00GZ8W0fGyY=;
 b=f4f/s12Mueyb6IMlWpmqP+/RPKHa51IYKEh3g4ILoux8WxNLNJLZESI7YmKww4aK3haA58NxBMQhTJG4EtyBPforL3eGNdVBJHS3Olj77epWl8KQbmyrJXsbCpJWWCE2Or9qWCHNxJMdEYzrNcjdy6KS+9LqqwGiRBMnyyCMe66IQCu5Kp20a48FRL01DgmZI8wcrJI/tttttfEKtNDzKmyo4e92L73W0RZyGCWzpT5EcR1Mmyt0jvYCT/3W97aluk4f01Qx+OaY969Q37smbW0735o4UyUMqC2twAH4zUo3809ZdPV91koLXQBEXbf2BpKY5I6nIAuo4AHHL13CdQ==
Received: from QR3PR80MB997958.lamprd80.prod.outlook.com
 (2603:10b6:3d0:80::21) by CPUPR80MB7278.lamprd80.prod.outlook.com
 (2603:10d6:103:1fc::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 04:24:34 +0000
Received: from QR3PR80MB997958.lamprd80.prod.outlook.com
 ([fe80::7126:9c3:1913:d7c9]) by QR3PR80MB997958.lamprd80.prod.outlook.com
 ([fe80::7126:9c3:1913:d7c9%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 04:24:34 +0000
From: Bob DeLima <bob.delima@live.com>
To: "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>
Subject: PCI/ASPM: Intel DG2 audio function (8086:4f92) keeps L1 off on an Arc
 A380's upstream link
Thread-Topic: PCI/ASPM: Intel DG2 audio function (8086:4f92) keeps L1 off on
 an Arc A380's upstream link
Thread-Index: AQHdjd5stBA0g5a6GEym85B5z2JCjg==
Date: Thu, 17 Dec 2026 04:24:33 +0000
Message-ID:
 <QR3PR80MB9979588B6F7842C91C43B768A7EA5D2@QR3PR80MB997958.lamprd80.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: QR3PR80MB997958:EE_|CPUPR80MB7278:EE_
x-ms-office365-filtering-correlation-id: 498c1ed2-7e4c-4ff7-f7b1-08df5bf5a728
x-microsoft-antispam:
 BCL:0;ARA:14566002|55001999006|51005399006|25010399006|24021099003|19110799012|8062599012|8060799015|31061999003|15080799012|12121999013|37011999003|40105399003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?XXrgBgfx2Xhrj56Tr7EPDIc12JCvlHyjeFtENvD6gV7PsySH/G6XjuL5AR?=
 =?iso-8859-1?Q?bV1w8GJO7pT4/Di461QkUdSct7W4kCYoxL3aJrcDDfYZLQjK+RxRSnJoT0?=
 =?iso-8859-1?Q?6PvGyFqh0pXNBCLrPhgB6WH88kH8ZKA2DHPADOFyN29yoIHw5XjgCrLjv+?=
 =?iso-8859-1?Q?BMQvlAYjneGev7CdBVG/TW26lwrBeulsT6eYPTJEEMo1rTazwlqMiYuqpf?=
 =?iso-8859-1?Q?COd1NTVUJEdCQQPTIx/SzSmZqc0xYMCj/iTVdIpqyrsU/AdZdDtammzVzX?=
 =?iso-8859-1?Q?C7KIC7rEDiHpufgWjDUTrWymAeDsCAqJKi/HgqlccTBGM8Yp2yYlgVhqCF?=
 =?iso-8859-1?Q?T49319XEkd8paWvGC3pLkTgh63ZYqTIBqE+bcnMgHYxE3wv15RVhEwDhCM?=
 =?iso-8859-1?Q?grhM2uhp/PjR781wKuFclTclb81y+idd9XGJqGjxtcVsoH63jf9dpzTUoj?=
 =?iso-8859-1?Q?OOADRlLsNd9YSUZQrfopVCzwAhpYIrfVvfrMVHfpVuxQ+u7uNAV4noDdRg?=
 =?iso-8859-1?Q?3e5/zkgg7nI4jBVW7Z115ch1BfH+CxCPWdsIPU09bj6y1DFabm6FOm20gt?=
 =?iso-8859-1?Q?7AnyArcLUFef048+R2t/ixFHcO76v35rsiFk1dyygl7+eenELwA1JeQH7t?=
 =?iso-8859-1?Q?2o6ItFovYx1jGB2tqd5BYoTUGAXSNwuFK0b5HWTZbyBs1ANSwVKiabdLba?=
 =?iso-8859-1?Q?d89vEJtTgJ/aRi0R65i1GLvZAYTrIWN4Ym0DWCa5Af4G8PhBDNUu9H7Lk0?=
 =?iso-8859-1?Q?A3W5iZekpZcx2ymlCImfsMBMVqoO4VRAZoYd52svmVDv+OJq6dfTeiILmP?=
 =?iso-8859-1?Q?lD9H/tjaoiQDy3RdwQXbjdg1M8i39A3Sq+GXdJMQjrz//Kr5fdbizaZrYF?=
 =?iso-8859-1?Q?mlBjFuXUYuVtr/uZdJkKP1RqGsehS9UFRzQN1bsh2TjT57obCA2IXXu9WJ?=
 =?iso-8859-1?Q?+YrR+Fx9RIedSdkk3PyAfpHcApnk5yHsU1jkiI2uhq1NShd/CH3x7TZrZl?=
 =?iso-8859-1?Q?RfmDwlF6aV81hIPjZEA6rF30Jmcy3oBAwH4/MYUZ7dJVv5iufd1tCVYso7?=
 =?iso-8859-1?Q?vvCjtzDI/TM6z7AwTQsznZM=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?JMz7uvpBbEfA9oKdhARE0aSGrntmulIZ0A9FwOlne3GAvUb56A3I1V050Z?=
 =?iso-8859-1?Q?0liy6pj5/J+xXOsTgVCuhg0ZUL01ROvCASkStXfo7do2dSYuv3fuWqjLbk?=
 =?iso-8859-1?Q?jiHCKeG+hHsUzwK96yvGKVFPHnPwk65ST6/TBOF4GQWGAcLWidLZF8+3Lc?=
 =?iso-8859-1?Q?DAS7bj60fJNgCOPlbsLbCPhYpu6FszDhLPpsX6ochMW7F9D4quPjQq8Q4f?=
 =?iso-8859-1?Q?Eo/fpJIsutyIodPSWxFFjLsyyTKQP4lhKCynh9gmadxm6sunO7AjfNtQ7B?=
 =?iso-8859-1?Q?pezx9g3sLcV/o4mhadyDRdKVs6NJR4FAY1vp1HmKmx3IRliOj10Xzr7gp6?=
 =?iso-8859-1?Q?xdOFZiU2P3NNNw6ju1cJ3KiaisefnTAwHmRz3mh0NueCz00tSR08JYyHP+?=
 =?iso-8859-1?Q?xilrllKc0ZzPpNLt3hdMXoUEIqbp4XJJr4OB18bvC9+WtA0A8yUAGOVm7T?=
 =?iso-8859-1?Q?RpdzVgKYzZvTFiwQrd1hHZD3s5WYoyNsQvq1jp03q5YR+kME/sWtgHpf5f?=
 =?iso-8859-1?Q?jonLDobui28ZA1Iemp4YtGzaFf00uhsmkglGkVv4lVJoXaXKTKtcoztdY/?=
 =?iso-8859-1?Q?HbVM8lUYdi+FgIL5EFs7ggSDyB6h9p5lSvwvfLJM1rhmhDDe2WVLSCZpeK?=
 =?iso-8859-1?Q?qogb6YhAv3QNhL4SiUPqMZgjsRPBMHarML+VsKBG80OwCzrefttpvdNOf/?=
 =?iso-8859-1?Q?YN6QssrE/KYYITlt2dOa/Duz+XciuGuh0TwsaVEICfl6JJmYCOxM9PQQ78?=
 =?iso-8859-1?Q?O9dZoOU/bs2+w7J8C6tbzqmQycaEAWhtkm4dP6Y36DMGcPJlynNgnoY+vy?=
 =?iso-8859-1?Q?0DGzrhev9C2yZA9xccNvGtMZZepjeqbkzW3p10sI8btoqQlRRlrjVhlu6p?=
 =?iso-8859-1?Q?JhX1HH+3gCo2QF5QFehqEsv75Tp9P4VFMRm56tglUEmPCyJm6i4U4cm3WM?=
 =?iso-8859-1?Q?i4j1pH53fGKo3402C7AMPHOJMn/4ikYAA++hRVg9/CzFZDVI0UxzzmI1pp?=
 =?iso-8859-1?Q?728HHjpVEycUzP9lF4ghUvoqir9uHojPHMPAmP9UYoERuGizelj6bLx5g/?=
 =?iso-8859-1?Q?t4LPQ8o5rTGv9z1J1ulIUAp1EDTY0j+ZKPuHYHHE13WosqxrVeWSzC4dVg?=
 =?iso-8859-1?Q?bT+Mlf23mhSMkNSfvWPwIlQH0Jsr2/WL64xt2ICPRI4QPJ8yWSU9aqGajc?=
 =?iso-8859-1?Q?Z8jODwQ4tXDVSEziX5em/IjAZhs1kUWGCJ4n2uPJWxfBPlMOpqoeJqWtzZ?=
 =?iso-8859-1?Q?qC1rlEIHWUppdlN9bjUl4o/oGNWxtR7eieCx+OB6+J8pZwoAEcnwAVQZ9e?=
 =?iso-8859-1?Q?XOi8RrHaE6wbgfqRt4RN9skTUTGd7m2joGKbc9FAIhM0r4UTOVs2PAyQzS?=
 =?iso-8859-1?Q?cT4HH7Nk7ckRs5CA3HGjyClGorfAmrGIEqwd16X6mXf3pG8BMnzC7dFdxh?=
 =?iso-8859-1?Q?KkLhOtLyL2YJkvsj?=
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
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-665fe.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: QR3PR80MB997958.lamprd80.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 498c1ed2-7e4c-4ff7-f7b1-08df5bf5a728
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 04:24:33.9147
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPUPR80MB7278

Hi,=0A=
=0A=
The "Make Intel DG2 L1 acceptable latency unlimited" quirk covers the=0A=
graphics function of my Arc A380 (8086:56a5) but not its HDMI audio=0A=
function (8086:4f92) behind the same on-card switch. On my system that=0A=
appears to keep ASPM L1 disabled on the link between the CPU root port=0A=
and the card, and the card idles at about 18 W instead of about 0.6 W.=0A=
=0A=
System: Debian 13, kernel 7.3.4+deb13-amd64, Core i7-9700 on an ASUS ROG=0A=
Maximus XI Hero, Arc A380, CONFIG_PCIEASPM_DEFAULT=3Dy, pcie_aspm policy=0A=
set to powersave at runtime.=0A=
=0A=
Topology (L1 exit latency from LnkCap):=0A=
00:01.0 Root Port [8086:1901] =A0 =A0 =A0 =A0 =A0L1 <8us =A0 ASPM Disabled=
=0A=
=A001:00.0 Switch Upstream [8086:4fa1] =A0 L1 <64us =A0ASPM Disabled=0A=
=A0 02:01.0 Switch Downstream [8086:4fa4] -> 03:00.0 DG2 [Arc A380] [8086:5=
6a5] =A0 L1 Enabled=0A=
=A0 02:04.0 Switch Downstream [8086:4fa4] -> 04:00.0 DG2 Audio [8086:4f92] =
=A0 =A0 =A0 =A0L1 Enabled=0A=
=0A=
Boot log has the quirk firing for the GPU function only:=0A=
=A0 pci 0000:03:00.0: ASPM: overriding L1 acceptable latency from 0x0 to 0x=
7=0A=
04:00.0 reports DevCap "Latency L0s <4us, L1 <64us". As I read=0A=
pcie_aspm_check_latency(), the root-port link then needs=0A=
64us (01:00.0 exit latency) + 1us (switch hop) > 64us, so L1 is cleared=0A=
on that link. This is an inference from reading the code; I have not=0A=
traced it on a debug kernel.=0A=
=0A=
Workaround: setting Link Control ASPM L1 by hand with setpci on 00:01.0=0A=
and 01:00.0 drops idle power from 18.05 W to 0.57 W (card power sensor,=0A=
read via qmassa). Under a video encode (video engine ~75% busy) power is=0A=
about 27 W and returns to about 0.6 W within ~10 s after the job ends.=0A=
No AER or driver messages, and the AER status on 01:00.0 stayed clear.=0A=
=0A=
Not tested: whether the audio function actually tolerates the longer wake=
=0A=
latency (no display is attached, so HDMI audio is unused here).=0A=
=0A=
Would you accept adding the DG2 audio device IDs (4f92 is the one I can=0A=
see; I have not checked the others) to the same quirk, or is there a=0A=
better way to handle this? Happy to test patches. I can send full=0A=
lspci -vvv output if useful.=0A=
=0A=
Thanks,=0A=
Bob Delima=
