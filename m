Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.101.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451720;
	b=pDosyD7uQ/3g2uEAAFJBcimy+QGnPm8TVXWLChVUvfB5rjm1WCRwk3u2tAwUL0JbgZWC
	 +qFKXufDEmol3TuG9bSy9uvJvDv19F0vLyToVgqOsTisysPNra5XCFEMrAmPDxvwf5zpO
	 aL6t+m6nuuEvwsZKvE3tnia5xZoiJF9+zkDdq9UeWxKGR20i4uH/qyWNOBJRDIaOZPM11
	 vW0gpCkeynLl96PT9c19NhEsqf+YA479Opv9EDy8Fzz0Latx5mBN3w+lSeKJV32P9GPwn
	 8k9pjwbRPOZQ0Typ5EPfnX/uoo8pvOeWslFm9JrYSWPGmMVsg/P04L1bbfJUcQDuApg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451720;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=VJEiQG6qqOmfpvPFAGCoL8NlZDy75FFRbrngj8oT8Tg=;
	b=AJ/uEQ7X4YhReyhW59RKWxYX5CzoH6FkJOsR4pCLvEEXFRp8DkktwvynLRQ7aYb17TEM
	 xV2ZMbkUmu2DHW4A2PptGqmAGpcikf37u4sGg7husmb3KsL9rhLN9UmVuFpsphRUQHXc8
	 fp9MU/3eLWJ0cCfXUMoCer1pzFKjjJWAdrymcHg4Z6JoL8TtkyN46VjfIjLVEZ44BbHzX
	 NyNxZaRRr+tgpmDEtCf/vCum+XRmg2Z9ERleMgbHWCbqtOz4uys71WFc/10g/6EbN+pS/
	 PdV8tbY8clBqAuAyhKkG3PsFop6+DEijf2jtBks9McWDT8CiCdrp8XhCoQ8bQFuSnOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b="ixr/Szj9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.101.84
