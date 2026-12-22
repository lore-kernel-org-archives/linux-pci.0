Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.123
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797953299;
	b=FoZkHHFl9+fBBQgpuCRhSXjI/DcTXQlz6M5e9PW8yO2UD+w+a+Qdg3W75KZic3/4z9lA
	 /yDzWF9DAmDfFArZXxcujsWYoqA2MmEDvMZR/2XGPTgdwpBxzNcmjVdp2Ne0AhSA3pqoY
	 bEvJFOBuiWrSVufOWfXRQctPDYEOD1Fh2ltHAnSIgbmyNjgOe7taLNM/JlpkxXyAKDIMn
	 +M7VFKEJU931S5Wak+q2dTKHa8SXrepD1F/eaMy+yo3Ie2MCFCu0azRwRLMajmQTzz5uf
	 WtoEvvZF05a8Pl+3yggMePsvBcimrC2SEIlyMf5zuuTbXbne5X5vU572sCMFC73JVwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953299;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=Eb3QQu2wndYqUY94QF0MWZigq8q3yn8ePB0e5u0NYMY=;
	b=ggdtWV9jy1QBdm94AcRZ3siE3suQ26m6UsddbGFbZSoBZfzuc/+pGJ8Qm5Pz3+8Dr/Lf
	 XoqbHd9QM6fkcZcfGjg1e3bJ7i0kMFHz4C0QXU0FhRzurfFjlW7B3Lnc/L8XxlB0lRmjJ
	 4kUuXyEr7Og7l5jliTAvTyyqB7icnp5dWII+L4cOg5KvqFiiAxuejHPOEEuM2d4l9kD9b
	 ZvQvnIafu6iTNH6nlsVYAw7yNiZVW6vJmq2ynxW1OAHFEAf/DlgfLJTSlpr1Al2DNU0p/
	 cI2ZZYmtYKFiBl1HjDq3yZEDE7KK8qe75Tw8n0IIAwmgZF2acHzgWRMhIjLeN6nlO1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=fGhNupoW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.123
