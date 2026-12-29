Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559204;
	b=FN/Es2QlqvF1iPqCUNEpoppmSo3qi8u65n9S4vRNB+8JqYMj04kVd2mInByz5Xaf/Pis
	 cd+ww/Y+XkU1pHxIlYWrNdCvtt0CoGWmOauuLjjH43mLpa1lMcsw34MjJFAkwy/wdKlFr
	 Zfb1DeabDwg/ARp9+Zx2UyBmBNwZMOl9/gMNDwzfw1kUprMm8AAsx5xnZXdQeM7HoaOyf
	 A5P+wgbr99A5nkwPsLT0v/FgTrmb/lXrKkbIIHXZVARkToRXulZhJjonVbxY9fR2j/61A
	 vQTjZx1P7KmcFnY8DyVh8b2IIQ2P1m8SLP6SGk+sziWBnBfUNTCMxDqXTBzF/qfjT2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559204;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=xBa6ZrNHz/GcPmuNJpHzCGQbRtD3WtX1++kP/pRVLk0=;
	b=xzTh+fldyiyf9phO7lbfWCglV/DukW19d+m+eh3hFQm98J9NxmuMXKibfKDgK+qQGePP
	 0K0p1LqbuP4RicONXKv9nsBvN8Q5wwDGhdamHV3xwXRBXeYulz2FtrUNOUrQTHg744drA
	 4d7Mnf9FkEJn1BLzVS+1khPf/+qsQ974zF8rUqaF40GW5fD6kO+/BaYO/RLXnudpynv6/
	 mMyFfYCLzh6u/RHK2wmdkCBfazHPzavQGZJV+arf421SLSDCzctQaB5Ldrml1AeD1S2hM
	 Ve97VF8I/TS+6AwW6UKkJoqYH7uBZ4Q8lgquuJZpJPJI8j2j5IJxrdQJpx83h1w1EBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wkv6OGck;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D28606A31F;
	Tue, 29 Dec 2026 15:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D28606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wkv6OGck
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798559204; x=1830095204;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=xBa6ZrNHz/GcPmuNJpHzCGQbRtD3WtX1++kP/pRVLk0=;
  b=Wkv6OGckokco2Ca2/NftEWSzZIDwDz/NP402p1EX3E3+1ZDxaqee8Dw/
   a7goEqQCnKe2lKLSwlaqi4dMBTwdrvgQf9ROT0gO5RociunSHn4cGwo8U
   eRyio21O4I2yAp+y/Dg9sFTM9XLvwGMsPlzlxALPo7g+mrNuCSr4cYTbu
   KsgkCJfhcce+FqW1CPTTVDSibqK4427iwmDDICF4yZ71oZNZO8/nOd8xH
   rePHReRmyFSGnT7wsIKwve1J5rqvnxjOO0Vx6mldyfZ3E4lyID33KkhDo
   dqlKuO1pQfDzio9SfbV0wBuRYdiM6igjArph6v9QgJu7dUxYlORCToGyV
   A==;
X-CSE-ConnectionGUID: 449M76H0TIy+KK/p3501ag==
X-CSE-MsgGUID: bSUfDJsoRtyKu0UYBn7uOw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7458975"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7458975"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 07:46:43 -0800
X-CSE-ConnectionGUID: fikcaghpTQa56QhTvW41jA==
X-CSE-MsgGUID: 6knhKm1DSXa5h9j4PuXF2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="22144063"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.252])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 07:46:39 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Tue, 29 Dec 2026 17:46:35 +0200 (EET)
To: Taha Azzaoui <taha.azzaoui@teradyne.com>
cc: Maciej Grochowski <Maciej.Grochowski@sony.com>, 
    Geramy Loveless <gloveless@jqluv.com>, Eric Auger <eauger@redhat.com>, 
    Alexey Fomenko <alexey.fomenko@intel.com>, 
    Bjorn Helgaas <bhelgaas@google.com>, 
    "helgaas@kernel.org" <helgaas@kernel.org>, 
    "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>, 
    Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>, 
    Rob Herring <robh@kernel.org>, 
    =?ISO-8859-2?Q?Krzysztof_Wilczy=F1ski?= <kw@linux.com>, 
    Mesih Kilinc <Mesih.Kilinc@sony.com>, 
    "superm1@kernel.org" <superm1@kernel.org>, 
    "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v5 00/14] PCI: Resource placement algorithm fixes
In-Reply-To: <FT1PR17MB9216566309956E37EBC799AB47E024A@FT1PR17MB921656.namprd17.prod.outlook.com>
Message-ID: <3fc81d61-ac0d-330f-efd3-7094f7d12f09@linux.intel.com>
References: <FT1PR17MB9216566309956E37EBC799AB47E024A@FT1PR17MB921656.namprd17.prod.outlook.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Sat, 26 Dec 2026, Taha Azzaoui wrote:

> Hi Ilpo,
> 
> This fixes a regression on an LX2160A board (arm64, DT). There's a root
> port, two levels of switches below it, and FPGA endpoints with two 16M
> BARs and a few small ones. On v7.4 the window of the upper switch
> (09:00.0) is sized too small (122M) and some of the windows below it
> don't fit:
> 
>   pci 0000:04:18.0: bridge window [mem size 0x02000000]: failed to assign
>   pci 0000:0a:10.0: bridge window [mem size 0x00800000]: failed to assign
>   pci 0000:0a:14.0: bridge window [mem size 0x00c00000]: failed to assign
>   pci 0000:12:18.0: bridge window [mem size 0x00800000]: failed to assign
>   pci 0000:12:1c.0: bridge window [mem size 0x00c00000]: failed to assign
> 
> v6.17 is fine. With the full series on top of v7.4 everything is
> assigned again, 09:00.0 gets 164M, and the endpoint BARs match v6.17.
> 
> Tested-by: Taha Azzaoui <taha.azzaoui@teradyne.com>

Thanks for testing.

-- 
 i.

