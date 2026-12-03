Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265419;
	b=fufF1Ad1uTq+fr+LV6jx7fGgaCr9H6q5JP0xuoKM7TikwsdLmPmHjR4WNmaGeaGm9hoi
	 UzigSYbz1hA9GqsKr8HmVTPsbkRME4ykZj5ZGNIrDII2SwXIcYH1l2F1YTG9F5VU+ggVr
	 NlI9yBK1umB466FodPAZiN+cke4gX1tB8e+4p2Lho7fp55niBiGwA8l6eFcyQi41H52o9
	 x5wxF77L1g37lKtTODZrcDEDNIKGqUs/h43pbvyaC4KF2yzG5WQjmfS8Myv1xf+5UrzE3
	 Z4jFIMH4mxlFtbCDZMwoT3QwZx2eBYEQedfkxvg0xAlszRyfNU/+ZMcvwhS1O/cteOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265419;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=2NGhECHzfEfgg6/7pDdPrP6QkFZUJo2ncbhp/UfIqHw=;
	b=TdLsQV+BRo/yeakqUg6KB4qOEUz9M29DF+QV6SXP7F5NZdfpnigQh4AyfZWQjv3yqPtI
	 VjrZdIPlz11UOI2wFIkVO58NOlgru9yW8RqD2mIqhmfL4zzWSua16Qh98GEA7F1ElGWIA
	 OMuqt9vMFfDWKuG59ssQ1j0bfZEAbpW9xy01EHqX+3Cj0f1iplrvkI3OIGcaMCYXEptQn
	 vPHFiuWJJdukZDp89lXNZqCJp1UEEh88s/55ZjMEUMHxYzZiBGudLLBcB7BceZmMNOMfe
	 fi71wuZ9QHptxgFdV05pvwfs+IiOxRdM4+dEQNKC/BCTR3RASM+eC4OJ70w6k9FqC1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QKcoCyKc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.42
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011042.outbound.protection.outlook.com [40.93.194.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3B8606A32C;
	Thu,  3 Dec 2026 02:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB3B8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QKcoCyKc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bYw63MJa6swyiULLPc8sLLoLDlg/dlUKmJNIUU8a/t3B6OdiErDtmDprkRTgPVstU7ZIXzsKxYjQqfi7gQUH47LP5Vo2cdliKLSOv4S81t0NnfYT2PHHW+Y/ZVX74k1UHeh+A1jA6bUctuytavq0GdhrUeC+9qrvRqbt3ETgjleaPX0K2yWIrShcX8UxilNQbrU4Oc/rpTfAHXsN7mRrEvR0H5LgH28iOCaLw/rDaI7nmXULfQIqyDaeV50jMIfWf/HPcH1ORorBWuMo8xcPXdlLaSvlysX4vj8ru8atBH/wp4JrKJyiZDnrwkz1WTWbsUC17bnzAXiTmxwUxjlGwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2NGhECHzfEfgg6/7pDdPrP6QkFZUJo2ncbhp/UfIqHw=;
 b=RxfEDGtjuXyswf6gasutpc257EHTKmMWXzOC+j9gk3ZvigHG1l5QFi9IiykorFLLT3t3iCeJCYG7OISY2E5gCGvbSis6W/UEyPyaVgdtMcQwwLprWgNSHqx6dtAUmfX8HgiXM3CD0lmVlFIlqMLK1FLWOYnL2iHmuadugw5bwDkqutLH0R69AadylaW+V2bc2RgbtbDsL0ev08Bit3AJRj4Ul7Mpiy5zYUQxgBwG+96SSXeU6+LYPQqUAvb34toxpUQ+Us9u+buJNpK7Ml9bVvwYxOonOmTOY/xnfSp9kZmi2CStFf1GEeNsWQIA65MB6r6Duw14DP+qyMBb91wBxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2NGhECHzfEfgg6/7pDdPrP6QkFZUJo2ncbhp/UfIqHw=;
 b=QKcoCyKc6ZCAh1PGt0SLPI+DPPqivkQ38IuNCvTgEotoy0OAJ1AejPB0TTSbvLpr31GfWQRiVGcAOYWO3YfCdnNl1ItY3AYwI12XY+dYy19u2C9bqrs70/Ynskdv8xMz+owIX6kf9hoHswWa5OW61IRjOAcx+9ApCylpCsDhNfr5auMb/61E/PZaSFmN0PyK6mqJZWgejNOwRGM9J+HawJ694UBg/1qQ7CwLECNOY9b65rDvmrrorgB65KJ9h1nsklDzw/kDIs8a81s3cumsDvRnS0AwgZ++QwhYT57a9GAcqlQkQd4N8DFZHsgxy+wMpm4udHE03j5ecAR9yw2wjQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BN7PR12MB2803.namprd12.prod.outlook.com (2603:10b6:408:32::22)
 by SA5PPF50009C446.namprd12.prod.outlook.com (2603:10b6:80f:fc04::8c8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Thu, 3 Dec
 2026 02:36:53 +0000
Received: from BN7PR12MB2803.namprd12.prod.outlook.com
 ([fe80::79d9:104f:cfa9:7f32]) by BN7PR12MB2803.namprd12.prod.outlook.com
 ([fe80::79d9:104f:cfa9:7f32%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 02:36:53 +0000
Date: Wed, 2 Dec 2026 21:36:51 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Gary Guo <gary@kernel.org>
Cc: Alexandre Courbot <acourbot@nvidia.com>,
	Yury Norov <yury.norov@gmail.com>, Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	rust-for-linux@vger.kernel.org, linux-pci@vger.kernel.org,
	Gary Guo <gary@garyguo.net>
Subject: Re: [PATCH] rust: num: remove narrowing `uX_into_uY` functions
Message-ID: <axDVw_aHGbI1p8Ha@yury>
References: <20261130-dev-num-v1-1-a1b907bfd440@garyguo.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-dev-num-v1-1-a1b907bfd440@garyguo.net>
X-ClientProxiedBy: BN8PR04CA0064.namprd04.prod.outlook.com
 (2603:10b6:408:d4::38) To BN7PR12MB2803.namprd12.prod.outlook.com
 (2603:10b6:408:32::22)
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
X-MS-TrafficTypeDiagnostic: BN7PR12MB2803:EE_|SA5PPF50009C446:EE_
X-MS-Office365-Filtering-Correlation-Id: 3343232f-6567-4b28-7de0-08df50e64a47
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|10070799003|23010399003|366016|1800799024|10067099003|56012099006|11063799006|261009223027099003|261102123227099003|261022075727099003|261022105027099003|261021121427099003|261026121527099003|261028144727099003|261026140227099003|261021123027099003|18002099003|6133799003|22082099003;
X-Microsoft-Antispam-Message-Info:
	VfJVMuoL2Ay6kSOQ96uLPieJD1Src01xMXOR9XLJs3iZTtDhC9Bvej+lUVnhdH1asof/t0Wm/7RCrTvW1V7aV/U4V67tefu+ZTDJ3qff+tYN0l7BfWsxR+ywJ0pBPW6TT3Dq7zR37/cReTcjZh6GxLKYPGnRKKpTodWytXp1QJXxYmrVix7a+txsDfMhTR7lBWMPM9cwzzGGwHjuCzXxNryZSyvJW89uOgYp2VJF0majmum+pKUh26dBEB0cnDLGmyKP5S945M8N+2kb4bG2LmP1P8xQ258lT/MAaaH94I37mQAhB4b9CB3RwMEMv0ne2dI5L/CzqenLSQgn5ba1S7d6Uh7k6VUz7gGehNYG35cF0sFlpoCDzgn8vOIazTJTNC3QUE2+t/7pwgvXH9IW97Sr76OCOkN8DAJo4uOAa2CEiKauMapmstM2VoZT7bXwERxITfe4JpgMX5l0dP1u9cdoGZ+X3E6qtUsMhJ8Y/pw+ZT0Cc82u2eAgHKSbiDZeq8kY65kShHus+38HrIxWyKhSHLtrogLJUp92ddwmTTmmiJyQ3DNMlnVI/TCHAeMFwtJSm8QjDppIHVtG+lPJRk/E+yQq8AxrI16fqlPB3tG0iKdMfgCvf2UFN9qLGRO7jgvtTF/RmeFnleodbYwjzX9uNyv44X7rWafuIIKJE8g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN7PR12MB2803.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(10070799003)(23010399003)(366016)(1800799024)(10067099003)(56012099006)(11063799006)(261009223027099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021123027099003)(18002099003)(6133799003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?vNbl+d8ehE8+4rK7HqN7Ll6QinrBiNbyNRbGFzNZRAm96dDjeCtoI/hPe+uv?=
 =?us-ascii?Q?iALcFVFS5YZHrH9QSeIhh7Zsq9vKgS+jgrHHhsTuQJU8qOZF9twlgGUUP49R?=
 =?us-ascii?Q?M7lD/AJO0a71O8RpZGDrkcXH5pWh+IbhRe7Ds6bDT9yvFxNkFLiImq0SISVe?=
 =?us-ascii?Q?VjuGeDq0w/GP5RGjMCSiwfI3ImMReEwwKyc34eyu2lfOc7ruJQxSy9HOi/AY?=
 =?us-ascii?Q?h6PRtQHQWfrH8kzreLE7djyjqotUPWvrqF4oLfjSnddsxM1BBbbA67c689w+?=
 =?us-ascii?Q?YjbC4UorNmVj1aDF4dngvmTjaX2cy8/aLliSrB/uTmWQgnFH1wxHB0X0Zdnj?=
 =?us-ascii?Q?CncVZD/sq0E4O+oSSWQKu98f+vy01sLpvg7zzdVAb8AYwZm8Ur2sWoGiqbkV?=
 =?us-ascii?Q?6SU+B+UyOWioqK0QhHh1bcPZvAzuZPEJigvE3uVEBtw/aR+9xHgONXaE1qJN?=
 =?us-ascii?Q?v4KgSmF9HdYJ7yGrwIviIp+uJoQm2lkGMphpQ/LmaNrRx1stZKPWB0dxUbKn?=
 =?us-ascii?Q?7DKwyJkADMlvIWxxzyU7uc79V3GNiKVWfJuU/LzyPstuPSMGQuX5SEdWROmw?=
 =?us-ascii?Q?Bny2YF/sIrZGWklTUDREz9/P1hI9mlGeCVKmVqKMJe6CVTe/+jayuoTiBklj?=
 =?us-ascii?Q?M3id10N1qAgKtlnL822EuDk+hqC7UdjsutahhYOxwSx1e/FV5nxw9q7DBthP?=
 =?us-ascii?Q?KoxrvIeH5JzJI8BJgfaoxdsPDQx+p2u8Zc73Y7jXCdDlp4Nc9OkJPvalwalr?=
 =?us-ascii?Q?SwSR2snwKZyfej5j1Il4ECHRMwRm97bh0A5GTORBH2O2gSDdCO7W8C+/GNWo?=
 =?us-ascii?Q?KrYns0xZWfYP1Goq+8ulc7HnvdDP+TZ3vGNUWomamC2GHO4ozNgl18xVDUyH?=
 =?us-ascii?Q?lW7lAD3EsdhcbYX1S1gYp47WqFnz3J7JkuloGOTfjTDc5D2Ri0gPlo+dlpd1?=
 =?us-ascii?Q?PDqzk+5ZnSjpwmFM+KgePfCkZGFgJfOJjOQhTWBxKbX/EdYA4cNs2Fem9q7A?=
 =?us-ascii?Q?ll4mBUnQHmxuvthSFPO4Ot/C2LFcrnu7rOvv1+xv4ODq4VCvv17GO5P4aP1k?=
 =?us-ascii?Q?QoMZ+CHEPpPf2Jg6DgQTrJfSDIlSJqbIH4desx/++4Bens26uRPYjXR2bGta?=
 =?us-ascii?Q?cqCcelDgK1vWDVVTetjF9QT0m+XD+9OGVYVHtHF2rHIuFCo+gBNV8s0L52Ia?=
 =?us-ascii?Q?r2Yk2msSDJJVwIaYqHxFo7xWWnZ8xp4AYGG5eDCDjxrz1Vqy6GpX4lwyrM4y?=
 =?us-ascii?Q?/kVBcs62eQcHLB49/c+8lEDt7dZ9OmZbsSEKQO8C1mreMXtIcZD8dhZ2vVha?=
 =?us-ascii?Q?QDDP6r9O2Jk9T63mgPEPUkBj02mhWBKrXpaLEL2dJYiXpA7rD+Q+HQniMOFF?=
 =?us-ascii?Q?EF4ZpJ98BtncLbNLTTz8ppRVCUs7b7UpdNKKFl3T0htJlzyt4adUrlkZjYzq?=
 =?us-ascii?Q?bRvU5y7jYOmbYL2ms7BBbn/WQoPMhehHDEZZ99rNM3IFZyvRXn9UXF0e1vBx?=
 =?us-ascii?Q?ftgW8B2d2mFiY/91liGIncrSI7DT67r41q7R2jtiXSc2li+fJyQU6dRtWuaU?=
 =?us-ascii?Q?IvJh5RkcN/d0e3yiEYNKHhXXqo7amDl30jCPMYuF6a/tBVDILeepc0rK/wT5?=
 =?us-ascii?Q?4n9al3dqqzDVpP2MkNjkii8OacuXhz+7RwQi7q0sJFRdY4IbCGuLMZ++9Uxe?=
 =?us-ascii?Q?94t7HhL4Tq6Qjqj/rzI2z0e2vqyvqkaq4752bmIQ31xGYSYZcx817Y7rIog3?=
 =?us-ascii?Q?nm9l8yoi5hY3A6USHXiNMfVkvi4GYhWpaP8HOQT2eOg4dKkro30a?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3343232f-6567-4b28-7de0-08df50e64a47
X-MS-Exchange-CrossTenant-AuthSource: BN7PR12MB2803.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 02:36:53.0722
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ArXLqS4zkT3qI6UT4hNJECLY9eqbGcnVp1uCGGRsPFdjuWIa3EBuQdL6tK08+pyZ1lghdugBQJ44NiUlqq67lw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPF50009C446

On Mon, Nov 30, 2026 at 02:18:27PM +0000, Gary Guo wrote:
> From: Gary Guo <gary@garyguo.net>
> 
> Their functionality has been superseded by the `cv!` macro. Thus remove
> them.
> 
> Signed-off-by: Gary Guo <gary@garyguo.net>

Acked-by: Yury Norov <ynorov@nvidia.com>

> ---
>  rust/kernel/num/casts.rs | 56 ------------------------------------------------
>  rust/kernel/pci/cap.rs   |  2 +-
>  2 files changed, 1 insertion(+), 57 deletions(-)
> 
> diff --git a/rust/kernel/num/casts.rs b/rust/kernel/num/casts.rs
> index 7e6c7dec747d..85966c570dcb 100644
> --- a/rust/kernel/num/casts.rs
> +++ b/rust/kernel/num/casts.rs
> @@ -20,10 +20,6 @@
>  //! - Two extension traits, [`FromSafeCast`] and [`IntoSafeCast`], providing conversion methods
>  //!   similar to [`From`] and [`Into`] for conversions that are safe to perform in the kernel, but
>  //!   not supported by the standard library.
> -//! - Another series of const functions (e.g. [`u64_into_u8`]) supporting the conversion of a const
> -//!   value from a larger type into a smaller one, provided the value fits into the destination
> -//!   type. This is useful if a constant is defined as a larger type, but needs to be used as a
> -//!   smaller one.
>  //! - An [`arch`] sub-module, defining more conversion functions that are only guaranteed to be
>  //!   lossless for a given pointer size. These can only be used in code that is specific to a
>  //!   given pointer size.
> @@ -182,58 +178,6 @@ fn into_safe_cast(self) -> T {
>      }
>  }
>  
> -/// Implements lossless conversion of a constant from a larger type into a smaller one.
> -macro_rules! impl_const_into {
> -    ($from:ty => { $($into:ty),* }) => {
> -        $(
> -        $crate::macros::paste! {
> -            #[doc = ::core::concat!(
> -                "Performs a build-time safe conversion of a [`",
> -                ::core::stringify!($from),
> -                "`] constant value into a [`",
> -                ::core::stringify!($into),
> -                "`].")]
> -            ///
> -            /// This checks at compile-time that the conversion is lossless, and triggers a build
> -            /// error if it isn't.
> -            ///
> -            /// # Examples
> -            ///
> -            /// ```
> -            /// use kernel::num::casts;
> -            ///
> -            /// // Succeeds because the value of the source fits into the destination's type.
> -            #[doc = ::core::concat!(
> -                "assert_eq!(casts::",
> -                ::core::stringify!($from),
> -                "_into_",
> -                ::core::stringify!($into),
> -                "::<1",
> -                ::core::stringify!($from),
> -                ">(), 1",
> -                ::core::stringify!($into),
> -                ");")]
> -            /// ```
> -            #[inline]
> -            pub const fn [<$from _into_ $into>]<const N: $from>() -> $into {
> -                // Make sure that the target type is smaller than the source one.
> -                $crate::static_assert!($from::BITS >= $into::BITS);
> -                // CAST: we statically enforced above that `$from` is larger than `$into`, so the
> -                // `as` conversion will be lossless.
> -                $crate::const_assert!(N >= $into::MIN as $from && N <= $into::MAX as $from);
> -
> -                N as $into
> -            }
> -        }
> -        )*
> -    };
> -}
> -
> -impl_const_into!(usize => { u8, u16, u32 });
> -impl_const_into!(u64 => { u8, u16, u32 });
> -impl_const_into!(u32 => { u8, u16 });
> -impl_const_into!(u16 => { u8 });
> -
>  /// Conversions that are only lossless for the current architecture.
>  ///
>  /// # Portability
> diff --git a/rust/kernel/pci/cap.rs b/rust/kernel/pci/cap.rs
> index 62f263ada1b3..803b18862bb5 100644
> --- a/rust/kernel/pci/cap.rs
> +++ b/rust/kernel/pci/cap.rs
> @@ -28,7 +28,7 @@
>  
>  impl ExtCapId {
>      /// Single Root I/O Virtualization.
> -    pub const SRIOV: Self = Self(casts::u32_into_u16::<{ bindings::PCI_EXT_CAP_ID_SRIOV }>());
> +    pub const SRIOV: Self = Self(cv!(bindings::PCI_EXT_CAP_ID_SRIOV));
>  
>      /// Returns the raw PCIe extended capability ID.
>      #[inline]
> 
> ---
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> change-id: 20261130-dev-num-01ef4d69fb1a
> 
> Best regards,
> --  
> Gary Guo <gary@garyguo.net>