Received: from CWXP265CU010.outbound.protection.outlook.com (mail-ukwestazon11022084.outbound.protection.outlook.com [52.101.101.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9383606A68D;
	Wed, 16 Dec 2026 20:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9383606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=ixr/Szj9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S/XegPsh/PxDGh2uU8sHW4BmCMMqlaQRpEOPxW6rOxSXI7KRenECy1mkigXf4tE2epibr6cys8xvU6caEBWQAGr/DH2cpyLe12Fvo0c1qeawTkx2rBohL/D1uipeDiHlud0RCuPCYxdQDRg9vV4lW+iVQlNOj7y9Mw8fIeDnooIwbX49mesXrBQ9D32jhNXsUrU948wHIwgNnhDUh9Er/nzTBJSzIHjvjGhu9hhjybovue9y8cQsfFdZ7T/b9T6coDJ+U7v/t0mctv8NxR0NexRxYcYYj6/zvhMbYqzKsqc+oql5G24S1BAqM0HNKjZkm/VcV6jqojpZ7Xb/X8lcNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VJEiQG6qqOmfpvPFAGCoL8NlZDy75FFRbrngj8oT8Tg=;
 b=E1hc4xYqp7lSCNhaoBRgpC3oisSx1vGI9lm4zx70rcOnljoYjOQPgFQsok1xXAvHG6gDoAjZrLNpKBW/qqYEdt0OhZlpjwbdb0lf3AWcwGNiCVyEmfD7AFygiK5v9C5yCX3qLQ/Qba05lgxnOPdk6gv876/n+auzTzGBHwyZTc2R2gnZYVKbYHIUfs8NCV/RVVgN/cYdMCLf2mxwMNgwhwpgxuW8v3WJtYPGqWrAdN5/iXTLN0dOhcRlZAUGKGKrhsTYjmuOI/InFdFkTmAUvkRBek++T00nIaRa3WwstLQkFfmSwzmUKostvP3N3DAthp+qUW9u1HoFqa1Pp8VrzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VJEiQG6qqOmfpvPFAGCoL8NlZDy75FFRbrngj8oT8Tg=;
 b=ixr/Szj95N64LkrRioRjq17QEkbMjTCYA/kukTx+YGQx6KTKgHMxBUlTxTEB/QkfnU+uQ3u4fhOMz807C3NhRd1+MkMijTuByR+2V+ndf2lwmyds/CNtD+3RKyplQ/Fmytm7hcPcwrxcbr5KOLYJ36WI7wr/k9K+A/BeQMLwf9s=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CWLP265MB3347.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:e4::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 20:08:33 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:08:33 +0000
From: Gary Guo <gary@garyguo.net>
To: Igor Korotin <igor.korotin@linux.dev>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Bjorn Helgaas <bhelgaas@google.com>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Michal Wilczynski <m.wilczynski@samsung.com>,
	Markus Probst <markus.probst@posteo.de>
Cc: rust-for-linux@vger.kernel.org,
	linux-pci@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-pwm@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: [PATCH] rust: doc: fix incorrect rustdoc indentation
Date: Wed, 16 Dec 2026 20:08:03 +0000
Message-ID: <20261216200806.1110049-1-gary@garyguo.net>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P123CA0093.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:191::8) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CWLP265MB3347:EE_
X-MS-Office365-Filtering-Correlation-Id: 003db3f9-2669-42b1-c7fc-08df5bb05c1c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|1800799024|366016|7416014|376014|56012099006|3023799007|921020|18002099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261102130727099003|261009221227099003|261009223327099003|261102123227099003|261009223027099003|261009221727099003|261009220027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	RWI9M6TG/csGVhIhBIUk2n3NZJWlanI48Zj5lOJo9LwRT1xoTsv0sEuRM7rA8cmxJQyqcVY6C/CdE9cCXhbPYB0dbCFpFWNFqZjrhfLkGNTwGu5Krz80fKkZVZGHjfwBRZGovB3ijyeBflcrZSRIF5XXkTIdpdCMR2C3KtqcsvWxU/reAv44fxE5eVOTLlEfe7P0yxeECW3bHSMZoDEadcGx7565ibiimC2vpmdY0XpeQL8QuQ2y2RfSjWEALPuh7YrwhKMhcTkH57+hoc8JHektU70R8pEmIWDDzTV8gN4QntSXqxN16+HZfsnpnwIEVhIxP1bY7GhlytgvR4TGvx1JDIgeygkP5usJJcyeU/qV7A+xdQaQkhJ/obRYJxZ667Gu3La+bowQNrgyCsmhTEZmmmZ7Jrg2BhfpfhDNOSCDOpEaBHuZkFUPy7mTMFtLEMhBimDFCjxI7aw897OQkBvcYX649ofruHUuCc3pMpC4IDBlGEuQDZxnBD7NBb91MKBFYpZuOlnT/KpKu6DlP+PrRmYGR7kcQ00YDyByt0d0k7n8GbvPSpz+wJNxt/9It8Lg7j6pdXSJdMFJonJ58fbdOPFon+MF9R0+SKDA2qrBh1Ytt50IWaZmMdWNflELk1ZKP/E2KE9AGgiCpsZP2eu6vj5UAA4NHwzPOSirWCmBpnY+YprbyYjjFgXk2F03QwV3rkCkpOotd+e8Dnu82A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(1800799024)(366016)(7416014)(376014)(56012099006)(3023799007)(921020)(18002099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102130727099003)(261009221227099003)(261009223327099003)(261102123227099003)(261009223027099003)(261009221727099003)(261009220027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1FDM1wJo2t7hSEIp1HyBvPrnz3ymvppbINT9gSxJuGg7/nRUs5s6prVOUxp/?=
 =?us-ascii?Q?MF5DwGCUhQd0Z2ewT7MSIbL6cVn5c9uyUOS8aQBg+eZoL83U8zlVFq7lsji3?=
 =?us-ascii?Q?1WGna7iQwgGcCoJ/EM8b5O56xo8Kzo8XJLOCXNmltspKPBGBSnaWmV322OdY?=
 =?us-ascii?Q?VmRBlxq6gHoPGD0Hz6Glgnp969LJbQxuusSG5Z3c2ybRx/LiZYAzzavu2Ues?=
 =?us-ascii?Q?Rw58oSODSup1O0VPJHXBAJaaD/EfNr4P05e0DmJkdbyYGtNW7mI71DJ1KA1O?=
 =?us-ascii?Q?4P2wcHfu/QzPCxjzfdkZB0p08Ihwmvn61+ZSwYMx3nXQv7LRazU/HCPnE3NE?=
 =?us-ascii?Q?48+FiJhIggqPNjP/yTtmOVF8zRudZ6h/rOrj+VrM7EcytlS0acRhuSdOq6ql?=
 =?us-ascii?Q?sZvO+7fS8a4QxqoR6VOI8znIPRe3xqS1vQocp8Z9YiDWq7cVuAU0PbePSmWP?=
 =?us-ascii?Q?rmtaqDk+vMqK6R+tFPboMzQRWf69KbYiXPWZwzXjuOybhBG6tVtEgKAfJqJm?=
 =?us-ascii?Q?Ex2k0ZFmqm9WS38kOC+jfC11RZwBDM1kFYyoQZFng9v5TEUoxppCEWZfL1az?=
 =?us-ascii?Q?n4nacBARlFnRRxetZFwaX2QvNBzTKGHz1mSKs5lCAob1XrJcFT0LlHIzzxIa?=
 =?us-ascii?Q?+z3fqMgPwNfkiCE3ltIlbznYVJM/ttcILIebF9Q08aG1jhyXvY9EiqwkhmrD?=
 =?us-ascii?Q?KhUz3B1F0PoUEcTdOeD7I0XTDmWjOARgzw8V0uyuVvp4fN4AfvgN4Eax8Lqb?=
 =?us-ascii?Q?r41r4GcY+ysTKksX/TFKPmhLeeajeqe2k5kd43BSQ/CHEbSwww0ZNFJDCVSv?=
 =?us-ascii?Q?KQE5NpbcQfOLrtdmR/P32rZPDAWo//NOWMwchtKAW4no0DsrIQAl2QfZpTMx?=
 =?us-ascii?Q?6BO5BFuX06bqCCG6JBRC+fM58Ok0C90Xr68MKm7zI2JjRz9gIIjq0gSc54rh?=
 =?us-ascii?Q?H+EsClDKdnC8/tasdb7u4uiA5I6AWz9Q8H/2P3zM91FEk19nyt+NmZgMkhp8?=
 =?us-ascii?Q?DiUOSRVuhy+Yxmr7gyTQyXKXyJ73dfwMCLIoKf5B8cWDvprcmPJQ0LS+cVSB?=
 =?us-ascii?Q?rj/GtUPd1iDgYcTm2cQ7ngoeATgD2oRpwbe5wpD8svue66oMAIryJoJZc+Ro?=
 =?us-ascii?Q?3fOB+AzxGywiwSSFqwkYMI2p1I9zoI3omdXr10cL+FHsjosldffdOpkKVFWb?=
 =?us-ascii?Q?wHa8epn2YDOrOFcFqI787TZMOcUfcMr4mdYP3SgoTyqdvJ4zdxK1fRtbLGdo?=
 =?us-ascii?Q?hfIyOe9Xn9088HsLT3nNDuaAi5BSiADusOmfsZfkPkDP3q/woN2F5oc2CGWZ?=
 =?us-ascii?Q?0jNnCIbJ6EQfdd2NegXSeQ8q2VgvrGSbNMiKbKbvMSVKva/vTgoyoLJ+cFg9?=
 =?us-ascii?Q?9PBVEwNv8YImMuU36cOyKRSNRh+GB43r/tzPy/Q3XSOKZWri3MFqDdupppK7?=
 =?us-ascii?Q?oQF57R5u2I6gPDxglxLUzR3k++j2WjhmwTZaNlQONN3UW1TxzzbpN6iSXRo+?=
 =?us-ascii?Q?84ZKrrLOMgmovBvsGmVcS6nyStRtl/X9vfgvw20MDKiVEbT4VH638GA5nPRD?=
 =?us-ascii?Q?WH82Cprpy3/P0SH5OKu1V0Ae2rE9Ab9nSrPXwRhRaTj0k+NoPIjeGyeYJ6a9?=
 =?us-ascii?Q?h71a1pafkPGgKfYVx1wE+a72QApFwZHD5t3VKeb4aBKKrO+h7MkH6BYqYj6v?=
 =?us-ascii?Q?kuzLUMAfwv6jBnMbRZSf8+8ggMToluRq5hYM5MSVAqvoc8RO8CJ8i3t7/NTG?=
 =?us-ascii?Q?rQ2Jim/sag=3D=3D?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 003db3f9-2669-42b1-c7fc-08df5bb05c1c
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:08:32.9892
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ytK2oLNtBarll76OXtoNF8KY9GSPTQiDASbbVOixdMApmVxqGP5m0jiUVNH9/SEiY/xM/x/eCT04DES8hdkKkg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWLP265MB3347

Rustdoc strips shared common indentation from code blocks. These code
blocks have a "///```" instead of "/// ```", causing the common indentation
to be zero and thus the leading space of code block is not stripped. As a
result, the rendered docs have a spurious leading space. Fix it by adding
the missing space.

Signed-off-by: Gary Guo <gary@garyguo.net>
---
I leave this as a single commit as they look like copy-pasted from a
single place, and trivial enough to be taken via rust tree or
driver-core tree. I can split this up if people prefer.
---
 rust/kernel/i2c.rs      | 4 ++--
 rust/kernel/pci.rs      | 8 ++++----
 rust/kernel/platform.rs | 4 ++--
 rust/kernel/pwm.rs      | 4 ++--
 rust/kernel/serdev.rs   | 4 ++--
 rust/kernel/usb.rs      | 4 ++--
 6 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/rust/kernel/i2c.rs b/rust/kernel/i2c.rs
index b4ff25c830fc..d2ada16192bc 100644
--- a/rust/kernel/i2c.rs
+++ b/rust/kernel/i2c.rs
@@ -252,7 +252,7 @@ macro_rules! module_i2c_driver {
 ///
 /// # Example
 ///
-///```
+/// ```
 /// # use kernel::{acpi, bindings, device::Core, i2c, of};
 ///
 /// struct MyDriver;
@@ -301,7 +301,7 @@ macro_rules! module_i2c_driver {
 ///     ) {
 ///     }
 /// }
-///```
+/// ```
 pub trait Driver {
     /// The type holding information about each device id supported by the driver.
     // TODO: Use `associated_type_defaults` once stabilized:
diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
index 769d01d23429..3ef12e227cdc 100644
--- a/rust/kernel/pci.rs
+++ b/rust/kernel/pci.rs
@@ -155,7 +155,7 @@ extern "C" fn remove_callback(pdev: *mut bindings::pci_dev) {
 ///
 /// # Examples
 ///
-///```ignore
+/// ```ignore
 /// kernel::module_pci_driver! {
 ///     type: MyDriver,
 ///     name: "Module name",
@@ -163,7 +163,7 @@ extern "C" fn remove_callback(pdev: *mut bindings::pci_dev) {
 ///     description: "Description",
 ///     license: "GPL v2",
 /// }
-///```
+/// ```
 #[macro_export]
 macro_rules! module_pci_driver {
 ($($f:tt)*) => {
@@ -265,7 +265,7 @@ macro_rules! pci_device_table {
 ///
 /// # Examples
 ///
-///```
+/// ```
 /// # use kernel::{bindings, device::Core, pci};
 ///
 /// struct MyDriver;
@@ -293,7 +293,7 @@ macro_rules! pci_device_table {
 ///         Err(ENODEV)
 ///     }
 /// }
-///```
+/// ```
 /// Drivers must implement this trait in order to get a PCI driver registered. Please refer to the
 /// `Adapter` documentation for an example.
 pub trait Driver {
diff --git a/rust/kernel/platform.rs b/rust/kernel/platform.rs
index ac0a012ae1bb..34da8efc5f5f 100644
--- a/rust/kernel/platform.rs
+++ b/rust/kernel/platform.rs
@@ -165,7 +165,7 @@ macro_rules! module_platform_driver {
 ///
 /// # Examples
 ///
-///```
+/// ```
 /// # use kernel::{
 /// #     acpi,
 /// #     bindings,
@@ -204,7 +204,7 @@ macro_rules! module_platform_driver {
 ///         Err(ENODEV)
 ///     }
 /// }
-///```
+/// ```
 pub trait Driver {
     /// The type holding driver private data about each device id supported by the driver.
     // TODO: Use associated_type_defaults once stabilized:
diff --git a/rust/kernel/pwm.rs b/rust/kernel/pwm.rs
index 8aa47304bec3..684deb68b33e 100644
--- a/rust/kernel/pwm.rs
+++ b/rust/kernel/pwm.rs
@@ -719,7 +719,7 @@ fn drop(&mut self) {
 ///
 /// # Examples
 ///
-///```ignore
+/// ```ignore
 /// kernel::module_pwm_platform_driver! {
 ///     type: MyDriver,
 ///     name: "Module name",
@@ -727,7 +727,7 @@ fn drop(&mut self) {
 ///     description: "Description",
 ///     license: "GPL v2",
 /// }
-///```
+/// ```
 #[macro_export]
 macro_rules! module_pwm_platform_driver {
     ($($user_args:tt)*) => {
diff --git a/rust/kernel/serdev.rs b/rust/kernel/serdev.rs
index 17ca504b7f8d..ec7d5cdbe9d7 100644
--- a/rust/kernel/serdev.rs
+++ b/rust/kernel/serdev.rs
@@ -307,7 +307,7 @@ macro_rules! module_serdev_device_driver {
 ///
 /// # Examples
 ///
-///```
+/// ```
 /// # use kernel::{
 ///     acpi,
 ///     bindings,
@@ -353,7 +353,7 @@ macro_rules! module_serdev_device_driver {
 ///         Ok(MyDriver)
 ///     }
 /// }
-///```
+/// ```
 #[vtable]
 pub trait Driver {
     /// The type holding driver private data about each device id supported by the driver.
diff --git a/rust/kernel/usb.rs b/rust/kernel/usb.rs
index 993760ff332b..6bb1e63bf973 100644
--- a/rust/kernel/usb.rs
+++ b/rust/kernel/usb.rs
@@ -251,7 +251,7 @@ macro_rules! usb_device_table {
 ///
 /// # Examples
 ///
-///```
+/// ```
 /// # use kernel::{bindings, device::Core, usb};
 /// use kernel::prelude::*;
 ///
@@ -285,7 +285,7 @@ macro_rules! usb_device_table {
 ///     ) {
 ///     }
 /// }
-///```
+/// ```
 pub trait Driver {
     /// The type holding information about each one of the device ids supported by the driver.
     type IdInfo: 'static;

base-commit: c8346416fe41411b5b119882dffbec155e3ba82a
-- 
2.56.1