Received: from LO2P265CU024.outbound.protection.outlook.com (mail-uksouthazon11021123.outbound.protection.outlook.com [52.101.95.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3369606A337;
	Tue, 22 Dec 2026 15:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3369606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=fGhNupoW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IikQgZqEpcH4WR6XnbNH/cVgqvoAHTf2XN3sjQB+ntF40sfkE3djMtKX3Z+giiNpkrbRRrqW1A96+PzayXYaJRORklwUF+Goy1F55seuSEClerarPuqlwLKTlIew/Uvt2GsMkXdS8nj10znUGCHKI1VefeoexE+WtlLEv5r/2Ks2wbEhAfi2D80OrE5ZCK2C3bUgi/t+cm2z1tFZVbYxRjqDDygcVdb/mXJBQ9jsIvDhoAnNG8q7ptBezO9f0C1/nxdFivNoQNn+wre7QbuRx2H/4Sbxk1COvTLT6+qOxJTAAmEKA8j8qEGjdWMQp+Z7Vsgip+HLba6L2Aq7DKHB7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Eb3QQu2wndYqUY94QF0MWZigq8q3yn8ePB0e5u0NYMY=;
 b=Zr5Y5lT7T/T8e6KFjNTuSXDprQyqzK8OqSWnVZ/PQtRsQc4UI34BBjxwNX8+yrO1DLIxj3XTGp0I9xulFe4Mj6okuOuK2//YB0UeioYT8aSe446oIh0oVtKL5vpm2F5hj+kRXHwRcdk/riM4P78WsSiJ/w3gKqR19BN4TK92+jLuzzhX2h88f+Ev+bX848m1dAVUpJUcl8Aat+udTZDbA3D5k6I04j5sPtGFFGW13LSyzgWaWc0SmCeZz0sqv4vDob5DHR7GG32CPh2W8FwM0sNLkDOcNC2tMAEL8p7I9He2gWR96ah8pxw2Q+k9VDAVwpLWoUVDMNi1mcQ2KwUk8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Eb3QQu2wndYqUY94QF0MWZigq8q3yn8ePB0e5u0NYMY=;
 b=fGhNupoWtRVGaFSfBWxOuW85xYsTvU1bqoEhGDR1eTaq/8A/WlgwCPW251vyvErH9p+CTyRK1/zQ1nXrW6p7O+5QTUgX4TCj1ZA4FtGsJfmW2wdpmAp3ZdZmbSUL2WnVVXBoMEILaHlGALwxnnvMUHBH7mrZKWa4+zZNCvY0Ue4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CW1P265MB8736.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:27a::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 15:28:14 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 15:28:14 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 15:28:13 +0000
Message-Id: <DNRD9076JC0N.1DFUPOAXE522C@garyguo.net>
Cc: <linux-pci@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] rust: pci: restore the adapter's remove callback
From: "Gary Guo" <gary@garyguo.net>
To: "Danilo Krummrich" <dakr@kernel.org>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <ojeda@kernel.org>, <boqun@kernel.org>,
 <gary@garyguo.net>, <bjorn3_gh@protonmail.com>, <lossin@kernel.org>,
 <a.hindborg@kernel.org>, <aliceryhl@google.com>, <tmgross@umich.edu>,
 <daniel.almeida@collabora.com>, <tamird@kernel.org>, <acourbot@nvidia.com>,
 <work@onurozkan.dev>
X-Mailer: aerc 0.22.0
References: <20261220174130.1567383-1-dakr@kernel.org>
In-Reply-To: <20261220174130.1567383-1-dakr@kernel.org>
X-ClientProxiedBy: LO4P123CA0061.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:153::12) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CW1P265MB8736:EE_
X-MS-Office365-Filtering-Correlation-Id: 754fe5d4-1a5b-4861-0fd9-08df604031c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|23010399003|1800799024|7416014|376014|56012099006|921020|22082099003|18002099003|261028144727099003|261009223027099003|261022105027099003|261021121427099003|261102123227099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	OnoBzmku8/WL8x+8LW5NjyjWpy6aXi6eSyrsGYfhiYzKlP/pk7U+BdWSBMXLLSq9mqCCfx1pcSqbiF/R9QIUEYGAmd7/aARO39Akvcs56ZtZnxfRaJR8c8x0w81DM43gNnBZJu+uVDFVAI3aljA9BSwx1zeRPaj0ZiXhByX1lTFVWrtxo2zthQ4p3TPSgAYqy0Az3zRMaGLZ0vAxduYRMD+rpJ1a5XRtlvTsI0LNCbnc4YAOuh17d2k1uHfcdosLzaCTrq8r272uKK/PQgAM/41t6YNVQH8dEAXtDpA8qAUEezQmWWv3SYL68f72C6WZlsSmR90zQy55C2STfdDliqunOrhVh+hMnbnTVSPgj4reAeneezAw5aHZas1HQqyLm/TZhqU4WaJj6ehOJkgcHkCXXGcBLHv+uOr/UNEqGq6tBU2Y7iC/P0arp69ir517zGc/aJgOhsb9/QY7ypw1hXO/b4y6Lr94pauLGMlI/EeRxJAVNBpZ0/UkkQvs7N6xLmbonrxHBOsgv97AfPXYgTcJEexGxtF0wDHAnQ0J/h71eiGOO861nOQpcTzT5iWhIagQywEiozsAZbjm/V7pil3L9fX4vj7MhGEBSsOXZd50tXdtq2Tb1WTktSG+ovbJC/FCrMpyAlsf21Okqi07GMsGNxdBID7mU6DCq69rNlPyx9/DS0k9wGIY6o7MNMKap0SmgnFlaaeGK15ROtChaw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(921020)(22082099003)(18002099003)(261028144727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZzFreFBTeDN4L2dkdnlvQkh0bVdMWlhxZWpDZ0FnWm1CZWo5Y0wwSkhQZVFB?=
 =?utf-8?B?ZFJuOVJ6NDQya2dneHY0TGZ2OTZYOGdkYjBpZHppaU9CYi9ndWEybEZONURM?=
 =?utf-8?B?KzNCRklzNHA0S2NFSGRWdzJ5NDd6aFoyUmxYTTdBRXZyVG14YzhXaHdPKzZ6?=
 =?utf-8?B?TG9iNGg5akJzeDRlR3JybVduYzlFYmlmK1pYMjhYLzc5aS9iaWdYN3phazho?=
 =?utf-8?B?MU9jRFhxbHJmemhLdGF3RmxBMTRxNk8rYi80cGsxZVhwRWpEYWJEdWpOMEY0?=
 =?utf-8?B?UXYvcUJFYmo4ZllEVjFjVGxRbFEwWFU5eVc2U29mZVJZaVdSOUN6TkhYK0lP?=
 =?utf-8?B?TUtWZEZFSmd6ZE80djNBaGlrenhaUmVsUStwcEx3dmttNFByRExqTG92Umwz?=
 =?utf-8?B?TEdzVG13MXhSTHVGakliZEwzNTZzTGlLSVBhSGlBREFyWkRVcklMakRyNTBU?=
 =?utf-8?B?ekVOSkwrYWJ3TGFiRGJqRTVFSVJ3dzJJR1dlWGExQUlKNnBYRDBqWnNBN1Bx?=
 =?utf-8?B?WTZ0TkE0TEtTOVR1VkliUDRsa3VqaDA5RnBBYzMydzE3RnViMXVMMUk5TGRr?=
 =?utf-8?B?a3N1cWtrVndRSlo0UEZDYitjbThOS0p3N1BtcEVncC9qY09rQnRHUjh4U1NG?=
 =?utf-8?B?cTZXeFZCU3AvRXFPTW41T0Z4YWtpeFBLakcrY2dPMWQ1OUFLSDB5Zms4em1Y?=
 =?utf-8?B?dEo4VHdETWhidkdzTGNXZU15VVRPQ2RzbVZXc09RZGtTUXIwdWM2bXdDbUpE?=
 =?utf-8?B?ZWpSV2UrSmNzNkM4SVNzWGxDY1dXc0wxSXA3V1hXNldTSjdqVWYwcWpBQ3kr?=
 =?utf-8?B?MHpHeDZoMzBjdXFLQnJrR0x0cC8rb0Y2bHo3SHRodEVqKzFva1BtK2F1aS9Z?=
 =?utf-8?B?elZYbkpWbE1SWEVsY0c0bTF5d0hxcDZrV040TzdKRzBSQlJRV0twRnhsRnE4?=
 =?utf-8?B?MnAvN05OYXVqZTZ6QUpFYnE4S3VzTlVqTmwwMFJNSHpqckZkNzdIN2NQWVN0?=
 =?utf-8?B?NFpyY1p5cXdSeU56Rm1xN3BNSTd3ZEljcmsvdVJxckNnbkhJUjI4dXM2dEYw?=
 =?utf-8?B?eXpKc0hJcE5HTGp6VlJXWjM0QWZaRmpjUzhEcWxqenJDMmZ0S2ZHSm5MdWVG?=
 =?utf-8?B?dGlDWGxnWHN0eGZTSklmVi9KeU5wOWJGbEw1NnRrNEt3MWtSSU1TcFN1Z0po?=
 =?utf-8?B?WU1qdVFhT09xMjJFQlFNS0tySHM0ZVN2TkoxSi95SlFQSmlNNkp2UkxEYW9k?=
 =?utf-8?B?YVVCdW5mUFFKOHJXQk93MWtXNU1vL3FqOEZOUGd5dEZpZ1VKTmtKUkNHN2Y5?=
 =?utf-8?B?alpTa1pJSXRyY2tNcEtyU29VRDBocWV1L3lYWFJISUQvdm5PdmRsQ0xWanYw?=
 =?utf-8?B?OCt0c2tOc3VIa3FYUnZ4aWQ3ZmN0UFgrL09vSEg3bFJMVTdtcjJaNDQzcVQz?=
 =?utf-8?B?MWM3czFrK3hxV2RGS01QMytYWW1sS3l0dG4wOHNtRkppMGRxTXRCN003R2d1?=
 =?utf-8?B?VjhIMmN6UUJ0YWJMN21EcnhWRlJRY2pDMkpPMTBMWXpTZVhjaTVGcjJHQytu?=
 =?utf-8?B?QnRSNFF1bVB0MnNYZkxhL09OSE44OVZvc1Y1dmtSV3dqSVVLUTdiNG1sY1p5?=
 =?utf-8?B?cjg4Y0czek5tSnBnRTdZdE1UOTZxWkFCRG5rME1vaUFpRnd5MlNrZTJiUVpN?=
 =?utf-8?B?a0l2S2NzZCt1Rys5VlllZmNDQ3ZLTkxMUEZnQmc3Q05uQ3EzQjcxYkdHd1d0?=
 =?utf-8?B?bHRRelFXR1ZJcDZ4dE05aXR4WWJxM3h5U3VpSEx2L0tEeU5JZ2pEbWlBazR0?=
 =?utf-8?B?QW02TDMyZHZ6S2tacTdJbnBsQWY3ZkErbWFlenpVUmtTQTV4a3AyaE1JdDl2?=
 =?utf-8?B?aWtTZXcvZjJlYkJLc1VNVktYMVZwWlJpZjFYKzE1Y0hxRFFhUWc3VktmWnhh?=
 =?utf-8?B?RXBiS0FBbHBROXBxaUZjb1kyK1ZpbjRoUUpJbjRRWU0vUmxMMDhrbHUxNUVI?=
 =?utf-8?B?ZVJQKzBmbHc1OUEwazZwYWs4WFRxRTd6VGhha0JUWVh0VFhTRkY4K2Jjd0Vu?=
 =?utf-8?B?L2dQOGczUmh6dTJGaGJWbkpsTkJKZEVWTGFVMEluRkFxckNvU3dIWnpnVnJE?=
 =?utf-8?B?ZzRmRXJKMnQ3UWl2eXRSMG0rMXY2V0FvTUcrcWRINkcxVG42Q1pyQks5NlVG?=
 =?utf-8?B?WmhDS1hEL0w2RVJCRzFFbkdGMDNQUG5aTnpaU3RsMnVhZnM3WkdleWFoNEZI?=
 =?utf-8?B?eGlBbGcvNHFFUCtRSTN4S3gwN1lVcEtsQ1VyNEI5VUVRSTdtSEVha1l4ekR2?=
 =?utf-8?B?YWlDaTMxOTY4WDVoZnNxcEVNRENjb2tRNnIxa0wrVU1yRVE3UVNtZz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 754fe5d4-1a5b-4861-0fd9-08df604031c2
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 15:28:14.0412
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WhEnQhBHJ7eC9L93gDpln+h5qndp+pR7s0eWl75DQYl5xtFhT5mbZ6Mu9IYUzfu4OIwA0fXMK9yhm+3Jo3L4fA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CW1P265MB8736

On Sun Dec 20, 2026 at 5:41 PM GMT, Danilo Krummrich wrote:
> Removing pci::Driver::unbind() also accidentally removed the code added
> by commit 5120ea00f3f7 ("rust: pci: drop driver data before remove
> returns").
>
> Restore the adapter's remove callback to obtain and drop the driver's
> device private data early.

It looks like you need this for serdev too. I am building linux-next today =
and
get a warning=20

    warning: associated function `remove_callback` is never used
       --> rust/kernel/serdev.rs:174:19
        |
    126 | impl<T: Driver> Adapter<T> {
        | -------------------------- associated function in this implementa=
tion
    ...
    174 |     extern "C" fn remove_callback(sdev: *mut bindings::serdev_dev=
ice) {
        |                   ^^^^^^^^^^^^^^^
        |
        =3D note: `#[warn(dead_code)]` on by default

and the the remove_callback `serdev_device_pause_rx`, which looks needed.

Best,
Gary

>
> Fixes: 9e6b9ff01bf6 ("rust: pci: remove the unbind() callback")
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>
> ---
>  rust/kernel/pci.rs | 24 ++++++++++++++++++++++++
>  1 file changed, 24 insertions(+)
>

